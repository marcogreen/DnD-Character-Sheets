
import {
  escapeHtml as e, clampLevel, spellLevels, isEntryVisible, abilityModifier, formatMod,
  resourceMax, resourceCurrent,
  ABILITIES, SKILLS, proficiencyBonus, savesProf, saveBonus, skillRank,
  skillBonus, initiativeBonus, passivePerception,
  spellPreparationLimits, preparedSpellCounts, isCantrip, isMysticArcanum, parseJson, TIMING, formatRichText
} from '../rules.js';
import { renderResourcePanel, bindResourceBar } from './resourceBar.js';
import { renderGenXPanel, bindGenXPanel } from './genx.js';
import { renderInhumanoPanel, bindInhumanoPanel } from './inhumano.js';
import { mountCardSlots } from './cardList.js';
import { renderDmPanel } from './dmEditor.js';

const $ = (s) => document.querySelector(s);
const LABELS = { abilities: 'habilidades', spells: 'conjuros', animals: 'animales', inventory: 'objetos' };
const COMPENDIO = [['spells', 'Conjuros'], ['animals', 'Animales']];

function slot(c, section, level) {
  const list = (c.entries && c.entries[section]) || [];
  return `<section class="card-slot" data-section="${section}">
    <p class="muted">${list.length} ${LABELS[section]}.</p>
  </section>`;
}

const RANK_MARK = ['\u25cb', '\u25cf', '\u25c6']; // ○ ● ◆ (pericia)
const RANK_LABEL = ['sin competencia', 'competente', 'pericia'];

const deathPips = (kind, n) => Array.from({ length: 3 }, (_, i) =>
  `<button type="button" class="pip-btn ${kind} ${i < n ? 'on' : ''}" data-death="${kind}" data-i="${i}"
    aria-pressed="${i < n}" aria-label="${kind === 'ok' ? '\u00c9xito' : 'Fallo'} ${i + 1}"></button>`).join('');

function vitals(c) {
  const stats = c.stats || {};
  const saves = savesProf(c);
  return `<div class="stats">
    <label class="stat"><small>PG</small>
      <span class="hp"><input type="number" inputmode="numeric" min="0" max="${c.hp_max}" value="${c.hp_current}" data-vital="hp_current" aria-label="PG actuales"> / <b>${c.hp_max}</b></span>
    </label>
    <label class="stat"><small>PG temp.</small>
      <input type="number" inputmode="numeric" min="0" value="${c.hp_temp}" data-vital="hp_temp" aria-label="PG temporales">
    </label>
    <div class="stat"><small>CA</small><b>${c.ac}</b></div>
    <div class="stat"><small>Iniciativa</small><b>${formatMod(initiativeBonus(c))}</b></div>
    <div class="stat"><small>Velocidad</small><b>${e(c.speed)}</b></div>
    <div class="stat"><small>Competencia</small><b>${formatMod(proficiencyBonus(c.level))}</b></div>
    <div class="stat"><small>Percepci\u00f3n pasiva</small><b>${passivePerception(c)}</b></div>
  </div>
  <div class="death-saves" role="group" aria-label="Salvaciones de muerte">
    <b>Salvaciones de muerte</b>
    <span class="ds-row"><small>\u00c9xitos</small>${deathPips('ok', Number(c.death_successes) || 0)}</span>
    <span class="ds-row"><small>Fallos</small>${deathPips('bad', Number(c.death_failures) || 0)}</span>
  </div>
  <div class="stats abilities">${ABILITIES.map(([k, label]) => {
    const score = Number(stats[k]) || 10;
    const prof = saves.includes(k);
    return `<div class="stat ability">
      <small>${label}</small><b>${score}</b><small>${formatMod(abilityModifier(score))}</small>
      <small class="save ${prof ? 'prof' : ''}" title="Salvaci\u00f3n ${prof ? 'competente' : 'sin competencia'}">${prof ? '\u25cf' : '\u25cb'} Salv. ${formatMod(saveBonus(c, k))}</small>
    </div>`;
  }).join('')}</div>
  <div class="skills">${SKILLS.map(([k, label, ab]) => {
    const r = skillRank(c, k);
    const abLabel = ABILITIES.find(([a]) => a === ab)[1];
    return `<div class="skill r${r}" title="${RANK_LABEL[r]}"><span class="mk">${RANK_MARK[r]}</span><span>${label} <small>(${abLabel})</small></span><b>${formatMod(skillBonus(c, k))}</b></div>`;
  }).join('')}</div>`;
}


function selectedSpellIds(c) {
  return Array.isArray(c.prepared_spells)
    ? c.prepared_spells
    : parseJson(c.prepared_spells_json, []) || [];
}

