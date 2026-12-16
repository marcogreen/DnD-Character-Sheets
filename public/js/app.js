import * as api from './api.js';
import { clampLevel, escapeHtml as e, resourceMax, resourceCurrent, parseJson, spellPreparationLimits, preparedSpellCounts, isCantrip, isMysticArcanum, abilityResourcePairs, isEntryVisible, spellLevels } from './rules.js';
import { initSheetPane, renderSheetPane } from './ui/sheetPane.js';
import { initCardList } from './ui/cardList.js';
import { initSharedPane, renderSharedPane } from './ui/sharedPane.js';
import { initDmEditor } from './ui/dmEditor.js';

const SYNC_MS = 2500;
const $ = (s) => document.querySelector(s);
const COLOR = /^#[0-9a-fA-F]{6}$/;

const state = {
  characters: [],
  character: null,
  tab: 'personaje',
  compendio: 'spells',
  feed: [],
  feedClearedAt: 0,
  lastSync: 0,
  dirty: false,
  dm: false,
  filters: {},
  open: new Set(),
  openPanels: new Set(),
};
const ctx = { state, actions: {}, render: () => render() };

/* ---------- Utilidades de interfaz ---------- */
function toast(msg, kind = '') {
  const t = document.createElement('div');
  t.className = `toast ${kind}`;
  t.textContent = msg;
  $('#toast-root').append(t);
  setTimeout(() => t.remove(), 2800);
}

function ask(title, bodyHtml, buttons) {
  return new Promise((resolve) => {
    const d = document.createElement('dialog');
    d.innerHTML = `<form method="dialog"><h3>${e(title)}</h3>${bodyHtml}
      <div class="row">${buttons.map(([v, l]) => `<button value="${e(v)}" ${v === 'x' || v === 'cancel' ? 'formnovalidate' : ''}>${e(l)}</button>`).join('')}</div></form>`;
    d.addEventListener('close', () => { const v = d.returnValue || 'x'; d.remove(); resolve(v); });
    $('#modal-root').append(d);
    d.showModal();
  });
}

function askForm(title, bodyHtml, buttons) {
  return new Promise((resolve) => {
    const d = document.createElement('dialog');
    if (bodyHtml.includes('inventory-form')) d.classList.add('inventory-dialog');
    d.innerHTML = `<form method="dialog"><h3>${e(title)}</h3>${bodyHtml}
      <div class="row">${buttons.map(([v, l]) => `<button value="${e(v)}" ${v === 'x' || v === 'cancel' ? 'formnovalidate' : ''}>${e(l)}</button>`).join('')}</div></form>`;

    d.addEventListener('close', () => {
      const form = d.querySelector('form');
      const f = [...form.querySelectorAll('input, select, textarea')].map((input) => input.value);
      const v = d.returnValue || 'x';
      d.remove();
      resolve({ v, f });
    });

    $('#modal-root').append(d);
    d.showModal();
  });
}

function setStatus(ok) {
  const s = $('#sync-status');
  s.textContent = ok ? 'Sincronizado' : 'Sin conexión';
  s.classList.toggle('err', !ok);
}

const isEditing = () => {
  const a = document.activeElement;
  return !!a && $('#sheet-pane').contains(a) && /^(INPUT|TEXTAREA|SELECT)$/.test(a.tagName);
};

function render() {
  state.dirty = false;
  renderSheetPane(ctx);
  renderSharedPane(ctx);
}

/* ---------- Pantalla de bienvenida ---------- */
function renderWelcome() {
  const list = $('#character-list');
  if (!state.characters.length) { list.innerHTML = '<p class="muted">No hay personajes.</p>'; return; }
  list.innerHTML = state.characters.map((c) => {
    const color = COLOR.test(c.theme_color) ? c.theme_color : '#8b5cf6';
    return `<button class="char-card" style="--c:${color}" data-id="${e(c.id)}">
      <b>${e(c.character_name)}</b></button>`;
  }).join('');
}

async function loadList() {
  try {
    const data = await api.listCharacters();
    state.characters = Array.isArray(data) ? data : (data.characters || []);
  } catch { state.characters = []; }
  renderWelcome();
}

async function openCharacter(id) {
  let c;
  try { c = await api.getCharacter(id); } catch { return; }
  state.character = c;
  state.tab = 'personaje';
  state.feed = [];
  state.feedClearedAt = 0;
  state.lastSync = 0;
  document.documentElement.style.setProperty('--ac', COLOR.test(c.theme_color) ? c.theme_color : '#8b5cf6');
  $('#welcome').hidden = true;
  $('#app').hidden = false;
  $('#app').dataset.view = 'sheet';
  setView('sheet');
  render();
  startSync();
}

