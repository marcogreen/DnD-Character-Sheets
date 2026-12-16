import {
  escapeHtml as e, formatRichText, clampLevel, isEntryVisible, spellLevels,
  parseJson, resourceMax, resourceCurrent, TIMING,
  spellPreparationLimits, preparedSpellCounts, isCantrip, isMysticArcanum, abilityResourcePairs
} from '../rules.js';
import { renderEntryEditor, renderAddButton } from './dmEditor.js';
import { renderInventorySlot, bindInventory } from './inventory.js';

const $ = (s) => document.querySelector(s);
const TIMING_CHIPS = [['all', 'Todas'], ...Object.entries(TIMING).map(([k, v]) => [k, v.label])];
const WITH_TIMING = new Set(['abilities', 'spells']);
const NAMES = { abilities: 'habilidad', spells: 'conjuro', animals: 'animal', inventory: 'objeto' };
const s = (x) => x ?? '';
const displayTag = (entry, character) => character?.id === 'inhumano' && String(entry.tag || '').startsWith('Glosario ·') ? 'Glosario' : entry.tag;

const filters = (ctx, section) => (ctx.state.filters[section] ||= { q: '', timing: 'all', tag: 'all' });

function entriesFor(ctx, section) {
  const c = ctx.state.character;
  const level = clampLevel(c.level);
  const levels = spellLevels(c);
  const selectedSpells = section === 'spells' ? new Set(preparedIds(c)) : new Set();
  const base = ((c.entries && c.entries[section]) || [])
    .filter((en) => isEntryVisible(en, section, level, levels, ctx.state.dm) || selectedSpells.has(en.id));
  const f = filters(ctx, section);
  const tags = [...new Set(base.map((en) => displayTag(en, c)).filter(Boolean))];
  if (f.tag !== 'all' && !tags.includes(f.tag)) f.tag = 'all';
  const ql = f.q.trim().toLowerCase();
  const list = base.filter((en) =>
    (f.timing === 'all' || en.timing === f.timing) &&
    (f.tag === 'all' ? displayTag(en, c) !== 'Información' : displayTag(en, c) === f.tag) &&
    (!ql || `${s(en.name)} ${s(en.summary)} ${s(en.details)} ${s(en.tag)}`.toLowerCase().includes(ql)));
  return { list, tags, f };
}

function preparedIds(character) {
  return Array.isArray(character.prepared_spells)
    ? character.prepared_spells
    : parseJson(character.prepared_spells_json, []) || [];
}

function spendPairs(en, c, section) {
  if (section === 'abilities') return abilityResourcePairs(en, c);
  const raw = parseJson(en.spend_json, []);
  if (!Array.isArray(raw)) return [];
  return raw.map(([id, n]) => { const r = c.resources.find((x) =>
    String(x.id) === String(id) ||
    String(x.id) === `${c.id}:${id}`
  ); return r && [r, n]; }).filter(Boolean);
}

function inventoryMeta(en) {
  const m = parseJson(en.meta_json, {}) || {};
  const out = [];
  if (m.qty !== undefined) out.push(`<span>Cantidad ${e(m.qty)}</span>`);
  if (m.equipped) out.push('<span class="badge">Equipado</span>');
  if (m.charges !== undefined) out.push(`<span>Cargas ${e(m.charges)}</span>`);
  if (m.weight !== undefined) out.push(`<span>Peso ${e(m.weight)}</span>`);
  return out.join('');
}

