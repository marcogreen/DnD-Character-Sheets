
import {
  HttpError,
  json,
  readJson,
  requireDM
} from "../../_middleware.js";

import {
  validateId,
  validateEntryFields
} from "./_validation.js";

async function getEntry(db, id) {
  const entry = await db
    .prepare("SELECT * FROM entries WHERE id = ?")
    .bind(id)
    .first();

  if (!entry) {
    throw new HttpError("Entrada no encontrada.", 404);
  }

  return entry;
}

// PUT /api/entries/:id
export async function onRequestPut(context) {
  const id = validateId(context.params.id);
  const body = await readJson(context.request);

  if (!body || typeof body !== "object" || Array.isArray(body)) {
    throw new HttpError("Solicitud no válida.", 400);
  }

  const existing = await getEntry(context.env.DB, id);
  if (existing.section !== 'inventory' || (body.section !== undefined && body.section !== 'inventory')) {
    await requireDM(context.request, context.env);
  }

  const values = await validateEntryFields(
    body,
    existing.character_id,
    context.env.DB
  );

  const fields = Object.keys(values);

  const assignments = fields
    .map(field => `${field} = ?`)
    .join(", ");

  const bindings = fields.map(field => values[field]);
  const now = Date.now();

  await context.env.DB
    .prepare(`
      UPDATE entries
      SET ${assignments}, updated_at = ?
      WHERE id = ?
    `)
    .bind(...bindings, now, id)
    .run();

  const entry = await getEntry(context.env.DB, id);

  return json({ entry });
}

// DELETE /api/entries/:id
export async function onRequestDelete(context) {
  const id = validateId(context.params.id);
  const existing = await getEntry(context.env.DB, id);
  if (existing.section !== 'inventory') await requireDM(context.request, context.env);

  await context.env.DB
    .prepare("DELETE FROM entries WHERE id = ?")
    .bind(id)
    .run();

  return json({
    success: true,
    deletedId: id
  });
}