async function closeCharacter() {
  stopSync();
  state.character = null;
  document.documentElement.style.removeProperty('--ac');
  $('#app').hidden = true;
  $('#welcome').hidden = false;
  await loadList();
}

function setView(view) {
  $('#app').dataset.view = view;
  document.querySelectorAll('#mobile-switch [data-view]').forEach((b) => b.classList.toggle('active', b.dataset.view === view));
}

/* ---------- Sincronización (polling cada 2,5 s) ---------- */
let timer = null, running = false, pendingWrites = 0;

function schedule(ms) { clearTimeout(timer); if (running) timer = setTimeout(tick, ms); }
function startSync() { stopSync(); running = true; schedule(0); }
function stopSync() { running = false; clearTimeout(timer); }

const hydrated = (c) => (c && c.id ? c : c && c.character ? c.character : null);

async function tick() {
  if (!running || !state.character) return;
  if (document.hidden) return schedule(SYNC_MS);
  const id = state.character.id;
  try {
    const d = await api.sync(state.lastSync, id);
    if (!running || !state.character || state.character.id !== id) return;
    if (d.serverTime) state.lastSync = d.serverTime;
    const wasCleared = Number(d.feedClearedAt) > state.feedClearedAt;
    if (wasCleared) {
      state.feedClearedAt = Number(d.feedClearedAt);
      state.feed = [];
    }
    const newRolls = Array.isArray(d.feed)
      ? d.feed.filter((r) => ['roll', 'transfer'].includes(r.event_type) && r.created_at > state.feedClearedAt)
      : [];
    if (newRolls.length) {
      const seen = new Set(state.feed.map((r) => r.id));
      state.feed = [...newRolls.filter((r) => !seen.has(r.id)), ...state.feed]
        .sort((a, b) => b.id - a.id).slice(0, 50);
    }
    if ((newRolls.length || wasCleared) && pendingWrites === 0 && !isEditing()) renderSharedPane(ctx);
    const fresh = hydrated(d.character);
    if (d.characterUpdated && fresh && pendingWrites === 0) {
      state.character = fresh;
      if (isEditing()) state.dirty = true; else render();
    }
    setStatus(true);
  } catch { setStatus(false); }
  schedule(SYNC_MS);
}

/* ---------- Acciones ---------- */
async function write(fn) {
  pendingWrites++;
  try { return await fn(); }
  catch { await refresh(); }          // el error ya se muestra con el toast; se restaura el estado real
  finally { pendingWrites--; }
}

async function refresh() {
  if (!state.character) return;
  try { state.character = await api.getCharacter(state.character.id); render(); } catch { /* sin conexión */ }
}

ctx.write = write;
ctx.refresh = refresh;
ctx.ask = ask;
ctx.askForm = askForm;
ctx.toast = toast;
ctx.closeCharacter = closeCharacter;

ctx.actions.saveGenXState = async (nextState) => {
  const c = state.character;
  if (!c || c.id !== 'guerrero') return;
  c.genx_state = nextState;
  c.genx_state_json = JSON.stringify(nextState);
  render();
  await write(async () => {
    state.character = await api.updateCharacter(c.id, { genx_state_json: c.genx_state_json });
    render();
  });
};

ctx.actions.saveInhumanoState = async (nextState, fsDelta = 0) => {
  const c = state.character;
  if (!c || c.id !== 'inhumano') return;
  const resource = c.resources.find((item) => item.id === 'inhumano:fs');
  const level = clampLevel(c.level);
  if (!resource) return toast('No se encontró el recurso de Forma Salvaje.', 'err');
  const current = resourceCurrent(resource, level);
  const max = resourceMax(resource, level);
  const target = Math.max(0, Math.min(max, current + Number(fsDelta || 0)));
  if (target === current && fsDelta !== 0) return;
  c.inhumano_state = nextState;
  c.inhumano_state_json = JSON.stringify(nextState);
  resource.current_val = target;
  render();
  await write(async () => {
    if (target !== current) await api.changeResource(resource.id, { delta: target - current });
    state.character = await api.updateCharacter(c.id, { inhumano_state_json: c.inhumano_state_json });
    render();
  });
};

