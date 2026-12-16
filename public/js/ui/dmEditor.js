import * as api from '../api.js';
import { escapeHtml as e, parseJson, TIMING, ABILITIES, SKILLS, savesProf, skillRank } from '../rules.js';

const $ = (s) => document.querySelector(s);
const NAMES = { abilities: 'habilidad', spells: 'conjuro', animals: 'animal', inventory: 'objeto' };
const DEFAULTS = {
  abilities: ['Passive/Free', 'Utilidad'], spells: ['Action', 'Nivel 1'],
  animals: ['Passive/Free', 'Parcial'], inventory: ['Passive/Free', 'Objeto'],
};
const STATS = [['str', 'FUE'], ['dex', 'DES'], ['con', 'CON'], ['int', 'INT'], ['wis', 'SAB'], ['cha', 'CAR']];

export const renderAddButton = (section, name) =>
  `<div class="tools"><button data-dm="add" data-section="${section}">\u2795 A\u00f1adir ${name}</button></div>`;

/* ---------- Editor de recursos ---------- */
function renderResourceEditor(r, index) {
  const id = e(r.id);
  const progression = r.by_level_json
    ? (Array.isArray(r.by_level_json)
        ? r.by_level_json
        : parseJson(r.by_level_json, [])
      ).join(', ')
    : '';

  return `<div class="cfg resource-editor">
    <div class="tools">
      <button data-dm="rup" data-id="${id}">▲ Subir</button>
      <button data-dm="rdown" data-id="${id}">▼ Bajar</button>
      <button data-dm="rdup" data-id="${id}">Duplicar</button>
      <button class="danger" data-dm="rdel" data-id="${id}">Eliminar</button>
    </div>

    <small>ID: ${id}</small>

    <label>Nombre
      <input data-rf="name" data-id="${id}" value="${e(r.name)}">
    </label>

    <label>Máximo base
      <input type="number" min="0" max="100000"
        data-rf="max_base" data-id="${id}" value="${r.max_base}">
    </label>

    <label>Recuperación
      <select data-rf="reset_on" data-id="${id}">
        <option value="Descanso corto" ${r.reset_on === 'Descanso corto' ? 'selected' : ''}>Descanso corto</option>
        <option value="Descanso largo" ${r.reset_on === 'Descanso largo' ? 'selected' : ''}>Descanso largo</option>
      </select>
    </label>

    <label>Nivel mínimo
      <input type="number" min="1" max="20"
        data-rf="min_level" data-id="${id}" value="${r.min_level}">
    </label>

    <label>Progresión por nivel (20 valores separados por comas)
      <textarea data-rf="by_level_json" data-id="${id}"
        placeholder="Vacío = usar máximo base">${e(progression)}</textarea>
    </label>
  </div>`;
}

