
import {
  escapeHtml as e, clampLevel, spellLevels, abilityModifier, formatMod
} from '../rules.js';
import { renderResourcePanel, bindResourceBar } from './resourceBar.js';
import { mountCardSlots } from './cardList.js';
import { renderDmPanel } from './dmEditor.js';

const $ = (s) => document.querySelector(s);
const ABILITIES = [['str', 'FUE'], ['dex', 'DES'], ['con', 'CON'], ['int', 'INT'], ['wis', 'SAB'], ['cha', 'CAR']];
const LABELS = { abilities: 'habilidades', spells: 'conjuros', animals: 'animales', inventory: 'objetos' };
const COMPENDIO = [['spells', 'Conjuros'], ['animals', 'Animales']];

function slot(c, section, level) {
  const list = (c.entries && c.entries[section]) || [];
  return `<section class="card-slot" data-section="${section}">
    <p class="muted">${list.length} ${LABELS[section]}.</p>
  </section>`;
}

function vitals(c) {
  const stats = c.stats || {};
  const init = Number(c.initiative_bonus) || 0;
  return `<div class="stats">
    <label class="stat"><small>PG</small>
      <span class="hp"><input type="number" inputmode="numeric" min="0" max="${c.hp_max}" value="${c.hp_current}" data-vital="hp_current" aria-label="PG actuales"> / <b>${c.hp_max}</b></span>
    </label>
    <label class="stat"><small>PG temp.</small>
      <input type="number" inputmode="numeric" min="0" value="${c.hp_temp}" data-vital="hp_temp" aria-label="PG temporales">
    </label>
    <div class="stat"><small>CA</small><b>${c.ac}</b></div>
    <div class="stat"><small>Iniciativa</small><b>${formatMod(init)}</b></div>
    <div class="stat"><small>Velocidad</small><b>${e(c.speed)}</b></div>
  </div>
  <div class="stats">${ABILITIES.map(([k, label]) => {
    const score = Number(stats[k]) || 10;
    return `<div class="stat"><small>${label}</small><b>${score}</b><small>${formatMod(abilityModifier(score))}</small></div>`;
  }).join('')}</div>`;
}

function compendio(c, ctx) {
  const available = COMPENDIO.filter(([k]) => c.entries && c.entries[k] && c.entries[k].length);
  if (!available.length) return '<p class="empty">Este personaje no tiene conjuros ni animales.</p>';
  if (!available.some(([k]) => k === ctx.state.compendio)) ctx.state.compendio = available[0][0];
  const chips = available.map(([k, label]) =>
    `<button class="chip ${ctx.state.compendio === k ? 'on' : ''}" data-compendio="${k}">${label}</button>`).join('');
  return `<div class="chips">${chips}</div>${slot(c, ctx.state.compendio, clampLevel(c.level))}`;
}

export function renderSheetPane(ctx) {
  const { state } = ctx;
  const c = state.character;
  if (!c) return;

  const level = clampLevel(c.level);
  $('#char-title').innerHTML = `<b>${e(c.character_name)}</b><small>${e(c.short_class)}${c.player_name ? ' · ' + e(c.player_name) : ''}</small>`;
  $('#level-select').value = String(level);
  document.querySelectorAll('.tabs [data-tab]').forEach((b) =>
    b.classList.toggle('active', b.dataset.tab === state.tab)
  );

  let html;
  if (state.tab === 'inventario') html = slot(c, 'inventory', level);
  else if (state.tab === 'compendio') html = compendio(c, ctx);
  else html = vitals(c) + renderResourcePanel(c) + slot(c, 'abilities', level);

  $('#sheet-content').innerHTML = html;

  // Montar las tarjetas reales en los espacios de cada sección.
  mountCardSlots(ctx);

  // El panel de administración solo aparece en modo DM.
  if (state.dm) {
    $('#sheet-content').insertAdjacentHTML('beforeend', renderDmPanel(c, ctx));
  }
}

export function initSheetPane(ctx) {
  const levelSel = $('#level-select');
  levelSel.innerHTML = Array.from({ length: 20 }, (_, i) =>
    `<option value="${i + 1}">Nivel ${i + 1}</option>`
  ).join('');

  levelSel.addEventListener('change', () => ctx.actions.setLevel(levelSel.value));

  document.querySelector('.tabs').addEventListener('click', (ev) => {
    const b = ev.target.closest('[data-tab]');
    if (!b) return;
    ctx.state.tab = b.dataset.tab;
    ctx.render();
  });

  $('#btn-rest').addEventListener('click', () => ctx.actions.promptRest());

  const content = $('#sheet-content');
  content.addEventListener('change', (ev) => {
    const el = ev.target.closest('[data-vital]');
    if (el) ctx.actions.setVital(el.dataset.vital, el.value);
  });

  content.addEventListener('click', (ev) => {
    const b = ev.target.closest('[data-compendio]');
    if (!b) return;
    ctx.state.compendio = b.dataset.compendio;
    ctx.render();
  });

  bindResourceBar(content, ctx);
}
