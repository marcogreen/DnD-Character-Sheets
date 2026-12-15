
import {
  HttpError,
  json,
  readJson,
  requireDM
} from "../../_middleware.js";

const ALLOWED_FIELDS = [
  "name",
  "max_base",
  "reset_on",
  "min_level",
  "by_level_json",
  "sort_order"
];

function validateResourceFields(body) {
  if (!body || typeof body !== "object" || Array.isArray(body)) {
    throw new HttpError("Solicitud no válida.", 400);
  }

  const unknown = Object.keys(body).filter(
    field => !ALLOWED_FIELDS.includes(field)
  );

  if (unknown.length > 0) {
    throw new HttpError(
      `Campos no permitidos: ${unknown.join(", ")}.`,
      400
    );
  }

  if (
    typeof body.name !== "string" ||
    body.name.trim().length === 0 ||
    body.name.trim().length > 150
  ) {
    throw new HttpError("El nombre del recurso no es válido.", 400);
  }

  if (
    !Number.isInteger(body.max_base) ||
    body.max_base < 0 ||
    body.max_base > 100000
  ) {
    throw new HttpError("El máximo del recurso no es válido.", 400);
  }

  if (
    body.reset_on !== "Descanso corto" &&
    body.reset_on !== "Descanso largo"
  ) {
    throw new HttpError("Tipo de recuperación no válido.", 400);
  }

  if (
    !Number.isInteger(body.min_level) ||
    body.min_level < 1 ||
    body.min_level > 20
  ) {
    throw new HttpError("El nivel mínimo no es válido.", 400);
  }

  if (
    !Number.isInteger(body.sort_order) ||
    body.sort_order < 0 ||
    body.sort_order > 100000
  ) {
    throw new HttpError("El orden del recurso no es válido.", 400);
  }

  let byLevelJson = null;

  if (body.by_level_json !== null) {
    let values = body.by_level_json;

    if (typeof values === "string") {
      try {
        values = JSON.parse(values);
      } catch {
        throw new HttpError(
          "La progresión por nivel no contiene JSON válido.",
          400
        );
      }
    }

    if (
      !Array.isArray(values) ||
      values.length !== 20 ||
      !values.every(
        value =>
          Number.isInteger(value) &&
          value >= 0 &&
          value <= 100000
      )
    ) {
      throw new HttpError(
        "La progresión debe contener exactamente 20 valores enteros no negativos.",
        400
      );
    }

    byLevelJson = JSON.stringify(values);
  }

  return {
    name: body.name.trim(),
    max_base: body.max_base,
    reset_on: body.reset_on,
    min_level: body.min_level,
    by_level_json: byLevelJson,
    sort_order: body.sort_order
  };
}

// POST /api/resources
export async function onRequestPost(context) {
  await requireDM(context.request, context.env);

  const body = await readJson(context.request);

  if (!body || typeof body !== "object" || Array.isArray(body)) {
    throw new HttpError("Solicitud no válida.", 400);
  }

  const { character_id, ...resourceFields } = body;

  if (
    typeof character_id !== "string" ||
    character_id.length === 0 ||
    character_id.length > 100
  ) {
    throw new HttpError("ID de personaje no válido.", 400);
  }

  const character = await context.env.DB
    .prepare("SELECT id, level FROM characters WHERE id = ?")
    .bind(character_id)
    .first();

  if (!character) {
    throw new HttpError("Personaje no encontrado.", 404);
  }

  if (
    !Number.isInteger(character.level) ||
    character.level < 1 ||
    character.level > 20
  ) {
    throw new HttpError("El nivel del personaje no es válido.", 500);
  }

  const values = validateResourceFields(resourceFields);

  const max = values.by_level_json
    ? JSON.parse(values.by_level_json)[character.level - 1]
    : values.max_base;

  const id = crypto.randomUUID();
  const now = Date.now();

  await context.env.DB
    .prepare(`
      INSERT INTO resources (
        id,
        character_id,
        name,
        current_val,
        max_base,
        reset_on,
        min_level,
        by_level_json,
        sort_order,
        updated_at
      )
      VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
    `)
    .bind(
      id,
      character_id,
      values.name,
      max,
      values.max_base,
      values.reset_on,
      values.min_level,
      values.by_level_json,
      values.sort_order,
      now
    )
    .run();

  const resource = await context.env.DB
    .prepare("SELECT * FROM resources WHERE id = ?")
    .bind(id)
    .first();

  return json({ resource }, 201);
}