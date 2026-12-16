
import {
  HttpError,
  json,
  readJson,
  requireDM
} from "../../_middleware.js";

const CHARACTER_FIELDS = [
  "character_name",
  "player_name",
  "class_name",
  "short_class",
  "theme_color",
  "level",
  "ac",
  "hp_current",
  "hp_max",
  "hp_temp",
  "initiative_bonus",
  "speed",
  "stats_json",
  "saves_prof_json",
  "spell_levels_json",
  "death_successes",
  "death_failures",
  "skills_prof_json"
];

// Players can change gameplay values, but not maximum HP.
const PLAYER_FIELDS = [
  "level",
  "hp_current",
  "hp_temp",
  "death_successes",
  "death_failures"
];

const ABILITY_KEYS = ["str", "dex", "con", "int", "wis", "cha"];

const SKILL_KEYS = [
  "acrobatics", "animal_handling", "arcana", "athletics", "deception",
  "history", "insight", "intimidation", "investigation", "medicine",
  "nature", "perception", "performance", "persuasion", "religion",
  "sleight_of_hand", "stealth", "survival"
];

function parseId(context) {
  const id = context.params.id;

  if (
    typeof id !== "string" ||
    id.length === 0 ||
    id.length > 100
  ) {
    throw new HttpError("ID de personaje no válido.", 400);
  }

  return id;
}

function parseJsonField(value, field, expectedType) {
  if (typeof value !== "string") {
    throw new HttpError(`${field} debe ser texto JSON.`, 400);
  }

  let parsed;

  try {
    parsed = JSON.parse(value);
  } catch {
    throw new HttpError(`${field} contiene JSON no válido.`, 400);
  }

  if (
    expectedType === "object" &&
    (!parsed || typeof parsed !== "object" || Array.isArray(parsed))
  ) {
    throw new HttpError(`${field} debe contener un objeto JSON.`, 400);
  }

  if (expectedType === "array" && !Array.isArray(parsed)) {
    throw new HttpError(`${field} debe contener un arreglo JSON.`, 400);
  }

  return value;
}

function validateField(field, value) {
  if (field === "character_name") {
    if (
      typeof value !== "string" ||
      value.trim().length === 0 ||
      value.trim().length > 100
    ) {
      throw new HttpError("El nombre del personaje no es válido.", 400);
    }

    return value.trim();
  }

  if (field === "player_name") {
    if (typeof value !== "string" || value.length > 100) {
      throw new HttpError("El nombre del jugador no es válido.", 400);
    }

    return value.trim();
  }

  if (field === "class_name") {
    if (
      typeof value !== "string" ||
      value.trim().length === 0 ||
      value.trim().length > 150
    ) {
      throw new HttpError("La clase no es válida.", 400);
    }

    return value.trim();
  }

  if (field === "short_class") {
    if (
      typeof value !== "string" ||
      value.trim().length === 0 ||
      value.trim().length > 80
    ) {
      throw new HttpError("La clase abreviada no es válida.", 400);
    }

    return value.trim();
  }

  if (field === "theme_color") {
    if (
      typeof value !== "string" ||
      !/^#[0-9a-fA-F]{6}$/.test(value)
    ) {
      throw new HttpError("El color del personaje no es válido.", 400);
    }

    return value;
  }

  if (field === "speed") {
    if (
      typeof value !== "string" ||
      value.trim().length === 0 ||
      value.length > 40
    ) {
      throw new HttpError("La velocidad no es válida.", 400);
    }

    return value.trim();
  }

  if (field === "level") {
    if (!Number.isInteger(value) || value < 1 || value > 20) {
      throw new HttpError("El nivel debe estar entre 1 y 20.", 400);
    }

    return value;
  }

  if (
    ["ac", "hp_current", "hp_max", "hp_temp"].includes(field)
  ) {
    if (
      !Number.isInteger(value) ||
      value < 0 ||
      value > 100000
    ) {
      throw new HttpError(`${field} debe ser un entero válido.`, 400);
    }

    return value;
  }

  if (field === "initiative_bonus") {
    if (
      !Number.isInteger(value) ||
      value < -100000 ||
      value > 100000
    ) {
      throw new HttpError(
        "El modificador de iniciativa debe ser un entero válido.",
        400
      );
    }

    return value;
  }

  if (field === "stats_json") {
    return parseJsonField(value, field, "object");
  }

  if (field === "saves_prof_json") {
    const parsedValue = parseJsonField(value, field, "array");
    const parsed = JSON.parse(parsedValue);

    if (
      !parsed.every(k => ABILITY_KEYS.includes(k)) ||
      new Set(parsed).size !== parsed.length
    ) {
      throw new HttpError("Las competencias de salvación no son válidas.", 400);
    }

    return parsedValue;
  }

  if ([ "death_successes", "death_failures" ].includes(field)) {
    if (!Number.isInteger(value) || value < 0 || value > 3) {
      throw new HttpError(`${field} debe estar entre 0 y 3.`, 400);
    }

    return value;
  }

  if (field === "skills_prof_json") {
    const parsedValue = parseJsonField(value, field, "object");
    const parsed = JSON.parse(parsedValue);

    for (const [key, level] of Object.entries(parsed)) {
      if (!SKILL_KEYS.includes(key) || ![1, 2].includes(level)) {
        throw new HttpError("Las competencias en habilidades no son válidas.", 400);
      }
    }

    return parsedValue;
  }

  if (field === "spell_levels_json") {
    if (value === null) return null;

    const parsedValue = parseJsonField(value, field, "array");
    const parsed = JSON.parse(parsedValue);

    if (
      parsed.length !== 20 ||
      !parsed.every(
        item => Number.isInteger(item) && item >= 0 && item <= 9
      )
    ) {
      throw new HttpError(
        "La progresión de espacios de conjuro no es válida.",
        400
      );
    }

    return parsedValue;
  }

  throw new HttpError("Campo no permitido.", 400);
}