/* ---------- Marcado ---------- */
export function renderEntryEditor(en, section) {
  const id = e(en.id);
  const spend = (Array.isArray(parseJson(en.spend_json, [])) ? parseJson(en.spend_json, []) : []).map((p) => `${p[0]}:${p[1]}`).join(', ');
  const meta = parseJson(en.meta_json, {}) || {};
  const inv = section === 'inventory' ? `
    <label>Cantidad<input type="number" min="0" data-ef="meta" data-mk="qty" data-id="${id}" value="${e(meta.qty ?? '')}"></label>
    <label class="chk"><input type="checkbox" data-ef="meta" data-mk="equipped" data-id="${id}" ${meta.equipped ? 'checked' : ''}> Equipado</label>
    <label>Cargas (por ejemplo 10 / 10)<input data-ef="meta" data-mk="charges" data-id="${id}" value="${e(meta.charges ?? '')}"></label>
    <label>Peso<input data-ef="meta" data-mk="weight" data-id="${id}" value="${e(meta.weight ?? '')}"></label>` : '';
  return `<div class="tools">
      <button data-dm="up" data-id="${id}">\u25b2 Subir</button><button data-dm="down" data-id="${id}">\u25bc Bajar</button>
      <button data-dm="dup" data-id="${id}">Duplicar</button><button class="danger" data-dm="del" data-id="${id}">Eliminar</button></div>
    <div class="ed">
      <label>Nombre<input data-ef="name" data-id="${id}" value="${e(en.name)}"></label>
      <label>Tipo de acci\u00f3n<select data-ef="timing" data-id="${id}">${Object.entries(TIMING).map(([k, v]) =>
        `<option value="${e(k)}" ${en.timing === k ? 'selected' : ''}>${v.label}</option>`).join('')}</select></label>
      <label>Coste<input data-ef="cost" data-id="${id}" value="${e(en.cost ?? '')}"></label>
      <label>Categor\u00eda<input data-ef="tag" data-id="${id}" value="${e(en.tag ?? '')}"></label>
      <label>Disponible desde el nivel<input type="number" min="1" max="20" data-ef="min_level" data-id="${id}" value="${en.min_level}"></label>
      <label>Gasta recursos (id:cantidad, separados por comas)<input data-ef="spend" data-id="${id}" value="${e(spend)}"></label>
      ${inv}
      <label>Resumen<textarea data-ef="summary" data-id="${id}">${e(en.summary ?? '')}</textarea></label>
      <label>Descripci\u00f3n completa (**negrita**, *cursiva*)<textarea data-ef="details" data-id="${id}">${e(en.details ?? '')}</textarea></label>
    </div>`;
}

export function renderDmPanel(c, ctx) {
  const stats = c.stats || {};
  const spell = (Array.isArray(c.spell_levels) ? c.spell_levels : parseJson(c.spell_levels_json, null) || []).join(', ');
  const open = ctx.state.openPanels.has('char') ? 'open' : '';
  const resIds = c.resources.map((r) => r.id).join(', ') || 'ninguno';
  return `<details class="cfg dm-panel" data-dk="char" ${open}><summary>\u270f\ufe0f Modo DM: ${e(c.character_name)}</summary>
    <label>Nombre del personaje<input data-cf="character_name" value="${e(c.character_name)}"></label>
    <label>Nombre del jugador<input data-cf="player_name" value="${e(c.player_name ?? '')}"></label>
    <label>Clase<input data-cf="class_name" value="${e(c.class_name)}"></label>
    <label>Subt\u00edtulo (clase corta)<input data-cf="short_class" value="${e(c.short_class)}"></label>
    <label>Color de acento<input type="color" data-cf="theme_color" value="${e(c.theme_color)}"></label>
    <label>Capacidad máxima del inventario (espacios)<input type="number" min="0" max="10000" data-cf="inventory_capacity" value="${c.inventory_capacity ?? 20}"></label>
    <label>PG m\u00e1ximos<input type="number" min="0" data-cf="hp_max" value="${c.hp_max}"></label>
    <label>CA<input type="number" min="0" data-cf="ac" value="${c.ac}"></label>
    <label>Bonificador de iniciativa<input type="number" data-cf="initiative_bonus" value="${c.initiative_bonus}"></label>
    <label>Velocidad<input data-cf="speed" value="${e(c.speed)}"></label>
    ${STATS.map(([k, l]) => `<label>${l}<input type="number" min="1" max="30" data-cf="stat" data-sk="${k}" value="${e(stats[k] ?? 10)}"></label>`).join('')}
    <details class="cfg" data-dk="prof" ${ctx.state.openPanels.has('prof') ? 'open' : ''}>
      <summary>Competencias (salvaciones y habilidades)</summary>
      ${ABILITIES.map(([k, l]) => `<label>Salvaci\u00f3n ${l}<select data-cf="save_prof" data-sk="${k}">
        <option value="0">Sin competencia</option><option value="1" ${savesProf(c).includes(k) ? 'selected' : ''}>Competente</option></select></label>`).join('')}
      ${SKILLS.map(([k, l]) => `<label>${l}<select data-cf="skill_prof" data-sk="${k}">
        ${['Sin competencia', 'Competente', 'Pericia'].map((t, i) => `<option value="${i}" ${skillRank(c, k) === i ? 'selected' : ''}>${t}</option>`).join('')}</select></label>`).join('')}
    </details>
    <label>Nivel m\u00e1ximo de conjuro por nivel de personaje (20 n\u00fameros; vac\u00edo = sin l\u00edmite)<input data-cf="spell_levels" value="${e(spell)}"></label>
    <label>Límite de conjuros preparados/conocidos (vacío = automático)
      <input type="number" min="0" max="100" data-cf="prepared_spells_max" value="${e(c.prepared_spells_max ?? '')}" placeholder="Automático por clase y nivel">
    </label>
    <label>Límite de trucos conocidos (vacío = automático)
      <input type="number" min="0" max="100" data-cf="prepared_cantrips_max" value="${e(c.prepared_cantrips_max ?? '')}" placeholder="Automático por clase y nivel">
    </label>
    <label>Límite de Arcanum Místico (vacío = automático)
      <input type="number" min="0" max="100" data-cf="prepared_arcanum_max" value="${e(c.prepared_arcanum_max ?? '')}" placeholder="Automático por clase y nivel">
    </label>
    <small>Deja los límites vacíos para usar la progresión automática. Escribe 0 para desactivar esa selección.</small>
    <small>IDs de recursos para «Gasta recursos»: ${e(resIds)}</small>

    <details class="cfg" open>
      <summary>Administrar recursos (${c.resources.length})</summary>
      <div class="tools">
        <button data-dm="radd">➕ Añadir recurso</button>
      </div>
      ${c.resources.length
        ? c.resources.map((r, i) => renderResourceEditor(r, i)).join('')
        : '<p class="muted">Este personaje no tiene recursos.</p>'}
    </details>
    <div class="tools">
      <button data-dm="export">Exportar copia de seguridad</button>
      <button data-dm="pw">Cambiar contrase\u00f1a</button>
      <button class="danger" data-dm="delchar">Eliminar personaje</button>
      <button data-dm="exit">Salir del modo DM</button>
    </div></details>`;
}

