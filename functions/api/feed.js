import { HttpError, json, readJson } from "../_middleware.js";

const EVENT_TYPES = ["roll", "spend", "rest", "hp"];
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
    .prepare("SELECT * FROM session_feed ORDER BY id DESC LIMIT 50")
    .all();
  return json({ feed: results ?? [] });
}

// POST /api/feed — registra una tirada (abierto a jugadores, sin DM).
export async function onRequestPost({ request, env }) {
  const body = await readJson(request);
  if (!body || typeof body !== "object" || Array.isArray(body)) {
    throw new HttpError("Solicitud no válida.", 400);
  }

  const eventType = body.eventType ?? "roll";
  if (!EVENT_TYPES.includes(eventType)) throw new HttpError("Tipo de evento no válido.", 400);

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