ctx.actions.setLevel = async (value) => {
  const c = state.character;
  const n = clampLevel(value);
  if (n === clampLevel(c.level)) return render();
  const fsResource = c.id === 'inhumano' ? c.resources.find((r) => r.id === 'inhumano:fs') : null;
  const fsStored = fsResource ? Math.max(0, Number(fsResource.current_val) || 0) : 0;
  const fsTarget = fsResource ? Math.min(fsStored, resourceMax(fsResource, n)) : fsStored;
  c.level = n;
  render();
  await write(async () => {
    state.character = await api.updateCharacter(c.id, { level: n });
    if (fsResource && fsTarget < fsStored) {
      await api.changeResource(fsResource.id, { delta: fsTarget - fsStored });
    }
    await refresh();
  });
};

ctx.actions.setVital = async (field, raw) => {
  const c = state.character;
  let v = Math.trunc(Number(raw));
  if (!Number.isFinite(v)) return render();
  v = Math.max(0, field === 'hp_current' ? Math.min(v, c.hp_max) : v);
  if (v === c[field]) return render();
  c[field] = v;
  render();
  await write(() => api.updateCharacter(c.id, { [field]: v }));
};

// Marca/desmarca una casilla de salvación de muerte (kind: 'ok' | 'bad').
ctx.actions.toggleDeath = async (kind, i) => {
  const c = state.character;
  const field = kind === 'ok' ? 'death_successes' : 'death_failures';
  const cur = Number(c[field]) || 0;
  const next = cur === i + 1 ? i : i + 1;
  c[field] = next;
  render();
  await write(() => api.updateCharacter(c.id, { [field]: next }));
};


ctx.actions.togglePreparedSpell = async (spellId) => {
  const c = state.character;
  if (!c) return;
  const entry = (c.entries?.spells || []).find(item => item.id === spellId);
  if (!entry) return;
  const selected = Array.isArray(c.prepared_spells)
    ? [...c.prepared_spells]
    : parseJson(c.prepared_spells_json, []) || [];
  const index = selected.indexOf(spellId);
  if (index >= 0) {
    selected.splice(index, 1);
  } else {
    const limits = spellPreparationLimits(c);
    const counts = preparedSpellCounts(c, selected);
    if (isCantrip(entry) ? counts.cantrips >= limits.maxCantrips : isMysticArcanum(entry) ? counts.arcanum >= limits.maxArcanum : counts.spells >= limits.maxSpells) {
      toast(isCantrip(entry) ? 'Has alcanzado el límite de trucos conocidos.' : isMysticArcanum(entry) ? 'Has alcanzado el límite de Arcanum Místico.' : 'Has alcanzado el límite de conjuros preparados/conocidos.', 'err');
      return;
    }
    selected.push(spellId);
  }
  c.prepared_spells = selected;
  c.prepared_spells_json = JSON.stringify(selected);
  render();
  await write(async () => {
    state.character = await api.updateCharacter(c.id, { prepared_spells_json: JSON.stringify(selected) });
    render();
  });
};

ctx.actions.castPreparedSpell = async (spellId) => {
  const c = state.character;
  const slotsId = c?.id === 'brujo' ? 'brujo:espacios' : c?.id === 'paladin' ? 'paladin:espacios' : null;
  if (!c || !slotsId) return;
  const selected = Array.isArray(c.prepared_spells)
    ? c.prepared_spells
    : parseJson(c.prepared_spells_json, []) || [];
  if (!selected.includes(spellId)) return;
  const entry = (c.entries?.spells || []).find(item => item.id === spellId);
  if (!entry || isCantrip(entry) || isMysticArcanum(entry) ||
      !isEntryVisible(entry, 'spells', clampLevel(c.level), spellLevels(c), state.dm)) return;
  const slots = c.resources?.find(resource => resource.id === slotsId);
  if (!slots) {
    toast('No se encontró el recurso de espacios de conjuro.', 'err');
    return;
  }
  if (resourceCurrent(slots, clampLevel(c.level)) < 1) {
    toast('No tienes espacios de conjuro disponibles.', 'err');
    return;
  }
  await ctx.actions.setResource(slots.id, { delta: -1 });
};

ctx.actions.setResource = async (id, change) => {
  const c = state.character;
  const r = c.resources.find((x) => x.id === id);
  if (!r) return;
  const level = clampLevel(c.level);
  const max = resourceMax(r, level);
  const cur = resourceCurrent(r, level);
  const target = 'pip' in change ? (cur === change.pip ? change.pip - 1 : change.pip) : cur + change.delta;
  const next = Math.max(0, Math.min(max, target));
  if (next === cur) return;
  r.current_val = next;
  render();
  await write(() => api.changeResource(id, 'pip' in change ? { set: next } : { delta: next - cur }));
};

