
import {
  HttpError,
  json,
  readJson,
  requireDM
} from "../../_middleware.js";

const ALLOWED_FIELDS = new Set([
  "character_name",
  "player_name",
  "class_name",
  "short_class",
  "theme_color",
  "level"
]);

function validateText(value, field, maxLength, required = true) {
  if (typeof value !== "string") {
    if (!required && (value === undefined || value === null)) {
      return "";
    }

    throw new HttpError(`${field} no es válido.`, 400);
  }

  const cleaned = value.trim();

  if (required && cleaned.length === 0) {
    throw new HttpError(`${field} es obligatorio.`, 400);
  }

  if (cleaned.length > maxLength) {
    throw new HttpError(`${field} supera la longitud permitida.`, 400);
  }

  return cleaned;
}

function validateLevel(value) {
  const level = value === undefined ? 1 : value;

  if (!Number.isInteger(level) || level < 1 || level > 20) {
    throw new HttpError("El nivel debe ser un número entre 1 y 20.", 400);
  }

  return level;
}

function validateThemeColor(value) {
  if (value === undefined) return "#8b5cf6";

  if (
    typeof value !== "string" ||
    !/^#[0-9a-fA-F]{6}$/.test(value)
  ) {
    throw new HttpError("El color del personaje no es válido.", 400);
  }

  return value;
}

// GET /api/characters
// Public: returns the lightweight character list.
export async function onRequestGet({ env }) {
  const result = await env.DB
    .prepare(`
      SELECT
        id,
        character_name,
        player_name,
        class_name,
        short_class,
        theme_color,
        level
      FROM characters
      ORDER BY character_name COLLATE NOCASE ASC
    `)
    .all();

  return json(result.results ?? []);
}

// POST /api/characters
// Protected: only an authenticated DM can create characters.
export async function onRequestPost({ request, env }) {
  await requireDM(request, env);

  const body = await readJson(request);

  if (!body || typeof body !== "object" || Array.isArray(body)) {
    throw new HttpError("Solicitud no válida.", 400);
  }

  for (const field of Object.keys(body)) {
    if (!ALLOWED_FIELDS.has(field)) {
      throw new HttpError(`Campo no permitido: ${field}.`, 400);
    }
  }

  const characterName = validateText(
    body.character_name,
    "El nombre del personaje",
    100
  );

  const playerName = validateText(
    body.player_name,
    "El nombre del jugador",
    100,
    false
  );

  const className = validateText(
    body.class_name,
    "La clase",
    150
  );

  const shortClass = validateText(
    body.short_class,
    "La clase abreviada",
    80
  );

  const themeColor = validateThemeColor(body.theme_color);
  const level = validateLevel(body.level);

  const id = crypto.randomUUID();
  const now = Date.now();

  await env.DB
    .prepare(`
      INSERT INTO characters (
        id,
        character_name,
        player_name,
        class_name,
        short_class,
        theme_color,
        level,
        updated_at
      )
      VALUES (?, ?, ?, ?, ?, ?, ?, ?)
    `)
    .bind(
      id,
      characterName,
      playerName,
      className,
      shortClass,
      themeColor,
      level,
      now
    )
    .run();

  const character = await env.DB
    .prepare(`
      SELECT
        id,
        character_name,
        player_name,
        class_name,
        short_class,
        theme_color,
        level
      FROM characters
      WHERE id = ?
    `)
    .bind(id)
    .first();

  return json({ character }, 201);
}