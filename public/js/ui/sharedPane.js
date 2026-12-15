import { escapeHtml as e, clampLevel } from '../rules.js';

const $ = (s) => document.querySelector(s);
const COLOR = /^#[0-9a-fA-F]{6}$/;

// Panel de sesión: estado del personaje activo y eventos compartidos (sin tiradas en esta fase).
export function renderSharedPane(ctx) {
  const { state } = ctx;
  const c = state.character;
  if (!c) return;

  $('#shared-status').innerHTML = `<div class="stats">
    <div class="stat"><small>Personaje</small><b>${e(c.character_name)}</b></div>
    <div class="stat"><small>Nivel</small><b>${clampLevel(c.level)}</b></div>
    <div class="stat"><small>PG</small><b>${c.hp_current}/${c.hp_max}</b></div>
  </div>`;

  $('#feed').innerHTML = state.feed.length
    ? state.feed.map((r) => {
        const color = COLOR.test(r.theme_color) ? r.theme_color : '#8b5cf6';
        const time = new Date(r.created_at).toLocaleTimeString('es', { hour: '2-digit', minute: '2-digit' });
        return `<li style="--c:${color}"><b>${e(r.character_name)}</b> \u00b7 ${e(r.title)}
          <div>${e(r.result_main)}${r.result_sub ? ` <small>${e(r.result_sub)}</small>` : ''}</div>
          <small>${time}</small></li>`;
      }).join('')
    : '<li class="muted">A\u00fan no hay eventos en la sesi\u00f3n.</li>';
}