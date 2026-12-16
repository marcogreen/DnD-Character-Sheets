import * as api from '../api.js';
import {
  escapeHtml as e, clampLevel, formatMod, ABILITIES, SKILLS,
  proficiencyBonus, saveBonus, skillBonus, abilityCheckBonus, initiativeBonus, abilityModifier,
} from '../rules.js';
import { roll, describeRoll } from '../dice.js';

const $ = (s) => document.querySelector(s);
const COLOR = /^#[0-9a-fA-F]{6}$/;
const DICE = [2, 4, 6, 8, 10, 12, 20, 100];
const ROLLS = [
  ['initiative', 'Iniciativa'], ['attack', 'Ataque'], ['save', 'Salvación'],
  ['check', 'Prueba de característica'], ['death', 'Salvación de muerte'],
];
const MODES = [['normal', 'Normal'], ['adv', 'Ventaja'], ['dis', 'Desventaja']];

// Estado local del menú de tiradas (no se persiste).
const rs = {
  open: false, stage: null, die: 20, qty: 1, mode: 'normal',
  kind: null, ability: 'str', prof: false, bonus: 0, check: 'str',
};

const sign = (n) => (n >= 0 ? `+${n}` : `${n}`);
const withMod = (mod) => `1d20${mod ? sign(mod) : ''}`;

/* ---------- Estado + feed ---------- */
export function renderSharedPane(ctx) {
  const { state } = ctx;
  const c = state.character;
  if (!c) return;

  $('#shared-status').innerHTML = `<div class="stats">
    <div class="stat"><small>Personaje</small><b>${e(c.character_name)}</b></div>
    <div class="stat"><small>Nivel</small><b>${clampLevel(c.level)}</b></div>
    <div class="stat"><small>PG</small><b>${c.hp_current}/${c.hp_max}</b></div>
  </div>`;

  renderRoller(ctx);
  const clearButton = $('#btn-clear-feed');
  if (clearButton) clearButton.hidden = !state.dm;

  $('#feed').innerHTML = state.feed.length
    ? state.feed.map((r) => {
        const color = COLOR.test(r.theme_color) ? r.theme_color : '#8b5cf6';
        const time = new Date(r.created_at).toLocaleTimeString('es', { hour: '2-digit', minute: '2-digit' });
        return `<li style="--c:${color}"><b>${e(r.character_name)}</b> \u00b7 ${e(r.title)}
          <div class="feed-main">${e(r.result_main)}${r.result_sub ? ` <small>${e(r.result_sub)}</small>` : ''}</div>
          <small>${time}</small></li>`;
      }).join('')
    : '<li class="muted">A\u00fan no hay eventos en la sesi\u00f3n.</li>';
}

/* ---------- Menú de tiradas ---------- */
const chip = (on, attrs, label) => `<button type="button" class="chip ${on ? 'on' : ''}" ${attrs}>${label}</button>`;

const modeChips = () => `<div class="chips">${MODES.map(([k, l]) => chip(rs.mode === k, `data-mode="${k}"`, l)).join('')}</div>`;

function diceStage() {
  const d20 = rs.die === 20 && rs.qty === 1;
  return `<div class="chips">${DICE.map((d) => chip(rs.die === d, `data-die="${d}"`, `d${d}`)).join('')}</div>
    <div class="qty"><span>Cantidad</span>
      <button type="button" data-qty="-1" aria-label="Menos">\u2212</button><b>${rs.qty}</b>
      <button type="button" data-qty="1" aria-label="M\u00e1s">+</button></div>
    ${d20 ? modeChips() : ''}
    <button type="button" class="btn-roll" data-go="dice">Tirar ${rs.qty}d${rs.die}</button>`;
}

function attackStage(c) {
  const pb = proficiencyBonus(c.level);
  const total = abilityCheckBonus(c, rs.ability) + (rs.prof ? pb : 0) + (Number(rs.bonus) || 0);
  return `<div class="chips">${ABILITIES.map(([k, l]) => chip(rs.ability === k, `data-ability="${k}"`, l)).join('')}</div>
    <div class="chips">${chip(rs.prof, 'data-toggle="prof"', `Competente ${sign(pb)}`)}</div>
    <label class="qty"><span>Bonificador extra</span><input type="number" inputmode="numeric" data-bonus value="${Number(rs.bonus) || 0}"></label>
    ${modeChips()}
    <button type="button" class="btn-roll" data-go="attack">Tirar ataque ${sign(total)}</button>`;
}

function saveStage(c) {
  return `<div class="chips">${ABILITIES.map(([k, l]) =>
    chip(rs.ability === k, `data-ability="${k}"`, `${l} ${formatMod(saveBonus(c, k))}`)).join('')}</div>
    ${modeChips()}
    <button type="button" class="btn-roll" data-go="save">Tirar salvaci\u00f3n</button>`;
}