ctx.actions.promptRest = async () => {
  const kind = await ask('Recuperar recursos', '<p>Elige el tipo de descanso.</p>',
    [['Descanso corto', 'Descanso corto'], ['Descanso largo', 'Descanso largo'], ['x', 'Cancelar']]);
  if (kind === 'x') return;
  const c = state.character;
  const level = clampLevel(c.level);
  c.resources.forEach((r) => {
    if (kind === 'Descanso largo' || r.reset_on === kind) r.current_val = resourceMax(r, level);
  });
  render();
  await write(async () => {
    if (c.id === 'guerrero') await api.updateCharacter(c.id, { genx_state_json: 'null' });
    await api.rest(c.id, kind);
    if (c.id === 'inhumano' && kind === 'Descanso corto') {
      const fs = c.resources.find((resource) => resource.id === 'inhumano:fs');
      if (fs) {
        const max = resourceMax(fs, level);
        const current = resourceCurrent(fs, level);
        const regain = Math.floor((max - current) / 2);
        if (regain > 0) await api.changeResource(fs.id, { delta: regain });
      }
    }
    await refresh();
  });
  toast('Recursos recuperados.');
};

ctx.actions.useEntry = async (entryId, section) => {
  const c = state.character;
  if (!c) return;

  const entries = c.entries?.[section] || [];
  const entry = entries.find((item) => item.id === entryId);
  if (!entry) return;

  const rawCosts = parseJson(entry.spend_json, []);
  const costs = section === 'abilities'
    ? abilityResourcePairs(entry, c)
    : (Array.isArray(rawCosts) ? rawCosts : []);
  if (!Array.isArray(costs) || !costs.length) return;

  const level = clampLevel(c.level);
  const changes = [];

  for (const [resourceOrId, amount] of costs) {
    const resource = section === 'abilities' ? resourceOrId : c.resources.find((item) =>
      String(item.id) === String(resourceOrId) ||
      String(item.id) === `${c.id}:${resourceOrId}`
    );
    const cost = Math.trunc(Number(amount));

    if (!resource || !Number.isFinite(cost) || cost <= 0) {
      toast('No se pudo validar el coste de esta acción.', 'err');
      return;
    }

    const current = resourceCurrent(resource, level);
    if (current < cost) {
      toast(`No tienes suficientes ${resource.name}.`, 'err');
      return;
    }

    changes.push({ resource, cost, current });
  }

  changes.forEach(({ resource, cost }) => {
    resource.current_val -= cost;
  });
  render();

  const result = await write(() => Promise.all(
    changes.map(({ resource, cost }) =>
      api.changeResource(resource.id, { delta: -cost })
    )
  ));

  if (result !== undefined) {
    await refresh();
    toast('Acción utilizada.');
  }
};

/* ---------- Arranque ---------- */
api.setErrorHandler((msg) => toast(msg, 'err'));
initSheetPane(ctx);
initSharedPane(ctx);
initCardList(ctx);
initDmEditor(ctx);
$('#btn-dm').hidden = false;
$('#btn-clear-feed').addEventListener('click', async () => {
  if (!state.dm) return;
  const confirm = await ask('Borrar historial', '<p>¿Eliminar todas las tiradas anteriores de la sesión para todos los jugadores?</p>', [['ok', 'Borrar historial'], ['x', 'Cancelar']]);
  if (confirm !== 'ok') return;
  try {
    const result = await api.clearFeed();
    state.feed = [];
    state.feedClearedAt = Number(result.clearedAt) || Date.now();
    renderSharedPane(ctx);
    toast('Historial de sesión borrado.');
  } catch { /* el error ya se mostró */ }
});

$('#character-list').addEventListener('click', (ev) => {
  const b = ev.target.closest('[data-id]');
  if (b) openCharacter(b.dataset.id);
});
$('#btn-switch-char').addEventListener('click', closeCharacter);
$('#mobile-switch').addEventListener('click', (ev) => {
  const b = ev.target.closest('[data-view]');
  if (b) setView(b.dataset.view);
});
$('#sheet-pane').addEventListener('focusout', () => {
  setTimeout(() => { if (state.dirty && !isEditing()) render(); }, 0);
});
document.addEventListener('visibilitychange', () => { if (!document.hidden && running) schedule(0); });

loadList();