/* ---------- Utilidades ---------- */
const findEntry = (c, id) => {
  for (const section of Object.keys(c.entries || {})) {
    const en = c.entries[section].find((x) => x.id === id);
    if (en) return { en, section };
  }
  return null;
};

function spendJson(raw) {
  const pairs = String(raw).split(/[,;]+/)
    .map((x) => x.trim().split(/[:\u00d7*]/))
    .map(([id, n]) => [(id || '').trim(), Math.max(1, parseInt(n, 10) || 1)])
    .filter((p) => p[0]);
  return pairs.length ? JSON.stringify(pairs) : null;
}

function metaJson(en, key, raw) {
  const meta = { ...(parseJson(en.meta_json, {}) || {}) };
  if (key === 'equipped') meta.equipped = !!raw;
  else if (raw === '' || raw == null) delete meta[key];
  else if (key === 'charges') meta.charges = String(raw);
  else { const n = Number(raw); if (Number.isFinite(n)) meta[key] = n; else delete meta[key]; }
  return Object.keys(meta).length ? JSON.stringify(meta) : null;
}

function spellList(raw) {
  const a = String(raw).split(/[,;\s]+/).filter((x) => x !== '').map(Number).filter(Number.isFinite)
    .map((n) => Math.max(0, Math.min(9, Math.trunc(n))));
  if (!a.length) return null;
  while (a.length < 20) a.push(a[a.length - 1]);
  return JSON.stringify(a.slice(0, 20));
}

