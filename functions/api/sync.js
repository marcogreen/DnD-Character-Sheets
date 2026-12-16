
import {
  HttpError,
  json
} from "../_middleware.js";

function parseSyncParams(url) {
  const sinceParam = url.searchParams.get("since") ?? "0";
  const characterId = url.searchParams.get("characterId");

  const since = Number(sinceParam);

  if (
    !Number.isSafeInteger(since) ||
    since < 0
  ) {
    throw new HttpError("Marca de sincronización no válida.", 400);
  }

  if (
    typeof characterId !== "string" ||
    characterId.length === 0 ||
    characterId.length > 100
  ) {
    throw new HttpError("ID de personaje no válido.", 400);
  }

  return { since, characterId };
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
    resources: resourcesResult.results ?? [],
    entries
  };
}

// GET /api/sync?since=<timestamp_ms>&characterId=<active_id>
export async function onRequestGet(context) {
  const { since, characterId } = parseSyncParams(
    new URL(context.request.url)
  );

  const db = context.env.DB;
  const serverTime = Date.now();

  // Confirm that the requested character exists.
  const exists = await db
    .prepare("SELECT id FROM characters WHERE id = ?")
    .bind(characterId)
    .first();

  if (!exists) {
    throw new HttpError("Personaje no encontrado.", 404);
  }

  // Check whether the character or any of its related data changed.
  const changeResult = await db
    .prepare(`
      SELECT
        (
          EXISTS (
            SELECT 1
            FROM characters
            WHERE id = ? AND updated_at > ?
          )
          OR EXISTS (
            SELECT 1
            FROM resources
            WHERE character_id = ? AND updated_at > ?
          )
          OR EXISTS (
            SELECT 1
            FROM entries
            WHERE character_id = ? AND updated_at > ?
          )
        ) AS changed
    `)
    .bind(
      characterId, since,
      characterId, since,
      characterId, since
    )
    .first();

  const characterUpdated = Boolean(changeResult?.changed);

  // Retrieve only roll history; resource activity is never shown in the session panel.
  const feedResult = await db
    .prepare(`
      SELECT *
      FROM session_feed
      WHERE event_type IN ('roll', 'transfer') AND created_at >= ?
      ORDER BY created_at ASC, id ASC
      LIMIT 50
    `)
    .bind(since)
    .all();

  const clearedResult = await db
    .prepare("SELECT value FROM app_config WHERE key = 'session_feed_cleared_at'")
    .first();
  const feedClearedAt = Number(clearedResult?.value) || 0;

  // Only load the complete character when something changed.
  const character = characterUpdated
    ? await getCharacter(db, characterId)
    : null;

  return json({
    serverTime,
    feed: feedResult.results ?? [],
    feedClearedAt,
    characterUpdated,
    character
  });
}