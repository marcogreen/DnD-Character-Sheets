import { HttpError, json, readJson } from "../_middleware.js";

const KEEP_LAST = 200;

const str = (v, max, field, required = true) => {
  const s = typeof v === "string" ? v.trim() : "";
  if (required && !s) throw new HttpError(`${field} no es válido.`, 400);
  if (s.length > max) throw new HttpError(`${field} es demasiado largo.`, 400);
  return s;
};

// GET /api/feed — últimos 50 eventos.
export async function onRequestGet({ env }) {
  const { results } = await env.DB
    .prepare("SELECT * FROM session_feed WHERE event_type IN ('roll', 'transfer') ORDER BY id DESC LIMIT 50")
    .all();
  return json({ feed: results ?? [] });
}

// POST /api/feed — registra una tirada (abierto a jugadores, sin DM).
export async function onRequestPost({ request, env }) {
  const body = await readJson(request);
  if (!body || typeof body !== "object" || Array.isArray(body)) {
    throw new HttpError("Solicitud no válida.", 400);
  }

  if (body.eventType !== undefined && body.eventType !== "roll") {
    throw new HttpError("Solo se permiten tiradas en el historial de sesión.", 400);
  }
  const eventType = "roll";

  const characterId = str(body.characterId, 100, "characterId");
  const title = str(body.title, 150, "title");
  const resultMain = str(String(body.resultMain ?? ""), 60, "resultMain");
  const resultSub = str(body.resultSub ?? "", 300, "resultSub", false);

  const character = await env.DB
    .prepare("SELECT id, character_name, theme_color FROM characters WHERE id = ?")
    .bind(characterId)
    .first();
  if (!character) throw new HttpError("Personaje no encontrado.", 404);

  const now = Date.now();
  const res = await env.DB.prepare(`
    INSERT INTO session_feed (
      character_id, character_name, theme_color,
      event_type, title, result_main, result_sub, created_at
    ) VALUES (?, ?, ?, ?, ?, ?, ?, ?)
  `).bind(
    character.id, character.character_name, character.theme_color,
    eventType, title, resultMain, resultSub, now
  ).run();

  // Conserva solo los últimos KEEP_LAST eventos.
  await env.DB.prepare(`
    DELETE FROM session_feed
    WHERE id <= (SELECT id FROM session_feed ORDER BY id DESC LIMIT 1 OFFSET ?)
  `).bind(KEEP_LAST).run();

  return json({ id: res.meta?.last_row_id ?? null, created_at: now }, 201);
}


// DELETE /api/feed — DM-only: clear the shared session history.
export async function onRequestDelete({ request, env }) {
  const { requireDM } = await import("../_middleware.js");
  await requireDM(request, env);
  const clearedAt = Date.now();
  await env.DB.batch([
    env.DB.prepare("DELETE FROM session_feed"),
    env.DB.prepare(`
      INSERT INTO app_config (key, value)
      VALUES ('session_feed_cleared_at', ?)
      ON CONFLICT(key) DO UPDATE SET value = excluded.value
    `).bind(String(clearedAt))
  ]);
  return json({ success: true, clearedAt });
}