function checkStage(c) {
  const opt = (v, label, b) => `<option value="${v}" ${rs.check === v ? 'selected' : ''}>${label} ${formatMod(b)}</option>`;
  return `<label class="qty"><span>Prueba</span><select data-check>
      <optgroup label="Caracter\u00edsticas">${ABILITIES.map(([k, , name]) => opt(k, name, abilityCheckBonus(c, k))).join('')}</optgroup>
      <optgroup label="Habilidades">${SKILLS.map(([k, name]) => opt(k, name, skillBonus(c, k))).join('')}</optgroup>
    </select></label>
    ${modeChips()}
    <button type="button" class="btn-roll" data-go="check">Tirar prueba</button>`;
}

function rollsStage(c) {
  if (!rs.kind) {
    return `<div class="chips wrap">${ROLLS.map(([k, l]) => chip(false, `data-kind="${k}"`, l)).join('')}</div>`;
  }
  const back = `<button type="button" class="btn-ghost" data-kind="">\u2190 Tiradas</button>`;
  const title = ROLLS.find(([k]) => k === rs.kind)[1];
  let body = '';
  if (rs.kind === 'attack') body = attackStage(c);
  else if (rs.kind === 'save') body = saveStage(c);
  else if (rs.kind === 'check') body = checkStage(c);
  else if (rs.kind === 'initiative') {
    body = `${modeChips()}<button type="button" class="btn-roll" data-go="initiative">Tirar iniciativa ${formatMod(initiativeBonus(c))}</button>`;
  } else {
    const successes = Number(c.death_successes) || 0;
    const failures = Number(c.death_failures) || 0;
    const eligible = Number(c.hp_current) === 0 && successes < 3 && failures < 3;
    const reason = Number(c.hp_current) !== 0
      ? 'Las salvaciones de muerte solo se realizan con 0 PG.'
      : successes >= 3
        ? 'El personaje ya está estable: no puede hacer más salvaciones de muerte.'
        : failures >= 3
          ? 'El personaje ya alcanzó tres fallos: no puede hacer más salvaciones de muerte.'
          : '';
    body = `<p class="muted">d20 sin modificadores: 10 o más es éxito; un 1 cuenta como dos fallos y un 20 devuelve 1 PG.</p>
      ${reason ? `<p class="muted">${reason}</p>` : ''}
      <button type="button" class="btn-roll" data-go="death" ${eligible ? '' : 'disabled'}>Tirar salvación de muerte</button>`;
  }
  return `${back}<h4>${title}</h4>${body}`;
}

function renderRoller(ctx) {
  const root = $('#roller');
  if (!root) return;
  const c = ctx.state.character;
  // No interrumpir al jugador mientras escribe o elige.
  if (root.contains(document.activeElement) && /^(INPUT|SELECT)$/.test(document.activeElement.tagName)) return;

  let body = '';
  if (rs.open) {
    body = `<div class="chips">${chip(rs.stage === 'dice', 'data-stage="dice"', 'Dados')}${chip(rs.stage === 'rolls', 'data-stage="rolls"', 'Tiradas')}</div>`;
    if (rs.stage === 'dice') body += diceStage();
    else if (rs.stage === 'rolls') body += rollsStage(c);
  }
  root.innerHTML = `<button type="button" class="btn-roll-open" data-roll-toggle aria-expanded="${rs.open}">\ud83c\udfb2 Tirar</button>
    ${body}`;
}

/* ---------- Ejecutar tiradas ---------- */
async function publish(ctx, title, res, extra = '') {
  const c = ctx.state.character;
  const sub = `${describeRoll(res)}${res.crit ? ' \u00b7 \u00a1Cr\u00edtico!' : res.fumble ? ' \u00b7 \u00a1Pifia!' : ''}${extra}`;
  const row = {
    id: -Date.now(), character_id: c.id, character_name: c.character_name,
    theme_color: c.theme_color, event_type: 'roll', title,
    result_main: String(res.total), result_sub: sub, created_at: Date.now(),
  };
  renderSharedPane(ctx);
  try {
    const saved = await api.postFeed({ characterId: c.id, title, resultMain: String(res.total), resultSub: sub });
    row.id = saved?.id ?? row.id;
  } catch { /* el error ya se mostr\u00f3 */ }
  // La fila real llegará por sincronización; la local se descarta al llegar (mismo id).
  if (row.id > 0 && !ctx.state.feed.some((r) => r.id === row.id)) {
    ctx.state.feed = [row, ...ctx.state.feed].sort((a, b) => b.id - a.id).slice(0, 50);
  }
  renderSharedPane(ctx);
}

