
import { HttpError } from "../../_middleware.js";

export const ALLOWED_SECTIONS = new Set([
  "abilities",
  "spells",
  "animals",
  "inventory"
]);

export const EDITABLE_FIELDS = new Set([
  "section",
  "name",
  "timing",
  "cost",
  "tag",
  "summary",
  "details",
  "min_level",
  "spend_json",
  "meta_json",
  "sort_order"
]);

export function validateId(id) {
  if (typeof id !== "string" || id.length === 0) {
    throw new HttpError("ID de entrada no válido.", 400);
  }

  let decoded;

  try {
    decoded = decodeURIComponent(id);
  } catch {
    throw new HttpError("ID de entrada no válido.", 400);
  }

  if (
    decoded.length === 0 ||
    decoded.length > 150
  ) {
    throw new HttpError("ID de entrada no válido.", 400);
  }

  return decoded;
}

function validateText(value, field, maxLength, nullable = false) {
  if (nullable && (value === null || value === "")) {
    return null;
  }

  if (typeof value !== "string" || value.length > maxLength) {
    throw new HttpError(`Campo no válido: ${field}.`, 400);
  }

  if (field === "name" && value.trim().length === 0) {
    throw new HttpError("El nombre no puede estar vacío.", 400);
  }

  return value;
}

async function validateSpendJson(value, characterId, db) {
  if (value === null) return null;

  if (typeof value !== "string") {
    throw new HttpError("JSON no válido: spend_json.", 400);
  }

  let parsed;

  try {
    parsed = JSON.parse(value);
  } catch {
    throw new HttpError("JSON no válido: spend_json.", 400);
  }

  if (!Array.isArray(parsed) || parsed.length > 100) {
    throw new HttpError("El campo spend_json debe ser una lista válida.", 400);
  }

  const resourceIds = [];

  for (const pair of parsed) {
    if (
      !Array.isArray(pair) ||
      pair.length !== 2 ||
      typeof pair[0] !== "string" ||
      pair[0].length === 0 ||
      pair[0].length > 150 ||
      !Number.isSafeInteger(pair[1]) ||
      pair[1] < 1 ||
      pair[1] > 100000
    ) {
      throw new HttpError("Una referencia de gasto de recurso no es válida.", 400);
    }

    resourceIds.push(pair[0]);
  }

  if (resourceIds.length > 0) {
    const uniqueIds = [...new Set(resourceIds)];
    const placeholders = uniqueIds.map(() => "?").join(", ");

    const result = await db
      .prepare(`
        SELECT id
        FROM resources
        WHERE character_id = ?
          AND id IN (${placeholders})
      `)
      .bind(characterId, ...uniqueIds)
      .all();

    const validIds = new Set(
      (result.results || []).map(resource => resource.id)
    );

    if (uniqueIds.some(id => !validIds.has(id))) {
      throw new HttpError(
        "Una referencia de gasto no pertenece a este personaje.",
        400
      );
    }
  }

  return value;
}

function validateMetaJson(value) {
  if (value === null) return null;

  if (typeof value !== "string") {
    throw new HttpError("JSON no válido: meta_json.", 400);
  }

  let parsed;

  try {
    parsed = JSON.parse(value);
  } catch {
    throw new HttpError("JSON no válido: meta_json.", 400);
  }

  if (
    parsed === null ||
    typeof parsed !== "object" ||
    Array.isArray(parsed)
  ) {
    throw new HttpError("El campo meta_json debe ser un objeto.", 400);
  }

  return value;
}

async function validateField(field, value, characterId, db) {
  switch (field) {
    case "section":
      if (!ALLOWED_SECTIONS.has(value)) {
        throw new HttpError("Sección no válida.", 400);
      }
      return value;

    case "name":
      return validateText(value, field, 200);

    case "timing":
      return validateText(value, field, 100, true);

    case "cost":
      return validateText(value, field, 150, true);

    case "tag":
      return validateText(value, field, 100, true);

    case "summary":
      return validateText(value, field, 10000, true);

    case "details":
      return validateText(value, field, 50000, true);

    case "min_level":
      if (!Number.isInteger(value) || value < 1 || value > 20) {
        throw new HttpError("Nivel mínimo no válido.", 400);
      }
      return value;

    case "spend_json":
      return validateSpendJson(value, characterId, db);

    case "meta_json":
      return validateMetaJson(value);

    case "sort_order":
      if (!Number.isInteger(value) || Math.abs(value) > 1000000) {
        throw new HttpError("Orden no válido.", 400);
      }
      return value;

    default:
      throw new HttpError(`Campo no permitido: ${field}.`, 400);
  }
}

export async function validateEntryFields(
  body,
  characterId,
  db,
  { requireAll = false } = {}
) {
  if (!body || typeof body !== "object" || Array.isArray(body)) {
    throw new HttpError("Solicitud no válida.", 400);
  }

  const fields = Object.keys(body);

  if (fields.length === 0) {
    throw new HttpError("No se indicaron campos para actualizar.", 400);
  }

  for (const field of fields) {
    if (!EDITABLE_FIELDS.has(field)) {
      throw new HttpError(`Campo no permitido: ${field}.`, 400);
    }
  }

  if (requireAll) {
    for (const field of EDITABLE_FIELDS) {
      if (!Object.hasOwn(body, field)) {
        throw new HttpError(`Falta el campo obligatorio: ${field}.`, 400);
      }
    }
  }

  const values = {};

  for (const field of fields) {
    values[field] = await validateField(
      field,
      body[field],
      characterId,
      db
    );
  }

  return values;
}