/* ---------- Acciones de entradas ---------- */
async function saveEntry(ctx, id, field, raw, mk) {
  const f = findEntry(ctx.state.character, id);
  if (!f) return;
  const { en } = f;
  let key = field, value;
  if (field === 'min_level') value = Math.max(1, Math.min(20, Math.trunc(Number(raw)) || 1));
  else if (field === 'spend') { key = 'spend_json'; value = spendJson(raw); }
  else if (field === 'meta') { key = 'meta_json'; value = metaJson(en, mk, raw); }
  else value = String(raw);
  if (en[key] === value) return;
  en[key] = value;
  ctx.render();
  await ctx.write(async () => { Object.assign(en, await api.updateEntry(id, { [key]: value })); });
}

async function moveEntry(ctx, id, dir) {
  const c = ctx.state.character;
  const f = findEntry(c, id);
  if (!f) return;
  const arr = c.entries[f.section];
  const i = arr.indexOf(f.en), j = i + dir;
  if (j < 0 || j >= arr.length) return;
  [arr[i], arr[j]] = [arr[j], arr[i]];
  const changed = [];
  arr.forEach((x, k) => { if (x.sort_order !== k) { x.sort_order = k; changed.push([x.id, k]); } });
  ctx.render();
  await ctx.write(() => Promise.all(changed.map(([eid, k]) => api.updateEntry(eid, { sort_order: k }))));
}

async function createEntry(ctx, section, base = {}) {
  const c = ctx.state.character;
  const last = Math.max(-1, ...((c.entries[section] || []).map((x) => Number(x.sort_order) || 0)));
  const [timing, tag] = DEFAULTS[section];
  const payload = {
    character_id: c.id, section, name: `Nuevo ${NAMES[section]}`, timing, cost: '', tag,
    summary: '', details: '', min_level: 1, spend_json: null,
    meta_json: section === 'inventory' ? JSON.stringify({ qty: 1, equipped: false }) : null,
    sort_order: last + 1, ...base,
  };
  if (await ctx.write(() => api.createEntry(payload))) { await ctx.refresh(); ctx.toast('Elemento creado.'); }
}

async function duplicateEntry(ctx, id) {
  const f = findEntry(ctx.state.character, id);
  if (!f) return;
  const { en, section } = f;
  await createEntry(ctx, section, {
    name: `${en.name} (copia)`, timing: en.timing, cost: en.cost ?? '', tag: en.tag ?? '',
    summary: en.summary ?? '', details: en.details ?? '', min_level: en.min_level,
    spend_json: en.spend_json ?? null, meta_json: en.meta_json ?? null,
  });
}

async function deleteEntry(ctx, id) {
  const f = findEntry(ctx.state.character, id);
  if (!f) return;
  const v = await ctx.ask('Eliminar', `<p>\u00bfEliminar \u00ab${e(f.en.name)}\u00bb de forma definitiva?</p>`, [['ok', 'Eliminar'], ['x', 'Cancelar']]);
  if (v !== 'ok') return;
  if (await ctx.write(() => api.deleteEntry(id))) {
    const arr = ctx.state.character.entries[f.section];
    arr.splice(arr.indexOf(f.en), 1);
    ctx.state.open.delete(id);
    ctx.render();
    ctx.toast('Elemento eliminado.');
  }
}

/* ---------- Acciones de personaje ---------- */
function resourcePayload(r) {
  const rawProgression = r.by_level_json;
  let values = null;

  if (Array.isArray(rawProgression)) {
    values = rawProgression;
  } else if (rawProgression !== null && rawProgression !== undefined && String(rawProgression).trim()) {
    const progression = String(rawProgression).trim();
    try {
      const parsed = JSON.parse(progression);
      values = Array.isArray(parsed)
        ? parsed
        : progression.split(/[,;\s]+/).map(Number);
    } catch {
      values = progression.split(/[,;\s]+/).map(Number);
    }
  }

  let by_level_json = null;
  if (values !== null) {
    if (
      values.length !== 20 ||
      !values.every((n) => Number.isInteger(n) && n >= 0 && n <= 100000)
    ) {
      throw new Error('La progresión debe contener exactamente 20 números enteros no negativos.');
    }
    by_level_json = values;
  }

  return {
    name: String(r.name).trim(),
    max_base: Math.trunc(Number(r.max_base)),
    reset_on: r.reset_on,
    min_level: Math.trunc(Number(r.min_level)),
    by_level_json,
    sort_order: Math.max(0, Math.trunc(Number(r.sort_order)) || 0),
  };
}

