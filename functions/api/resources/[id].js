
import { HttpError, json, readJson } from "../../_middleware.js";

function parseId(context) {
  let id;

  try {
    id = decodeURIComponent(context.params.id);
  } catch {
    throw new HttpError("ID de recurso no válido.", 400);
  }

  if (
    typeof id !== "string" ||
    id.length === 0 ||
    id.length > 100
  ) {
    throw new HttpError("ID de recurso no válido.", 400);
  }

  return id;
}

function validateFields(body, allowedFields) {
  const unknown = Object.keys(body).filter(
    field => !allowedFields.includes(field)
  );

  if (unknown.length > 0) {
    throw new HttpError(
      `Campos no permitidos: ${unknown.join(", ")}.`,
      400
    );
  }
}

function parseResource(resource) {
  if (resource.by_level_json === null) {
    return null;
  }

  let byLevel;

  try {
    byLevel = JSON.parse(resource.by_level_json);
  } catch {
    throw new HttpError(
      "La progresión del recurso no es válida.",
      500
    );
  }

  if (
    !Array.isArray(byLevel) ||
    byLevel.length !== 20 ||
    !byLevel.every(
      value => Number.isInteger(value) && value >= 0 && value <= 100000
    )
  ) {
    throw new HttpError(
      "La progresión del recurso no es válida.",
      500
    );
  }

  return byLevel;
}

function getResourceMax(resource, level) {
  const byLevel = parseResource(resource);

  const max = byLevel
    ? byLevel[level - 1]
    : resource.max_base;

  if (!Number.isInteger(max) || max < 0 || max > 100000) {
    throw new HttpError(
      "El máximo configurado para el recurso no es válido.",
      500
    );
  }

  return max;
}

async function getCharacter(db, characterId) {
  const character = await db
    .prepare(`
      SELECT id, character_name, theme_color, level
      FROM characters
      WHERE id = ?
    `)
    .bind(characterId)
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

  return character;
}

async function getResource(db, resourceId) {
  const resource = await db
    .prepare("SELECT * FROM resources WHERE id = ?")
    .bind(resourceId)
    .first();

  if (!resource) {
    throw new HttpError("Recurso no encontrado.", 404);
  }

  if (
    !Number.isInteger(resource.current_val) ||
    resource.current_val < 0
  ) {
    throw new HttpError("El valor almacenado del recurso no es válido.", 500);
  }

  return resource;
}

async function insertFeed(db, character, resource, current, max, now) {
  const previous = resource.current_val;

  const change = current - previous;

  await db.prepare(`
    INSERT INTO session_feed (
      character_id,
      character_name,
      theme_color,
      event_type,
      title,
      result_main,
      result_sub,
      created_at
    )
    VALUES (?, ?, ?, 'spend', ?, ?, ?, ?)
  `).bind(
    character.id,
    character.character_name,
    character.theme_color,
    resource.name,
    `${current}/${max}`,
    change < 0 ? `${change}` : `+${change}`,
    now
  ).run();
}


async function applyAbsoluteChange(
  db,
  resource,
  character,
  target,
  now
) {
  const max = getResourceMax(resource, character.level);
  const current = Math.max(0, Math.min(max, target));

  await db.batch([
    db.prepare(`
      UPDATE resources
      SET current_val = ?, updated_at = ?
      WHERE id = ?
    `).bind(current, now, resource.id),

    db.prepare(`
      INSERT INTO session_feed (
        character_id,
        character_name,
        theme_color,
        event_type,
        title,
        result_main,
        result_sub,
        created_at
      )
      SELECT
        ?, ?, ?, 'spend', ?,
        printf('%d/%d', current_val, ?),
        'Valor establecido',
        ?
      FROM resources
      WHERE id = ?
    `).bind(
      character.id,
      character.character_name,
      character.theme_color,
      resource.name,
      max,
      now,
      resource.id
    )
  ]);

  return {
    ...resource,
    current_val: current,
    max_current: max,
    updated_at: now
  };
}



async function applyDelta(db, resource, character, delta, now) {
  const max = getResourceMax(resource, character.level);

  const results = await db.batch([
    db.prepare(`
      UPDATE resources
      SET
        current_val = MAX(0, MIN(?, current_val + ?)),
        updated_at = ?
      WHERE id = ?
      RETURNING current_val
    `).bind(max, delta, now, resource.id),

    db.prepare(`
      INSERT INTO session_feed (
        character_id,
        character_name,
        theme_color,
        event_type,
        title,
        result_main,
        result_sub,
        created_at
      )
      SELECT
        ?, ?, ?, 'spend', ?,
        printf('%d/%d', current_val, ?),
        ?,
        ?
      FROM resources
      WHERE id = ?
    `).bind(
      character.id,
      character.character_name,
      character.theme_color,
      resource.name,
      max,
      `Cambio solicitado: ${delta}`,
      now,
      resource.id
    )
  ]);

  const current = results[0]?.results?.[0]?.current_val;

  if (!Number.isInteger(current)) {
    throw new HttpError("No se pudo actualizar el recurso.", 500);
  }

  return {
    ...resource,
    current_val: current,
    max_current: max,
    updated_at: now
  };
}


