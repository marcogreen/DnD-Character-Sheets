
import {
  HttpError,
  json,
  readJson,
  requireDM
} from "../../_middleware.js";

import {
  validateEntryFields
} from "./_validation.js";

// POST /api/entries
export async function onRequestPost(context) {
  const body = await readJson(context.request);

  if (!body || typeof body !== "object" || Array.isArray(body)) {
    throw new HttpError("Solicitud no válida.", 400);
  }

  const { character_id, ...entryFields } = body;

  if (
    typeof character_id !== "string" ||
    character_id.length === 0 ||
    character_id.length > 100
  ) {
    throw new HttpError("ID de personaje no válido.", 400);
  }

  if (entryFields.section !== 'inventory') await requireDM(context.request, context.env);

  const character = await context.env.DB
    .prepare("SELECT id FROM characters WHERE id = ?")
    .bind(character_id)
    .first();

  if (!character) {
    throw new HttpError("Personaje no encontrado.", 404);
  }

  const values = await validateEntryFields(
    entryFields,
    character_id,
    context.env.DB,
    { requireAll: true }
  );

  const id = crypto.randomUUID();
  const now = Date.now();

  await context.env.DB
    .prepare(`
      INSERT INTO entries (
        id,
        character_id,
        section,
        name,
        timing,
        cost,
        tag,
        summary,
        details,
        min_level,
        spend_json,
        meta_json,
        sort_order,
        updated_at
      )
      VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
    `)
    .bind(
      id,
      character_id,
      values.section,
      values.name,
      values.timing,
      values.cost,
      values.tag,
      values.summary,
      values.details,
      values.min_level,
      values.spend_json,
      values.meta_json,
      values.sort_order,
      now
    )
    .run();

  const entry = await context.env.DB
    .prepare("SELECT * FROM entries WHERE id = ?")
    .bind(id)
    .first();

  return json({ entry }, 201);
}