async function saveResource(ctx, id, field, raw) {
  const c = ctx.state.character;
  const r = c.resources.find((x) => String(x.id) === String(id));
  if (!r) return;

  const updated = { ...r, [field]: raw };

  try {
    const payload = resourcePayload(updated);

    if (
      !payload.name ||
      !Number.isInteger(payload.max_base) ||
      payload.max_base < 0 ||
      !Number.isInteger(payload.min_level) ||
      payload.min_level < 1 ||
      payload.min_level > 20
    ) {
      throw new Error('Revisa el nombre, máximo y nivel mínimo del recurso.');
    }

    await ctx.write(async () => {
      await api.updateResource(id, payload);
      await ctx.refresh();
    });
  } catch (err) {
    ctx.toast(err.message || 'No se pudo guardar el recurso.', 'err');
    ctx.render();
  }
}

async function createResource(ctx, base = {}) {
  const c = ctx.state.character;
  const last = Math.max(-1, ...c.resources.map((r) => Number(r.sort_order) || 0));

  const payload = {
    character_id: c.id,
    name: 'Nuevo recurso',
    max_base: 1,
    reset_on: 'Descanso largo',
    min_level: 1,
    by_level_json: null,
    sort_order: last + 1,
    ...base,
  };

  if (await ctx.write(() => api.createResource(payload))) {
    await ctx.refresh();
    ctx.toast('Recurso creado.');
  }
}

async function duplicateResource(ctx, id) {
  const r = ctx.state.character.resources.find((x) => String(x.id) === String(id));
  if (!r) return;

  await createResource(ctx, {
    name: `${r.name} (copia)`,
    max_base: r.max_base,
    reset_on: r.reset_on,
    min_level: r.min_level,
    by_level_json: r.by_level_json
      ? (Array.isArray(r.by_level_json)
          ? r.by_level_json
          : parseJson(r.by_level_json, []))
      : null,
  });
}

async function moveResource(ctx, id, direction) {
  const c = ctx.state.character;
  const resources = c.resources;
  const index = resources.findIndex((r) => String(r.id) === String(id));
  if (index < 0) return;

  const target = index + direction;
  if (target < 0 || target >= resources.length) return;

  [resources[index], resources[target]] =
    [resources[target], resources[index]];

  const updates = resources.map((r, i) => ({
    ...r,
    sort_order: i,
  }));

  try {
    await ctx.write(async () => {
      for (const r of updates) {
        await api.updateResource(r.id, resourcePayload(r));
      }
      await ctx.refresh();
    });
  } catch {
    await ctx.refresh();
  }
}

async function deleteResource(ctx, id) {
  const c = ctx.state.character;
  const r = c.resources.find((x) => String(x.id) === String(id));
  if (!r) return;

  const v = await ctx.ask(
    'Eliminar recurso',
    `<p>¿Eliminar definitivamente el recurso «${e(r.name)}»?</p>
     <p class="muted">Las habilidades que lo referencien dejarán de poder gastarlo.</p>`,
    [['ok', 'Eliminar'], ['x', 'Cancelar']]
  );

  if (v !== 'ok') return;

  if (await ctx.write(() => api.deleteResource(id))) {
    await ctx.refresh();
    ctx.toast('Recurso eliminado.');
  }
}