function cardHtml(en, section, ctx) {
  const c = ctx.state.character;
  const level = clampLevel(c.level);
  const t = TIMING[en.timing] || { label: s(en.timing) };
  const open = ctx.state.open.has(en.id);
  const spend = spendPairs(en, c, section);
  const use = spend.length
    ? `<button class="use" data-use="${e(en.id)}">Usar: ${spend.map(([r, n]) =>
        `\u2212${n} ${e(r.name.split(' (')[0])} (${resourceCurrent(r, level)}/${resourceMax(r, level)})`).join(', ')}</button>`
    : '';
  const prepared = section === 'spells' && en.tag !== 'Información';
  const selectedIds = prepared ? preparedIds(c) : [];
  const isSelected = prepared && selectedIds.includes(en.id);
  const limits = prepared ? spellPreparationLimits(c) : null;
  const counts = prepared ? preparedSpellCounts(c, selectedIds) : null;
  const atLimit = prepared && !isSelected && (
    isCantrip(en) ? counts.cantrips >= limits.maxCantrips : isMysticArcanum(en) ? counts.arcanum >= limits.maxArcanum : counts.spells >= limits.maxSpells
  );
  const prepareButton = prepared
    ? `<button class="prepare-spell ${isSelected ? 'selected' : ''}" data-prepare-spell="${e(en.id)}" ${atLimit ? 'disabled' : ''} aria-pressed="${isSelected}">${isSelected ? 'Quitar de la lista' : 'Añadir a la lista'}</button>`
    : '';
  return `<article class="card ${open ? 'open' : ''}" data-id="${e(en.id)}" data-timing="${e(en.timing)}">
    <button class="hd" aria-expanded="${open}"><span>${e(s(en.name)) || '(sin nombre)'}</span><span class="pill">${e(t.label)}</span></button>
    <div class="meta">${en.cost ? `<span>\u26a1 ${e(en.cost)}</span>` : ''}<span>${e(s(displayTag(en, c)))}</span>${section === 'inventory' ? inventoryMeta(en) : ''}${ctx.state.dm ? `<span>Desde nv. ${en.min_level}</span>` : ''}</div>
    <p>${e(s(en.summary))}</p>${prepareButton}${use}
    <div class="bd"><div><p class="full">${formatRichText(s(en.details))}</p>${ctx.state.dm ? renderEntryEditor(en, section, c) : ''}</div></div>
  </article>`;
}

function fillList(slot, ctx) {
  const section = slot.dataset.section;
  const { list } = entriesFor(ctx, section);
  slot.querySelector('.card-list').innerHTML =
    list.length ? list.map((en) => cardHtml(en, section, ctx)).join('') : '<p class="empty">No hay resultados.</p>';
}

export function renderCardSlot(slot, ctx) {
  const section = slot.dataset.section;
  if (section === 'inventory') return renderInventorySlot(slot, ctx);
  const { tags, f } = entriesFor(ctx, section);
  const timing = WITH_TIMING.has(section)
    ? `<div class="chips">${TIMING_CHIPS.map(([k, l]) => `<button class="chip ${f.timing === k ? 'on' : ''}" data-tchip="${e(k)}">${l}</button>`).join('')}</div>` : '';
  const tagChips = tags.length > 1
    ? `<div class="chips">${['all', ...tags].map((g) => `<button class="chip ${f.tag === g ? 'on' : ''}" data-gchip="${e(g)}">${g === 'all' ? 'Todos' : e(g)}</button>`).join('')}</div>` : '';
  slot.innerHTML = `${timing}${tagChips}
    <input class="search" type="search" placeholder="Buscar por nombre o texto\u2026" aria-label="Buscar" value="${e(f.q)}">
    ${ctx.state.dm ? renderAddButton(section, NAMES[section]) : ''}
    <div class="card-list"></div>`;
  fillList(slot, ctx);
}

export function mountCardSlots(ctx) {
  document.querySelectorAll('#sheet-content .card-slot').forEach((slot) => renderCardSlot(slot, ctx));
}

export function initCardList(ctx) {
  const root = $('#sheet-content');
  bindInventory(root, ctx);
  root.addEventListener('click', (ev) => {
    const slot = ev.target.closest('.card-slot');
    if (!slot) return;
    const section = slot.dataset.section;
    const t = ev.target.closest('[data-tchip]');
    if (t) { filters(ctx, section).timing = t.dataset.tchip; return renderCardSlot(slot, ctx); }
    const g = ev.target.closest('[data-gchip]');
    if (g) { filters(ctx, section).tag = g.dataset.gchip; return renderCardSlot(slot, ctx); }
    const prep = ev.target.closest('[data-prepare-spell]');
    if (prep) return ctx.actions.togglePreparedSpell(prep.dataset.prepareSpell);
    const u = ev.target.closest('[data-use]');
    if (u) return ctx.actions.useEntry(u.dataset.use, section);
    const hd = ev.target.closest('.hd');
    if (hd) {
      const card = hd.closest('.card');
      const id = card.dataset.id;
      ctx.state.open.has(id) ? ctx.state.open.delete(id) : ctx.state.open.add(id);
      card.classList.toggle('open');
      hd.setAttribute('aria-expanded', String(ctx.state.open.has(id)));
    }
  });
  root.addEventListener('input', (ev) => {
    if (!ev.target.matches('.card-slot .search')) return;
    const slot = ev.target.closest('.card-slot');
    filters(ctx, slot.dataset.section).q = ev.target.value;
    fillList(slot, ctx);
  });
}