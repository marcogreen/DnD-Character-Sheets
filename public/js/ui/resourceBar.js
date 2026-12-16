import { escapeHtml as e, clampLevel, resourceMax, resourceMinLevel, resourceCurrent, abilityResourcePairs } from '../rules.js';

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

// Los recursos gastados directamente desde una habilidad se muestran en esa tarjeta,
// no duplicados en el panel general. Se respeta el nivel de desbloqueo de la habilidad.
function abilityResourceIds(character) {
  const usageCounts = new Map();
  for (const entry of character.entries?.abilities || []) {
    const seenForEntry = new Set();
    for (const [resource] of abilityResourcePairs(entry, character)) {
      const id = String(resource.id);
      if (seenForEntry.has(id)) continue;
      seenForEntry.add(id);
      usageCounts.set(id, (usageCounts.get(id) || 0) + 1);
    }
  }

  // A resource shared by multiple abilities (e.g. Xi Han's Ki pool) is
  // a general pool. Hide only dedicated resources tied to one ability.
  return new Set([...usageCounts]
    .filter(([, count]) => count === 1)
    .map(([id]) => id));
}

export function renderResourcePanel(character, dmEdit = false) {
  const level = clampLevel(character.level);
  const abilityIds = abilityResourceIds(character);
  const list = (character.resources || []).filter((r) =>
    resourceMinLevel(r) <= level && (!abilityIds.has(String(r.id)) || (character.id === 'guerrero' && r.id === 'guerrero:oleada')) &&\n    !(character.id === 'guerrero' && r.id === 'guerrero:cargas')
  );
  return `<section class="res-panel">
    <div class="rh"><h2>Recursos generales</h2><small>Nivel ${level}</small></div>
    ${list.map((r) => row(r, level)).join('') || '<p class="muted">Sin recursos generales a este nivel.</p>'}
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