async function saveCharacter(ctx, field, raw, sk) {
  const c = ctx.state.character;
  let patch;
  if (field === 'stat') {
    const n = Math.trunc(Number(raw));
    if (!Number.isFinite(n) || n < 1 || n > 30) return ctx.render();
    patch = { stats_json: JSON.stringify({ ...(c.stats || {}), [sk]: n }) };
  } else if (field === 'save_prof') {
    const cur = new Set(c.saves_prof || []);
    Number(raw) ? cur.add(sk) : cur.delete(sk);
    patch = { saves_prof_json: JSON.stringify([...cur]) };
  } else if (field === 'skill_prof') {
    const cur = { ...(c.skills_prof || {}) };
    Number(raw) ? (cur[sk] = Number(raw)) : delete cur[sk];
    patch = { skills_prof_json: JSON.stringify(cur) };
  } else if (field === 'spell_levels') {
    patch = { spell_levels_json: spellList(raw) };
  } else if (['prepared_spells_max', 'prepared_cantrips_max', 'prepared_arcanum_max'].includes(field)) {
    const n = String(raw).trim() === '' ? null : Number(raw);
    if (n !== null && (!Number.isInteger(n) || n < 0 || n > 100)) return ctx.render();
    patch = { [field]: n };
  } else if (['inventory_capacity', 'hp_max', 'ac', 'initiative_bonus'].includes(field)) {
    const n = Math.trunc(Number(raw));
    if (!Number.isFinite(n) || (field === 'inventory_capacity' && (n < 0 || n > 10000))) return ctx.render();
    patch = { [field]: n };
    if (field === 'hp_max' && c.hp_current > n) patch.hp_current = n;
  } else patch = { [field]: String(raw) };

  Object.assign(c, patch);
  if (patch.stats_json) c.stats = JSON.parse(patch.stats_json);
  if (patch.saves_prof_json) c.saves_prof = JSON.parse(patch.saves_prof_json);
  if (patch.skills_prof_json) c.skills_prof = JSON.parse(patch.skills_prof_json);
  if ('spell_levels_json' in patch) c.spell_levels = patch.spell_levels_json ? JSON.parse(patch.spell_levels_json) : null;
  if (patch.theme_color) document.documentElement.style.setProperty('--ac', patch.theme_color);
  ctx.render();
  await ctx.write(async () => { ctx.state.character = await api.updateCharacter(c.id, patch); ctx.render(); });
}

async function exportBackup(ctx) {
  try {
    const list = await api.listCharacters();
    const items = Array.isArray(list) ? list : list.characters || [];
    const characters = [];
    for (const it of items) characters.push(await api.getCharacter(it.id));
    const blob = new Blob([JSON.stringify({ version: 1, exported_at: new Date().toISOString(), characters }, null, 2)], { type: 'application/json' });
    const a = document.createElement('a');
    a.href = URL.createObjectURL(blob);
    a.download = `personajes-${new Date().toISOString().slice(0, 10)}.json`;
    a.click();
    setTimeout(() => URL.revokeObjectURL(a.href), 500);
    ctx.toast('Copia de seguridad exportada.');
  } catch { /* el error ya se mostr\u00f3 */ }
}

/* ---------- Acceso del DM ---------- */
async function login(ctx) {
  const { v, f } = await ctx.askForm(
    'Acceso del DM',
    `<div class="dm-auth-fields">
       <input type="password" autocomplete="current-password" placeholder="Contraseña">
       <input type="password" autocomplete="new-password" placeholder="Repite la contraseña">
       <input type="password" autocomplete="off" placeholder="Secreto de configuración">
     </div>
     <p class="muted">Para crear la contraseña por primera vez necesitas el secreto de configuración.</p>`,
    [['login', 'Entrar'], ['setup', 'Crear contraseña'], ['x', 'Cancelar']]
  );

  if (v === 'x') return;

  if (v === 'login') {
    if (f[0].length < 12 || f[0].length > 128) {
      return ctx.toast('La contraseña debe tener entre 12 y 128 caracteres.', 'err');
    }

    try {
      await api.dmAuth('login', f[0]);
    } catch {
      return;
    }
  } else if (v === 'setup') {
    if (f[0].length < 12 || f[0].length > 128 || f[0] !== f[1]) {
      return ctx.toast('La contraseña debe tener entre 12 y 128 caracteres y ambas entradas deben coincidir.', 'err');
    }

    if (!f[2]) {
      return ctx.toast('Falta el secreto de configuración.', 'err');
    }

    try {
      await api.dmAuth('setup', f[0], undefined, f[2]);
    } catch {
      return;
    }
  }

  ctx.state.dm = true;
  ctx.render();
  ctx.toast('Modo DM activo.');
}