function preparedSpellCard(c, ctx) {
  const ids = selectedSpellIds(c);
  if (!(c.entries?.spells || []).length) return '';
  const selected = new Set(ids);
  const spells = (c.entries.spells || []).filter(entry => selected.has(entry.id));
  const limits = spellPreparationLimits(c);
  const counts = preparedSpellCounts(c, ids);
  const castSlotsId = c.id === 'brujo' ? 'brujo:espacios' : c.id === 'paladin' ? 'paladin:espacios' : null;
  const castSlots = castSlotsId ? c.resources?.find(resource => resource.id === castSlotsId) : null;
  const castSlotsCurrent = castSlots ? resourceCurrent(castSlots, clampLevel(c.level)) : 0;
  const castSlotsMax = castSlots ? resourceMax(castSlots, clampLevel(c.level)) : 0;
  const open = ctx.state.open.has('prepared-spells');
  const countLabel = limits.rule === 'Sin progresión automática configurada' && !limits.maxSpells && !limits.maxCantrips && !limits.maxArcanum
    ? 'Sin límite automático configurado'
    : `${counts.spells}/${limits.maxSpells} conjuros · ${counts.cantrips}/${limits.maxCantrips} trucos · ${counts.arcanum}/${limits.maxArcanum} arcanos`;
  return `<section class="card prepared-spells-card ${open ? 'open' : ''}" data-timing="Action">
    <button class="hd" type="button" data-prepared-toggle aria-expanded="${open}">
      <span>Conjuros</span><span class="pill">${e(countLabel)}</span>
    </button>
    <div class="bd"><div>
      <p class="muted">${e(limits.rule)}</p>
      ${castSlots ? `<p class="prepared-slots">${c.id === 'brujo' ? 'Espacios de conjuro de pacto' : 'Espacios de conjuro'}: <b>${castSlotsCurrent}/${castSlotsMax}</b></p>` : ''}
      ${spells.length ? `<div class="prepared-spell-list">${spells.map(entry => {
        const timing = TIMING[entry.timing]?.label || entry.timing || 'Acción';
        return `<article class="prepared-spell">
          <div class="prepared-spell-heading"><b>${e(entry.name)}</b><span class="pill">${e(timing)}</span></div>
          ${entry.cost ? `<small>${e(entry.cost)}</small>` : ''}
          ${!isEntryVisible(entry, 'spells', clampLevel(c.level), spellLevels(c), ctx.state.dm) ? '<small class="spell-unavailable">No disponible a este nivel; puedes quitarlo desde Compendio.</small>' : ''}
          <p>${formatRichText(entry.summary || '')}</p>
          ${castSlots && !isCantrip(entry) && !isMysticArcanum(entry) && isEntryVisible(entry, 'spells', clampLevel(c.level), spellLevels(c), ctx.state.dm)
            ? `<button class="prepared-spell-cast" type="button" data-cast-prepared="${e(entry.id)}" ${castSlotsCurrent < 1 ? 'disabled' : ''}>Gastar 1 espacio de conjuro</button>`
            : ''}
        </article>`;
      }).join('')}</div>` : '<p class="empty">No hay conjuros seleccionados. Puedes prepararlos desde el Compendio.</p>'}
    </div></div>
  </section>`;
}

function compendio(c, ctx) {
  const available = COMPENDIO.filter(([k]) => c.entries && c.entries[k] && c.entries[k].length);
  if (!available.length) return '<p class="empty">Este personaje no tiene conjuros ni animales.</p>';
  if (!available.some(([k]) => k === ctx.state.compendio)) ctx.state.compendio = available[0][0];
  const chips = available.map(([k, label]) =>
    `<button class="chip ${ctx.state.compendio === k ? 'on' : ''}" data-compendio="${k}">${label}</button>`).join('');
  const spellStatus = ctx.state.compendio === 'spells' ? (() => {
    const limits = spellPreparationLimits(c), counts = preparedSpellCounts(c);
    return `<p class="spell-capacity">Seleccionados: ${counts.spells}/${limits.maxSpells} conjuros · ${counts.cantrips}/${limits.maxCantrips} trucos · ${counts.arcanum}/${limits.maxArcanum} arcanos</p>`;
  })() : '';
  return `<div class="chips">${chips}</div>${spellStatus}${slot(c, ctx.state.compendio, clampLevel(c.level))}`;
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
  else if (c.id === 'guerrero') html = vitals(c) + renderGenXPanel(c, ctx) + renderResourcePanel(c, state.dm) + slot(c, 'abilities', level);
  else if (c.id === 'inhumano') html = vitals(c) + renderInhumanoPanel(c, ctx) + renderResourcePanel({ ...c, resources: c.resources.filter(r => r.id !== 'inhumano:fs') }, state.dm) + slot(c, 'abilities', level);
  else html = vitals(c) + renderResourcePanel(c, state.dm) + slot(c, 'abilities', level) + preparedSpellCard(c, ctx);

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
    const castPrepared = ev.target.closest('[data-cast-prepared]');
    if (castPrepared) return ctx.actions.castPreparedSpell(castPrepared.dataset.castPrepared);
    const d = ev.target.closest('[data-death]');
    if (d) return ctx.actions.toggleDeath(d.dataset.death, Number(d.dataset.i));
    const preparedToggle = ev.target.closest('[data-prepared-toggle]');
    if (preparedToggle) {
      ctx.state.open.has('prepared-spells') ? ctx.state.open.delete('prepared-spells') : ctx.state.open.add('prepared-spells');
      ctx.render();
      return;
    }
    const b = ev.target.closest('[data-compendio]');
    if (!b) return;
    ctx.state.compendio = b.dataset.compendio;
    ctx.render();
  });

  bindResourceBar(content, ctx);
  bindGenXPanel(content, ctx);
  bindInhumanoPanel(content, ctx);
}
