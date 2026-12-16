import { HttpError, json, readJson } from "../../_middleware.js";

const validId = (value, max = 150) =>
  typeof value === "string" && value.trim().length > 0 && value.length <= max;

export async function onRequestPost({ request, env }) {
  const body = await readJson(request);
  if (!body || typeof body !== "object" || Array.isArray(body)) {
    throw new HttpError("Solicitud no válida.", 400);
  }

  const { fromCharacterId, toCharacterId, entryId } = body;
  const quantity = body.quantity;
  if (!validId(fromCharacterId, 100) || !validId(toCharacterId, 100) ||
      !validId(entryId) || fromCharacterId === toCharacterId) {
    throw new HttpError("Personajes u objeto no válidos.", 400);
  }
  if (!Number.isSafeInteger(quantity) || quantity < 1 || quantity > 9999) {
    throw new HttpError("La cantidad debe ser un entero positivo.", 400);
  }

  const db = env.DB;
  const [sender, recipient, item] = await Promise.all([
    db.prepare("SELECT id, character_name, theme_color FROM characters WHERE id = ?").bind(fromCharacterId).first(),
    db.prepare("SELECT id, character_name FROM characters WHERE id = ?").bind(toCharacterId).first(),
    db.prepare("SELECT * FROM entries WHERE id = ? AND character_id = ? AND section = 'inventory'").bind(entryId, fromCharacterId).first()
  ]);
  if (!sender) throw new HttpError("Personaje remitente no encontrado.", 404);
  if (!recipient) throw new HttpError("Personaje destinatario no encontrado.", 404);
  if (!item) throw new HttpError("El objeto ya no está en el inventario del remitente.", 404);

  let meta;
  try { meta = JSON.parse(item.meta_json || "{}"); } catch { meta = {}; }
  const available = Math.max(0, Math.trunc(Number(meta.qty ?? 1)) || 0);
  if (quantity > available) {
    throw new HttpError("La cantidad disponible ha cambiado. Actualiza el inventario e inténtalo de nuevo.", 409);
  }

  const senderMeta = { ...meta, qty: available - quantity };
  const recipientMeta = { ...meta, qty: quantity };
  const now = Date.now();
  const newEntryId = crypto.randomUUID();
  const nextOrder = await db.prepare(
    "SELECT COALESCE(MAX(sort_order), -1) + 1 AS next_order FROM entries WHERE character_id = ? AND section = 'inventory'"
  ).bind(toCharacterId).first();

  const statements = [
    db.prepare(`
      UPDATE entries
      SET meta_json = ?, updated_at = ?
      WHERE id = ? AND character_id = ? AND section = 'inventory'
        AND updated_at = ?
        AND COALESCE(CAST(json_extract(meta_json, '$.qty') AS INTEGER), 1) = ?
    `).bind(JSON.stringify(senderMeta), now, entryId, fromCharacterId, item.updated_at, available),
    db.prepare(`
      INSERT INTO entries (
        id, character_id, section, name, timing, cost, tag, summary,
        details, min_level, spend_json, meta_json, sort_order, updated_at
      )
      SELECT ?, ?, 'inventory', name, timing, cost, tag, summary,
        details, min_level, spend_json, ?, ?, ?
      FROM entries
      WHERE id = ? AND character_id = ? AND section = 'inventory'
        AND updated_at = ? AND changes() = 1
    `).bind(newEntryId, toCharacterId, JSON.stringify(recipientMeta), Number(nextOrder?.next_order) || 0, now, entryId, fromCharacterId, now),
    db.prepare(`
      INSERT INTO session_feed (
        character_id, character_name, theme_color, event_type,
        title, result_main, result_sub, created_at
      )
      SELECT ?, ?, ?, 'transfer', ?, ?, ?, ?
      WHERE EXISTS (
        SELECT 1 FROM entries WHERE id = ? AND character_id = ? AND updated_at = ?
      )
    `).bind(
      sender.id, sender.character_name, sender.theme_color || '#8b5cf6',
      `Entregó a ${recipient.character_name}`,
      `${quantity} × ${item.name}`,
      quantity === available ? "Entrega de objeto" : "Entrega parcial",
      now, newEntryId, toCharacterId, now
    ),
  ];

  const results = await db.batch(statements);
  if ((results[0]?.meta?.changes ?? 0) !== 1 || (results[1]?.meta?.changes ?? 0) !== 1) {
    throw new HttpError("El inventario cambió durante la entrega. Actualiza e inténtalo de nuevo.", 409);
  }
  await db.prepare(`
    DELETE FROM session_feed
    WHERE id <= (SELECT id FROM session_feed ORDER BY id DESC LIMIT 1 OFFSET 200)
  `).run();

  return json({
    success: true,
    entryId: newEntryId,
    created_at: now,
    sender: sender.character_name,
    recipient: recipient.character_name,
    item: item.name,
    quantity
  }, 201);
}