async function changePassword(ctx) {
  const { v, f } = await ctx.askForm('Cambiar contrase\u00f1a',
    '<input type="password" autocomplete="current-password" placeholder="Contrase\u00f1a actual"><input type="password" autocomplete="new-password" placeholder="Contrase\u00f1a nueva">',
    [['ok', 'Guardar'], ['x', 'Cancelar']]);
  if (v !== 'ok') return;
  if (f[1].length < 12 || f[1].length > 128) {
    return ctx.toast('La contraseña debe tener entre 12 y 128 caracteres.', 'err');
  }
  try { await api.dmAuth('change', f[0], f[1]); ctx.toast('Contrase\u00f1a cambiada.'); } catch { /* ya mostrado */ }
}

async function toggleDm(ctx) {
  if (ctx.state.dm) { ctx.state.dm = false; api.setDmToken(null); return ctx.render(); }
  if (api.hasDmToken()) { ctx.state.dm = true; return ctx.render(); }
  await login(ctx);
}

/* ---------- Eventos ---------- */
export function initDmEditor(ctx) {
  const root = $('#sheet-content');
  $('#btn-dm').addEventListener('click', () => toggleDm(ctx));

  root.addEventListener('toggle', (ev) => {
    const k = ev.target.dataset && ev.target.dataset.dk;
    if (k) ev.target.open ? ctx.state.openPanels.add(k) : ctx.state.openPanels.delete(k);
  }, true);

  root.addEventListener('change', (ev) => {
    const t = ev.target;
    if (!ctx.state.dm) return;
    if (t.dataset.ef) {
      saveEntry(ctx, t.dataset.id, t.dataset.ef, t.type === 'checkbox' ? t.checked : t.value, t.dataset.mk);
    } else if (t.dataset.cf) {
      saveCharacter(ctx, t.dataset.cf, t.value, t.dataset.sk);
    } else if (t.dataset.rf) {
      saveResource(ctx, t.dataset.id, t.dataset.rf, t.value);
    }
  });

  root.addEventListener('click', async (ev) => {
    const b = ev.target.closest('[data-dm]');
    if (!b || !ctx.state.dm) return;
    const a = b.dataset.dm, id = b.dataset.id;
    if (a === 'add') await createEntry(ctx, b.dataset.section);
    else if (a === 'radd') await createResource(ctx);
    else if (a === 'rdup') await duplicateResource(ctx, id);
    else if (a === 'rup') await moveResource(ctx, id, -1);
    else if (a === 'rdown') await moveResource(ctx, id, 1);
    else if (a === 'rdel') await deleteResource(ctx, id);
    else if (a === 'up') await moveEntry(ctx, id, -1);
    else if (a === 'down') await moveEntry(ctx, id, 1);
    else if (a === 'dup') await duplicateEntry(ctx, id);
    else if (a === 'del') await deleteEntry(ctx, id);
    else if (a === 'export') await exportBackup(ctx);
    else if (a === 'pw') await changePassword(ctx);
    else if (a === 'exit') await toggleDm(ctx);
    else if (a === 'delchar') {
      const c = ctx.state.character;
      const v = await ctx.ask('Eliminar personaje', `<p>\u00bfEliminar a \u00ab${e(c.character_name)}\u00bb con todos sus recursos y entradas? No se puede deshacer.</p>`, [['ok', 'Eliminar'], ['x', 'Cancelar']]);
      if (v === 'ok' && await ctx.write(() => api.deleteCharacter(c.id))) { ctx.state.dm = false; await ctx.closeCharacter(); ctx.toast('Personaje eliminado.'); }
    }
  });
}