
import {
  HttpError,
  json,
  readJson,
  createDMToken,
  requireDM
} from "../_middleware.js";

const PASSWORD_ITERATIONS = 310000;
const MIN_PASSWORD_LENGTH = 12;
const MAX_PASSWORD_LENGTH = 128;
const encoder = new TextEncoder();

function validatePassword(password, field = "password") {
  if (
    typeof password !== "string" ||
    password.length < MIN_PASSWORD_LENGTH ||
    password.length > MAX_PASSWORD_LENGTH
  ) {
    throw new HttpError(
      `${field}: la contraseña debe tener entre 12 y 128 caracteres.`,
      400
    );
  }

  return password;
}

function validateFields(body, allowedFields) {
  const allowed = new Set(allowedFields);

  for (const field of Object.keys(body)) {
    if (!allowed.has(field)) {
      throw new HttpError(`Campo no permitido: ${field}.`, 400);
    }
  }
}

function bytesToBase64(bytes) {
  let binary = "";

  for (const byte of bytes) {
    binary += String.fromCharCode(byte);
  }

  return btoa(binary)
    .replace(/\+/g, "-")
    .replace(/\//g, "_")
    .replace(/=+$/, "");
}

function base64ToBytes(value) {
  if (
    typeof value !== "string" ||
    !/^[A-Za-z0-9_-]+$/.test(value) ||
    value.length % 4 === 1
  ) {
    throw new Error("Invalid Base64URL value.");
  }

  const normalized = value
    .replace(/-/g, "+")
    .replace(/_/g, "/");

  const binary = atob(
    normalized + "=".repeat((4 - normalized.length % 4) % 4)
  );

  const bytes = Uint8Array.from(
    binary,
    char => char.charCodeAt(0)
  );

  if (bytesToBase64(bytes) !== value) {
    throw new Error("Non-canonical Base64URL value.");
  }

  return bytes;
}

function constantTimeEqual(a, b) {
  if (a.length !== b.length) return false;

  let difference = 0;

  for (let i = 0; i < a.length; i++) {
    difference |= a[i] ^ b[i];
  }

  return difference === 0;
}

function validateSetupSecret(supplied, env) {
  const expected = env.DM_SETUP_SECRET;

  if (typeof expected !== "string" || expected.length < 32) {
    throw new HttpError(
      "La configuración inicial del administrador no está disponible.",
      503
    );
  }

  if (typeof supplied !== "string" || supplied.length > 256) {
    throw new HttpError("Secreto de configuración no válido.", 401);
  }

  const suppliedBytes = encoder.encode(supplied);
  const expectedBytes = encoder.encode(expected);

  if (!constantTimeEqual(suppliedBytes, expectedBytes)) {
    throw new HttpError("Secreto de configuración incorrecto.", 401);
  }
}

async function derivePasswordHash(password, salt) {
  const keyMaterial = await crypto.subtle.importKey(
    "raw",
    encoder.encode(password),
    "PBKDF2",
    false,
    ["deriveBits"]
  );

  const hash = await crypto.subtle.deriveBits(
    {
      name: "PBKDF2",
      salt,
      iterations: PASSWORD_ITERATIONS,
      hash: "SHA-256"
    },
    keyMaterial,
    256
  );

  return new Uint8Array(hash);
}

async function createPasswordRecord(password) {
  const salt = crypto.getRandomValues(new Uint8Array(16));
  const hash = await derivePasswordHash(password, salt);

  return {
    algorithm: "PBKDF2-SHA256",
    iterations: PASSWORD_ITERATIONS,
    salt: bytesToBase64(salt),
    hash: bytesToBase64(hash)
  };
}

async function verifyPassword(password, record) {
  if (
    !record ||
    record.algorithm !== "PBKDF2-SHA256" ||
    record.iterations !== PASSWORD_ITERATIONS ||
    typeof record.salt !== "string" ||
    typeof record.hash !== "string"
  ) {
    throw new HttpError(
      "La configuración de autenticación no es válida.",
      500
    );
  }

  let salt;
  let expectedHash;

  try {
    salt = base64ToBytes(record.salt);
    expectedHash = base64ToBytes(record.hash);
  } catch {
    throw new HttpError(
      "La configuración de autenticación no es válida.",
      500
    );
  }

  if (salt.length !== 16 || expectedHash.length !== 32) {
    throw new HttpError(
      "La configuración de autenticación no es válida.",
      500
    );
  }

  const actualHash = await derivePasswordHash(password, salt);

  return constantTimeEqual(actualHash, expectedHash);
}

async function getPasswordRecord(env) {
  const result = await env.DB
    .prepare("SELECT value FROM app_config WHERE key = 'dm_pw'")
    .first();

  if (!result) return null;

  try {
    return {
      record: JSON.parse(result.value),
      serialized: result.value
    };
  } catch {
    throw new HttpError(
      "La configuración de autenticación está dañada.",
      500
    );
  }
}

async function saveInitialPasswordRecord(env, record) {
  const serialized = JSON.stringify(record);

  const result = await env.DB
    .prepare(`
      INSERT OR IGNORE INTO app_config (key, value)
      VALUES ('dm_pw', ?)
    `)
    .bind(serialized)
    .run();

  if (result.meta.changes !== 1) {
    throw new HttpError(
      "La contraseña del DM ya fue configurada.",
      409
    );
  }
}

async function replacePasswordRecord(env, oldSerialized, newRecord) {
  const result = await env.DB
    .prepare(`
      UPDATE app_config
      SET value = ?
      WHERE key = 'dm_pw' AND value = ?
    `)
    .bind(JSON.stringify(newRecord), oldSerialized)
    .run();

  if (result.meta.changes !== 1) {
    throw new HttpError(
      "La contraseña cambió durante esta operación. Inicia sesión nuevamente e inténtalo otra vez.",
      409
    );
  }
}

export async function onRequestPost({ request, env }) {
  const body = await readJson(request);

  if (!body || typeof body !== "object" || Array.isArray(body)) {
    throw new HttpError("Solicitud no válida.", 400);
  }

  const { action } = body;

  // FIRST-TIME SETUP
  if (action === "setup") {
    validateFields(body, ["action", "password", "setupSecret"]);

    // Check the setup secret before allowing initial registration.
    validateSetupSecret(body.setupSecret, env);

    const existing = await getPasswordRecord(env);

    if (existing) {
      throw new HttpError(
        "La contraseña del DM ya fue configurada.",
        409
      );
    }

    const password = validatePassword(body.password);
    const record = await createPasswordRecord(password);

    await saveInitialPasswordRecord(env, record);

    return json({
      token: await createDMToken(env)
    });
  }

  // LOGIN
  if (action === "login") {
    validateFields(body, ["action", "password"]);

    const password = validatePassword(body.password);
    const stored = await getPasswordRecord(env);

    if (!stored) {
      throw new HttpError(
        "La contraseña del DM todavía no ha sido configurada.",
        409
      );
    }

    if (!(await verifyPassword(password, stored.record))) {
      throw new HttpError("Credenciales incorrectas.", 401);
    }

    return json({
      token: await createDMToken(env)
    });
  }

  // CHANGE PASSWORD
  if (action === "change") {
    validateFields(body, ["action", "password", "newPassword"]);

    await requireDM(request, env);

    const currentPassword = validatePassword(body.password);
    const newPassword = validatePassword(
      body.newPassword,
      "newPassword"
    );

    const stored = await getPasswordRecord(env);

    if (
      !stored ||
      !(await verifyPassword(currentPassword, stored.record))
    ) {
      throw new HttpError("Credenciales incorrectas.", 401);
    }

    const newRecord = await createPasswordRecord(newPassword);

    await replacePasswordRecord(
      env,
      stored.serialized,
      newRecord
    );

    return json({
      token: await createDMToken(env)
    });
  }

  throw new HttpError("Acción no reconocida.", 400);
}