async function deathSave(ctx) {
  const c = ctx.state.character;
  if (
    Number(c.hp_current) !== 0 ||
    (Number(c.death_successes) || 0) >= 3 ||
    (Number(c.death_failures) || 0) >= 3
  ) {
    ctx.toast('Este personaje no puede realizar más salvaciones de muerte.', 'err');
    renderRoller(ctx);
    return;
  }
  const res = roll('1d20');
  let ok = Number(c.death_successes) || 0;
  let bad = Number(c.death_failures) || 0;
  const patch = {};
  let note;

  if (res.natural === 20) {
    ok = 0; bad = 0; patch.hp_current = 1;
    note = ' \u00b7 \u00a1Recupera 1 PG!';
  } else if (res.natural === 1) { bad = Math.min(3, bad + 2); note = ' \u00b7 Dos fallos'; }
  else if (res.natural >= 10) { ok = Math.min(3, ok + 1); note = ' \u00b7 \u00c9xito'; }
  else { bad = Math.min(3, bad + 1); note = ' \u00b7 Fallo'; }

  if (res.natural !== 20) {
    if (ok >= 3) note += ' \u00b7 Estable';
    if (bad >= 3) note += ' \u00b7 Muerto';
  }
  patch.death_successes = ok;
  patch.death_failures = bad;
  Object.assign(c, patch);
  ctx.render();
  ctx.write(() => api.updateCharacter(c.id, patch));
  await publish(ctx, 'Salvaci\u00f3n de muerte', res, `${note} (${ok}\u2713 / ${bad}\u2717)`);
}

async function execute(ctx, go) {
  const c = ctx.state.character;
  if (!c) return;
  const mode = rs.mode;
  try {
    if (go === 'dice') {
      const res = roll(`${rs.qty}d${rs.die}`, { mode: rs.die === 20 && rs.qty === 1 ? mode : 'normal' });
      return publish(ctx, `${rs.qty}d${rs.die}${modeTag(res)}`, res);
    }
    if (go === 'initiative') {
      const res = roll(withMod(initiativeBonus(c)), { mode });
      return publish(ctx, `Iniciativa${modeTag(res)}`, res);
    }
    if (go === 'attack') {
      const mod = abilityCheckBonus(c, rs.ability) + (rs.prof ? proficiencyBonus(c.level) : 0) + (Math.trunc(Number(rs.bonus)) || 0);
      const res = roll(withMod(mod), { mode });
      const name = ABILITIES.find(([k]) => k === rs.ability)[1];
      return publish(ctx, `Ataque (${name})${modeTag(res)}`, res);
    }
    if (go === 'save') {
      const res = roll(withMod(saveBonus(c, rs.ability)), { mode });
      const name = ABILITIES.find(([k]) => k === rs.ability)[1];
      return publish(ctx, `Salvaci\u00f3n de ${name}${modeTag(res)}`, res);
    }
    if (go === 'check') {
      const skill = SKILLS.find(([k]) => k === rs.check);
      const mod = skill ? skillBonus(c, skill[0]) : abilityCheckBonus(c, rs.check);
      const label = skill ? skill[1] : ABILITIES.find(([k]) => k === rs.check)[1];
      const res = roll(withMod(mod), { mode });
      return publish(ctx, `Prueba de ${label}${modeTag(res)}`, res);
    }
    if (go === 'death') return deathSave(ctx);
  } catch (err) { ctx.toast(err.message || 'No se pudo tirar.', 'err'); }
}

const modeTag = (res) => (res.mode === 'adv' ? ' (ventaja)' : res.mode === 'dis' ? ' (desventaja)' : '');

/* ---------- Eventos ---------- */
export function initSharedPane(ctx) {
  const root = $('#roller');
  const redraw = () => renderRoller(ctx);

  root.addEventListener('click', (ev) => {
    const t = ev.target.closest('button');
    if (!t || !ctx.state.character) return;
    const d = t.dataset;
    if ('rollToggle' in d) { rs.open = !rs.open; if (!rs.stage) rs.stage = null; }
    else if (d.stage) { rs.stage = d.stage; rs.kind = null; }
    else if (d.die) rs.die = Number(d.die);
    else if (d.qty) rs.qty = Math.max(1, Math.min(20, rs.qty + Number(d.qty)));
    else if (d.mode) rs.mode = d.mode;
    else if ('kind' in d) { rs.kind = d.kind || null; rs.mode = 'normal'; }
    else if (d.ability) rs.ability = d.ability;
    else if (d.toggle === 'prof') rs.prof = !rs.prof;
    else if (d.go) { execute(ctx, d.go); return; }
    else return;
    redraw();
  });

  root.addEventListener('change', (ev) => {
    const t = ev.target;
    if ('bonus' in t.dataset) rs.bonus = t.value;
    else if ('check' in t.dataset) rs.check = t.value;
    else return;
    redraw();
  });
}
