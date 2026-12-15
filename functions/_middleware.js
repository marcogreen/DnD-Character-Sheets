const encoder = new TextEncoder();
const decoder = new TextDecoder();

const API_PREFIX = "/api/";

export class HttpError extends Error {
  constructor(message, status = 400) {
    super(message);
    this.name = "HttpError";
    this.status = status;
  }
}

// Standard JSON response.
export function json(data, status = 200, extraHeaders = {}) {
  const headers = new Headers(extraHeaders);

  headers.set("Content-Type", "application/json; charset=utf-8");
  headers.set("Cache-Control", "no-store");
  headers.set("X-Content-Type-Options", "nosniff");

  return new Response(JSON.stringify(data), {
    status,
    headers
  });
}

// Standard API error response.
export function error(message, status = 400) {
  return json({ error: message }, status);
}

// Read and validate a JSON request body.
export async function readJson(request) {
  const contentType = request.headers.get("Content-Type") || "";

  if (!contentType.toLowerCase().includes("application/json")) {
    throw new HttpError("Se esperaba contenido JSON.", 415);
  }

  try {
    return await request.json();
  } catch {
    throw new HttpError("El cuerpo de la solicitud no contiene JSON válido.", 400);
  }
}

// Convert bytes to URL-safe Base64.
function encodeBase64Url(bytes) {
  let binary = "";

  for (const byte of bytes) {
    binary += String.fromCharCode(byte);
  }

  return btoa(binary)
    .replace(/\+/g, "-")
    .replace(/\//g, "_")
    .replace(/=+$/g, "");
}

// Convert URL-safe Base64 back to bytes.
function decodeBase64Url(value) {
  const base64 = value
    .replace(/-/g, "+")
    .replace(/_/g, "/");

  const padded = base64 + "=".repeat((4 - base64.length % 4) % 4);
  const binary = atob(padded);

  return Uint8Array.from(binary, char => char.charCodeAt(0));
}

// Obtain the secret used to sign DM tokens.
async function getSigningKey(env, usages) {
  const secret = env.DM_TOKEN_SECRET;

  if (!secret || secret.length < 32) {
    throw new HttpError(
      "La autenticación del administrador no está configurada.",
      503
    );
  }

  return crypto.subtle.importKey(
    "raw",
    encoder.encode(secret),
    {
      name: "HMAC",
      hash: "SHA-256"
    },
    false,
    usages
  );
}

// Create a signed DM token.
// Authentication routes will use this helper in Step 20.
export async function createDMToken(env, now = Date.now()) {
  const key = await getSigningKey(env, ["sign"]);

  const payload = {
    sub: "dm",
    iat: Math.floor(now / 1000),
    exp: Math.floor(now / 1000) + 24 * 60 * 60
  };

  const payloadPart = encodeBase64Url(
    encoder.encode(JSON.stringify(payload))
  );

  const signature = await crypto.subtle.sign(
    "HMAC",
    key,
    encoder.encode(payloadPart)
  );

  return `${payloadPart}.${encodeBase64Url(new Uint8Array(signature))}`;
}

// Verify a signed DM token.
export async function verifyDMToken(token, env, now = Date.now()) {
  if (typeof token !== "string" || token.length > 2048) {
    return null;
  }

  const parts = token.split(".");

  if (parts.length !== 2) {
    return null;
  }

  try {
    const [payloadPart, signaturePart] = parts;
    const key = await getSigningKey(env, ["verify"]);

    const validSignature = await crypto.subtle.verify(
      "HMAC",
      key,
      decodeBase64Url(signaturePart),
      encoder.encode(payloadPart)
    );

    if (!validSignature) {
      return null;
    }

    const payload = JSON.parse(
      decoder.decode(decodeBase64Url(payloadPart))
    );

    const nowSeconds = Math.floor(now / 1000);

    if (
      payload.sub !== "dm" ||
      !Number.isInteger(payload.iat) ||
      !Number.isInteger(payload.exp) ||
      payload.exp <= nowSeconds ||
      payload.iat > nowSeconds + 60 ||
      payload.exp - payload.iat > 24 * 60 * 60
    ) {
      return null;
    }

    return payload;
  } catch {
    return null;
  }
}

// Require a valid DM token on protected operations.
export async function requireDM(request, env) {
  const authorization = request.headers.get("Authorization") || "";
  const match = authorization.match(/^Bearer\s+(.+)$/i);

  if (!match) {
    throw new HttpError("Se requiere autenticación de administrador.", 401);
  }

  const payload = await verifyDMToken(match[1], env);

  if (!payload) {
    throw new HttpError("La sesión de administrador no es válida o ha caducado.", 401);
  }

  return payload;
}

// Global Pages Functions middleware.
export async function onRequest({ request, next }) {
  const isAPI = new URL(request.url).pathname.startsWith(API_PREFIX);

  try {
    let response = await next();

    if (!isAPI) {
      return response;
    }

    // API endpoints must always return JSON.
    const contentType = response.headers.get("Content-Type") || "";

    if (!contentType.toLowerCase().includes("application/json")) {
      const status = response.status === 404 ? 404 : 500;

      response = error(
        status === 404
          ? "Endpoint no encontrado."
          : "El servidor devolvió una respuesta no válida.",
        status
      );
    }

    const headers = new Headers(response.headers);
    headers.set("Cache-Control", "no-store");
    headers.set("X-Content-Type-Options", "nosniff");

    return new Response(response.body, {
      status: response.status,
      statusText: response.statusText,
      headers
    });

  } catch (err) {
    if (err instanceof HttpError) {
      return error(err.message, err.status);
    }

    // Keep internal error details out of public responses.
    console.error("API error:", err);

    if (isAPI) {
      return error("Error interno del servidor.", 500);
    }

    return new Response("Internal Server Error", { status: 500 });
  }
}