// PATCH /api/resources/:id
// Public gameplay action: spend, restore, set, or apply a rest.
export async function onRequestPatch(context) {
  const resourceId = parseId(context);
  const body = await readJson(context.request);

  if (!body || typeof body !== "object" || Array.isArray(body)) {
    throw new HttpError("Solicitud no válida.", 400);
  }

  const hasDelta = Object.hasOwn(body, "delta");
  const hasSet = Object.hasOwn(body, "set");
  const hasRest = Object.hasOwn(body, "rest");

  if ([hasDelta, hasSet, hasRest].filter(Boolean).length !== 1) {
    throw new HttpError(
      "Debes indicar exactamente una acción: delta, set o rest.",
      400
    );
  }

  const now = Date.now();

  if (hasDelta || hasSet) {
    validateFields(body, [hasDelta ? "delta" : "set"]);

    const resource = await getResource(context.env.DB, resourceId);
    const character = await getCharacter(
      context.env.DB,
      resource.character_id
    );

    if (hasDelta) {
      if (
        !Number.isInteger(body.delta) ||
        Math.abs(body.delta) > 100000
      ) {
        throw new HttpError("El cambio de recurso no es válido.", 400);
      }

      const updated = await applyDelta(
        context.env.DB,
        resource,
        character,
        body.delta,
        now
      );

      return json({ resource: updated });
    }

    if (
      !Number.isInteger(body.set) ||
      Math.abs(body.set) > 100000
    ) {
      throw new HttpError("El valor del recurso no es válido.", 400);
    }

    const updated = await applyAbsoluteChange(
      context.env.DB,
      resource,
      character,
      body.set,
      now
    );

    return json({ resource: updated });
  }

  validateFields(body, ["rest", "characterId"]);

  if (
    body.rest !== "Descanso corto" &&
    body.rest !== "Descanso largo"
  ) {
    throw new HttpError("Tipo de descanso no válido.", 400);
  }

  if (
    typeof body.characterId !== "string" ||
    body.characterId.length === 0 ||
    body.characterId.length > 100
  ) {
    throw new HttpError("ID de personaje no válido.", 400);
  }

  const character = await getCharacter(
    context.env.DB,
    body.characterId
  );

  if (resourceId !== character.id) {
    throw new HttpError(
      "El ID del personaje no coincide con la ruta.",
      400
    );
  }

  const resourcesResult = await context.env.DB
    .prepare(`
      SELECT *
      FROM resources
      WHERE character_id = ?
      ORDER BY sort_order ASC
    `)
    .bind(character.id)
    .all();

  const resources = resourcesResult.results ?? [];
  const statements = [];
  const restored = [];

  for (const resource of resources) {
    const recovers =
      resource.reset_on === body.rest ||
      (
        body.rest === "Descanso largo" &&
        resource.reset_on === "Descanso corto"
      );

    if (!recovers) continue;

    const max = getResourceMax(resource, character.level);

    if (
      !Number.isInteger(resource.current_val) ||
      resource.current_val < 0
    ) {
      throw new HttpError(
        "El valor almacenado de un recurso no es válido.",
        500
      );
    }

    const current = Math.min(max, resource.current_val);

    if (current === max) continue;

    statements.push(
      context.env.DB.prepare(`
        UPDATE resources
        SET current_val = ?, updated_at = ?
        WHERE id = ?
      `).bind(max, now, resource.id)
    );

    restored.push({
      id: resource.id,
      name: resource.name,
      previous: current,
      current: max
    });
  }

  statements.push(
    context.env.DB.prepare(`
      INSERT INTO session_feed (
        character_id,
        character_name,
        theme_color,
        event_type,
        title,
        result_main,
        result_sub,
        created_at
      )
      VALUES (?, ?, ?, 'rest', ?, ?, '', ?)
    `).bind(
      character.id,
      character.character_name,
      character.theme_color,
      body.rest,
      `${restored.length} recursos recuperados`,
      now
    )
  );

  await context.env.DB.batch(statements);

  return json({
    success: true,
    rest: body.rest,
    characterId: character.id,
    restored
  });
}

function validateStructuralFields(body) {
  const allowedFields = [
    "name",
    "max_base",
    "reset_on",
    "min_level",
    "by_level_json",
    "sort_order"
  ];

  const unknown = Object.keys(body).filter(
    field => !allowedFields.includes(field)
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

// PUT /api/resources/:id
// DM-only: update resource configuration.
export async function onRequestPut(context) {
  const { requireDM } = await import("../../_middleware.js");
  await requireDM(context.request, context.env);

  const resourceId = parseId(context);
  const body = await readJson(context.request);

  if (!body || typeof body !== "object" || Array.isArray(body)) {
    throw new HttpError("Solicitud no válida.", 400);
  }

  const values = validateStructuralFields(body);

  const resource = await getResource(context.env.DB, resourceId);
  const character = await getCharacter(
    context.env.DB,
    resource.character_id
  );

  const max = values.by_level_json
    ? JSON.parse(values.by_level_json)[character.level - 1]
    : values.max_base;

  const current = Math.min(resource.current_val, max);
  const now = Date.now();

  await context.env.DB
    .prepare(`
      UPDATE resources
      SET
        name = ?,
        current_val = ?,
        max_base = ?,
        reset_on = ?,
        min_level = ?,
        by_level_json = ?,
        sort_order = ?,
        updated_at = ?
      WHERE id = ?
    `)
    .bind(
      values.name,
      current,
      values.max_base,
      values.reset_on,
      values.min_level,
      values.by_level_json,
      values.sort_order,
      now,
      resourceId
    )
    .run();

  const updated = await getResource(context.env.DB, resourceId);

  return json({
    resource: {
      ...updated,
      max_current: max
    }
  });
}

// DELETE /api/resources/:id
// DM-only: delete a resource.
export async function onRequestDelete(context) {
  const { requireDM } = await import("../../_middleware.js");
  await requireDM(context.request, context.env);

  const resourceId = parseId(context);
  const resource = await getResource(context.env.DB, resourceId);

  await context.env.DB
    .prepare("DELETE FROM resources WHERE id = ?")
    .bind(resourceId)
    .run();

  return json({
    success: true,
    id: resourceId,
    character_id: resource.character_id
  });
}

