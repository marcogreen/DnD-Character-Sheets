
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
  "skills_prof_json",
  "prepared_spells_max",
  "prepared_cantrips_max",
  "prepared_arcanum_max",
  "prepared_spells_json",
  "genx_state_json",
  "inhumano_state_json",
  "inventory_capacity"
];

// Players can change gameplay values, but not maximum HP.
const PLAYER_FIELDS = [
  "level",
  "hp_current",
  "hp_temp",
  "death_successes",
  "death_failures",
  "prepared_spells_json",
  "genx_state_json",
  "inhumano_state_json"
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


function spellLimits(character) {
  const level = Math.max(1, Math.min(20, Number(character.level) || 1));
  const classText = `${character.class_name || ""} ${character.short_class || ""}`.toLowerCase();
  let stats = {};
  try { stats = JSON.parse(character.stats_json || "{}"); } catch { stats = {}; }
  const modifier = key => Math.floor(((Number(stats[key]) || 10) - 10) / 2);
  const warlockSpells = [2,3,4,5,6,7,8,9,10,10,11,11,12,12,13,13,14,14,15,15];
  const warlockCantrips = [2,2,2,3,3,3,3,3,3,4,4,4,4,4,4,4,4,4,4,4];
  let spells = 0, cantrips = 0, arcanum = 0;
  if (classText.includes("paladín") || classText.includes("paladin")) {
    spells = level >= 2 ? Math.max(1, Math.floor(level / 2) + modifier("cha")) : 0;
  } else if (classText.includes("brujo") || classText.includes("warlock")) {
    spells = warlockSpells[level - 1];
    cantrips = warlockCantrips[level - 1];
    arcanum = level >= 17 ? 4 : level >= 15 ? 3 : level >= 13 ? 2 : level >= 11 ? 1 : 0;
  } else if (classText.includes("druida") || classText.includes("druid")) {
    spells = Math.max(1, level + modifier("wis"));
    cantrips = level >= 10 ? 4 : level >= 4 ? 3 : 2;
  } else if (classText.includes("clérigo") || classText.includes("cleric")) {
    spells = Math.max(1, level + modifier("wis"));
    cantrips = level >= 10 ? 4 : 3;
  } else if (classText.includes("mago") || classText.includes("wizard")) {
    spells = Math.max(1, level + modifier("int"));
    cantrips = level >= 10 ? 4 : 3;
  }
  if (character.prepared_spells_max !== null && character.prepared_spells_max !== undefined) {
    spells = Math.max(0, Math.min(100, Number(character.prepared_spells_max) || 0));
  }
  if (character.prepared_cantrips_max !== null && character.prepared_cantrips_max !== undefined) {
    cantrips = Math.max(0, Math.min(100, Number(character.prepared_cantrips_max) || 0));
  }
  if (character.prepared_arcanum_max !== null && character.prepared_arcanum_max !== undefined) {
    arcanum = Math.max(0, Math.min(100, Number(character.prepared_arcanum_max) || 0));
  }
  return { spells, cantrips, arcanum };
}

function isCantripEntry(entry) {
  return /^truco$/i.test(String(entry.tag || "").trim()) ||
    /^truco(?:\s|$)/i.test(String(entry.cost || "").trim());
}

function isMysticArcanumEntry(entry) {
  return /arcanum místico/i.test(String(entry.cost || ""));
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

  if (field === "inventory_capacity") {
    if (!Number.isInteger(value) || value < 0 || value > 10000) {
      throw new HttpError("La capacidad del inventario debe estar entre 0 y 10000 espacios.", 400);
    }
    return value;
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


  if (["prepared_spells_max", "prepared_cantrips_max", "prepared_arcanum_max"].includes(field)) {
    if (value === null) return null;
    if (!Number.isInteger(value) || value < 0 || value > 100) {
      throw new HttpError(`${field} debe ser un entero entre 0 y 100 o null.`, 400);
    }
    return value;
  }

  if (field === "genx_state_json" || field === "inhumano_state_json") {
    if (value === "null") return value;
    return parseJsonField(value, field, "object");
  }

  if (field === "prepared_spells_json") {
    const parsedValue = parseJsonField(value, field, "array");
    const parsed = JSON.parse(parsedValue);
    if (
      parsed.length > 100 ||
      !parsed.every(id => typeof id === "string" && id.length > 0 && id.length <= 150) ||
      new Set(parsed).size !== parsed.length
    ) {
      throw new HttpError("La selección de conjuros no es válida.", 400);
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
    prepared_spells: JSON.parse(character.prepared_spells_json || "[]"),
    genx_state: JSON.parse(character.genx_state_json || "null"),
    inhumano_state: JSON.parse(character.inhumano_state_json || "null"),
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
    .prepare("SELECT id, hp_current, death_successes, death_failures, class_name, short_class, level, stats_json, prepared_spells_max, prepared_cantrips_max, prepared_arcanum_max, prepared_spells_json, spell_levels_json FROM characters WHERE id = ?")
    .bind(id)
    .first();

  if (!currentCharacter) {
    throw new HttpError("Personaje no encontrado.", 404);
  }


  if (fields.includes("prepared_spells_json")) {
    const nextIds = JSON.parse(updates.find(update => update.field === "prepared_spells_json").value);
    const previousIds = JSON.parse(currentCharacter.prepared_spells_json || "[]");
    if (nextIds.length) {
      const placeholders = nextIds.map(() => "?").join(",");
      const found = await context.env.DB.prepare(
        `SELECT id, tag, cost FROM entries WHERE character_id = ? AND section = 'spells' AND id IN (${placeholders})`
      ).bind(id, ...nextIds).all();
      if ((found.results || []).length !== nextIds.length) {
        throw new HttpError("La selección contiene conjuros que no pertenecen a este personaje.", 400);
      }
      const limits = spellLimits({
        ...currentCharacter,
        ...Object.fromEntries(updates.map(update => [update.field, update.value]))
      });
      const added = nextIds.some(spellId => !previousIds.includes(spellId));
      if (added) {
        const leveled = found.results.filter(entry => !isCantripEntry(entry) && !isMysticArcanumEntry(entry)).length;
        const cantrips = found.results.filter(isCantripEntry).length;
        const arcanum = found.results.filter(isMysticArcanumEntry).length;
        if (leveled > limits.spells || cantrips > limits.cantrips || arcanum > limits.arcanum) {
          throw new HttpError("Has alcanzado el límite de conjuros, trucos o arcanos seleccionados.", 400);
        }
        let availableSpellLevel = null;
        try {
          const progression = currentCharacter.spell_levels_json
            ? JSON.parse(currentCharacter.spell_levels_json)
            : null;
          if (Array.isArray(progression)) availableSpellLevel = progression[Math.max(1, Math.min(20, Number(currentCharacter.level) || 1)) - 1];
        } catch { availableSpellLevel = null; }
        if (availableSpellLevel !== null && found.results.some(entry => {
          if (isCantripEntry(entry)) return false;
          const match = String(entry.tag || "").match(/^Nivel\s*(\d+)$/i);
          return match && Number(match[1]) > availableSpellLevel;
        })) {
          throw new HttpError("No puedes seleccionar conjuros de un nivel que todavía no tienes disponible.", 400);
        }
      }
    }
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