import { escapeHtml as e, clampLevel, resourceMax, resourceMinLevel, resourceCurrent } from '../rules.js';

function row(r, level) {
  const max = resourceMax(r, level);
  const cur = resourceCurrent(r, level);
  const id = e(r.id);
  const pips = max <= 12
    ? Array.from({ length: max }, (_, i) =>
        `<i role="button" tabindex="0" class="${i < cur ? 'full' : ''}" data-r="${id}" data-n="${i + 1}" aria-label="Fijar en ${i + 1}"></i>`
      ).join('')
    : '';
  const big = max > 12;
  return `<div class="rs">
    <span>${e(r.name)}<small>${e(r.reset_on)}</small></span>
    <div class="pts">${pips}</div>
    ${big ? `<button data-d="-5" data-r="${id}">\u22125</button>` : ''}
    <button data-d="-1" data-r="${id}" aria-label="Reducir">\u2212</button>
    <b>${cur}/${max}</b>
    <button data-d="1" data-r="${id}" aria-label="Aumentar">+</button>
    ${big ? `<button data-d="5" data-r="${id}">+5</button>` : ''}
  </div>`;
}

export function renderResourcePanel(character) {
  const level = clampLevel(character.level);
  const list = (character.resources || []).filter((r) => resourceMinLevel(r) <= level);
  return `<section class="res-panel">
    <div class="rh"><h2>${e(character.class_name)} \u00b7 Nivel ${level}</h2></div>
    ${list.map((r) => row(r, level)).join('') || '<p class="muted">Sin recursos a este nivel.</p>'}
  </section>`;
}

export function bindResourceBar(root, ctx) {
  const setPip = (el) => ctx.actions.setResource(el.dataset.r, { pip: Number(el.dataset.n) });

  root.addEventListener('click', (ev) => {
    const pip = ev.target.closest('i[data-n]');
    if (pip) return setPip(pip);
    const btn = ev.target.closest('button[data-d]');
    if (btn) ctx.actions.setResource(btn.dataset.r, { delta: Number(btn.dataset.d) });
  });

  root.addEventListener('keydown', (ev) => {
    if (ev.key !== 'Enter' && ev.key !== ' ') return;
    const pip = ev.target.closest('i[data-n]');
    if (pip) { ev.preventDefault(); setPip(pip); }
  });
}