async function getCharacter(db, id) {
  const character = await db
    .prepare("SELECT * FROM characters WHERE id = ?")
    .bind(id)
    .first();

  if (!character) {
    throw new HttpError("Personaje no encontrado.", 404);
  }

  const resourcesResult = await db
    .prepare(`
      SELECT *
      FROM resources
      WHERE character_id = ?
      ORDER BY sort_order ASC, name COLLATE NOCASE ASC
    `)
    .bind(id)
    .all();

  const entriesResult = await db
    .prepare(`
      SELECT *
      FROM entries
      WHERE character_id = ?
      ORDER BY sort_order ASC, name COLLATE NOCASE ASC
    `)
    .bind(id)
    .all();

  const entries = {
    abilities: [],
    spells: [],
    animals: [],
    inventory: []
  };

  for (const entry of entriesResult.results ?? []) {
    if (entries[entry.section]) {
      entries[entry.section].push(entry);
    }
  }

  return {
    ...character,
    stats: JSON.parse(character.stats_json),
    saves_prof: JSON.parse(character.saves_prof_json),
    skills_prof: JSON.parse(character.skills_prof_json || "{}"),
    spell_levels: character.spell_levels_json
      ? JSON.parse(character.spell_levels_json)
      : null,
    resources: resourcesResult.results ?? [],
    entries
  };
}

// GET /api/characters/:id
// Public: loads a complete character sheet.
export async function onRequestGet(context) {
  const id = parseId(context);
  const character = await getCharacter(context.env.DB, id);

  return json({ character });
}

// PUT /api/characters/:id
// Players may update gameplay fields.
// DM authentication is required for character-definition fields.
export async function onRequestPut(context) {
  const id = parseId(context);
  const body = await readJson(context.request);

  if (!body || typeof body !== "object" || Array.isArray(body)) {
    throw new HttpError("Solicitud no válida.", 400);
  }

  const fields = Object.keys(body);

  if (fields.length === 0) {
    throw new HttpError("No hay campos para actualizar.", 400);
  }

  const unknownFields = fields.filter(
    field => !CHARACTER_FIELDS.includes(field)
  );

  if (unknownFields.length > 0) {
    throw new HttpError(
      `Campos no permitidos: ${unknownFields.join(", ")}.`,
      400
    );
  }

  const requiresDM = fields.some(
    field => !PLAYER_FIELDS.includes(field)
  );

  if (requiresDM) {
    await requireDM(context.request, context.env);
  }

  const updates = fields.map(field => ({
    field,
    value: validateField(field, body[field])
  }));

  const currentCharacter = await context.env.DB
    .prepare("SELECT id, hp_current, death_successes, death_failures FROM characters WHERE id = ?")
    .bind(id)
    .first();

  if (!currentCharacter) {
    throw new HttpError("Personaje no encontrado.", 404);
  }

  // Regaining any HP ends the death-save state and clears both tracks.
  const regainingHP = updates.some(
    update => update.field === "hp_current" && update.value > 0
  );

  // Death saves are only valid at 0 HP and stop once either track reaches three.
  // A healing update is always allowed, including when the character is stable.
  if (
    !regainingHP &&
    fields.some(field => field === "death_successes" || field === "death_failures")
  ) {
    if (currentCharacter.hp_current !== 0) {
      throw new HttpError("Las salvaciones de muerte solo se realizan con 0 PG.", 400);
    }
    if (
      (currentCharacter.death_successes ?? 0) >= 3 ||
      (currentCharacter.death_failures ?? 0) >= 3
    ) {
      throw new HttpError("El personaje ya terminó sus salvaciones de muerte.", 400);
    }
  }

  if (regainingHP) {
    // Override any submitted counters: a character above 0 HP has no death-save marks.
    for (const field of ["death_successes", "death_failures"]) {
      const existing = updates.find(update => update.field === field);
      if (existing) existing.value = 0;
      else updates.push({ field, value: 0 });
    }
  }

  const now = Date.now();

  const statements = updates.map(({ field, value }) =>
    context.env.DB
      .prepare(`
        UPDATE characters
        SET ${field} = ?, updated_at = ?
        WHERE id = ?
      `)
      .bind(value, now, id)
  );

  await context.env.DB.batch(statements);

  const character = await getCharacter(context.env.DB, id);

  return json({ character });
}

// DELETE /api/characters/:id
// Protected: only the DM can delete a character.
export async function onRequestDelete(context) {
  const id = parseId(context);

  await requireDM(context.request, context.env);

  const result = await context.env.DB
    .prepare("DELETE FROM characters WHERE id = ?")
    .bind(id)
    .run();

  if (!result.meta || result.meta.changes === 0) {
    throw new HttpError("Personaje no encontrado.", 404);
  }

  return json({
    success: true,
    message: "Personaje eliminado correctamente."
  });
}