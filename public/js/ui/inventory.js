import * as api from '../api.js';
import { escapeHtml as e, parseJson } from '../rules.js';

const metaOf = (item) => parseJson(item.meta_json, {}) || {};
const qtyOf = (item) => Math.max(0, Math.trunc(Number(metaOf(item).qty ?? 1)) || 0);
const spacesOf = (item) => Math.max(0, Math.trunc(Number(metaOf(item).spaces ?? 1)) || 0);
const categories = [
  ['weapon', 'Arma'], ['armor', 'Armadura'], ['consumable', 'Consumible'],
  ['tool', 'Herramienta'], ['clothing', 'Vestimenta'], ['other', 'Otro']
];
const categoryName = (key) => categories.find(([id]) => id === key)?.[1] || 'Otro';

function itemCard(item, ctx) {
  const m = metaOf(item), category = m.category || 'other';
  const qty = qtyOf(item), spaces = spacesOf(item);
  const properties = [
    `Cantidad: ${qty}`,
    `Espacios: ${spaces * qty}`,
    m.equipped ? 'Equipado' : '',
    category === 'weapon' ? (m.handMode === 'two' ? 'Dos manos' : 'Una mano') : '',
    m.charges !== undefined && m.maxCharges !== undefined ? `Cargas: ${m.charges}/${m.maxCharges}` : '',
    m.needsRecharge ? 'Necesita recarga' : ''
  ].filter(Boolean);
  let action = '';
  if (category === 'weapon') action = `<button data-inv-action="hands" data-id="${e(item.id)}">${m.handMode === 'two' ? 'Cambiar a una mano' : 'Usar a dos manos'}</button>`;
  if (category === 'armor' || category === 'clothing') action = `<button data-inv-action="equip" data-id="${e(item.id)}">${m.equipped ? 'Desequipar' : 'Equipar'}</button>`;
  if (category === 'consumable') action = `<button data-inv-action="use" data-id="${e(item.id)}" ${m.charges !== undefined && Number(m.charges) <= 0 ? 'disabled' : ''}>Usar</button>`;
  if (category === 'tool') action = m.needsRecharge
    ? `<button data-inv-action="recharge" data-id="${e(item.id)}">Recargar</button>`
    : `<button data-inv-action="tool-use" data-id="${e(item.id)}">Usar herramienta</button>`;
  return `<article class="card inventory-card" data-id="${e(item.id)}">
    <div class="inventory-heading"><b>${e(item.name)}</b><span class="pill">${e(categoryName(category))}</span></div>
    <div class="meta">${properties.map(x => `<span>${e(x)}</span>`).join('')}</div>
    ${item.summary ? `<p>${e(item.summary)}</p>` : ''}
    ${item.details ? `<p class="inventory-details">${e(item.details)}</p>` : ''}
    <div class="tools inventory-actions">
      ${action}
      <button data-inv-action="transfer" data-id="${e(item.id)}">Entregar</button>
      <button data-inv-action="edit" data-id="${e(item.id)}">Editar</button>
      <button class="danger" data-inv-action="delete" data-id="${e(item.id)}">Eliminar</button>
    </div>
  </article>`;
}

export function renderInventorySlot(slot, ctx) {
  const c = ctx.state.character;
  const capacity = Math.max(0, Number(c.inventory_capacity ?? 20) || 0);
  const items = (c.entries?.inventory || []).filter(item => qtyOf(item) > 0);
  const used = items.reduce((sum, item) => sum + qtyOf(item) * spacesOf(item), 0);
  const percent = capacity > 0 ? Math.min(100, used / capacity * 100) : (used ? 100 : 0);
  slot.innerHTML = `
    <section class="inventory-capacity">
      <div><b>Inventario</b><strong>${used} / ${capacity} espacios</strong></div>
      <div class="inventory-track"><i style="width:${percent}%"></i></div>
      ${used > capacity ? '<p class="inventory-warning">Has superado la capacidad establecida.</p>' : ''}
      <small>El coste en espacios se multiplica por la cantidad de cada objeto.</small>
    </section>
    <div class="tools"><button class="inventory-add" data-inv-action="add">＋ Añadir objeto</button></div>
    <div class="card-list">${items.length ? items.map(item => itemCard(item, ctx)).join('') : '<p class="empty">El inventario está vacío.</p>'}</div>`;
}

function itemFormHtml(item) {
  const m = item ? metaOf(item) : {};
  const val = (v) => e(v ?? '');
  const category = m.category || 'other';
  return `
    <div class="inventory-form">
      <label class="inventory-field inventory-field-wide">Nombre
        <input value="${val(item?.name || '')}" placeholder="Ej. Poción de curación" required>
      </label>
      <div class="inventory-form-row">
        <label class="inventory-field">Tipo
          <select data-inv-category>
            ${categories.map(([id, label]) => `<option value="${id}" ${category === id ? 'selected' : ''}>${label}</option>`).join('')}
          </select>
        </label>
        <label class="inventory-field">Cantidad
          <input type="number" min="1" max="9999" value="${val(m.qty ?? 1)}">
        </label>
        <label class="inventory-field">Espacios
          <input type="number" min="0" max="9999" value="${val(m.spaces ?? 1)}">
        </label>
      </div>
      <label class="inventory-field inventory-field-wide">Descripción
        <input value="${val(item?.summary || '')}" placeholder="Una breve descripción (opcional)">
      </label>
      <section class="inventory-options" data-inv-group="weapon" ${category === 'weapon' ? '' : 'hidden'}>
        <b>Arma</b>
        <label class="inventory-field">Uso
          <select><option value="one" ${(m.handMode || 'one') === 'one' ? 'selected' : ''}>Una mano</option>
          <option value="two" ${m.handMode === 'two' ? 'selected' : ''}>Dos manos</option></select>
        </label>
      </section>
      <section class="inventory-options" data-inv-group="equipment" ${category === 'armor' || category === 'clothing' ? '' : 'hidden'}>
        <b>Equipamiento</b>
        <label class="inventory-field">Estado
          <select><option value="no" ${!m.equipped ? 'selected' : ''}>No equipado</option>
          <option value="yes" ${m.equipped ? 'selected' : ''}>Equipado</option></select>
        </label>
      </section>
      <section class="inventory-options" data-inv-group="consumable" ${category === 'consumable' ? '' : 'hidden'}>
        <b>Cargas (opcional)</b>
        <div class="inventory-form-row">
          <label class="inventory-field">Actuales
            <input type="number" min="0" max="9999" value="${val(m.charges ?? '')}" placeholder="—">
          </label>
          <label class="inventory-field">Máximas
            <input type="number" min="1" max="9999" value="${val(m.maxCharges ?? '')}" placeholder="—">
          </label>
        </div>
        <small>Déjalas vacías si el objeto no usa cargas.</small>
      </section>
      <section class="inventory-options" data-inv-group="tool" ${category === 'tool' ? '' : 'hidden'}>
        <b>Herramienta</b>
        <label class="inventory-field">Estado
          <select><option value="no" ${!m.needsRecharge ? 'selected' : ''}>Lista para usar</option>
          <option value="yes" ${m.needsRecharge ? 'selected' : ''}>Necesita recarga</option></select>
        </label>
      </section>
      <details class="inventory-extra">
        <summary>Detalles adicionales</summary>
        <label class="inventory-field">Notas
          <textarea placeholder="Información adicional (opcional)">${val(item?.details || '')}</textarea>
        </label>
      </details>
    </div>`;
}

async function editItem(ctx, item = null) {
  const modalRoot = document.querySelector('#modal-root');
  const updateGroups = (category) => {
    modalRoot.querySelectorAll('[data-inv-group]').forEach((group) => {
      const key = group.dataset.invGroup;
      group.hidden = !(
        (key === 'weapon' && category === 'weapon') ||
        (key === 'equipment' && ['armor', 'clothing'].includes(category)) ||
        key === category
      );
    });
  };
  const onCategoryChange = (event) => {
    if (event.target.matches('[data-inv-category]')) updateGroups(event.target.value);
  };
  modalRoot.addEventListener('change', onCategoryChange);
  const { v, f } = await ctx.askForm(item ? 'Editar objeto' : 'Añadir objeto', itemFormHtml(item),
    [['save', 'Guardar'], ['x', 'Cancelar']]);
  modalRoot.removeEventListener('change', onCategoryChange);
  if (v !== 'save') return;
  const [name, category, qtyRaw, spacesRaw, summary, handMode, equipped, chargesRaw, maxChargesRaw, needsRecharge, details] = f;
  const qty = Math.trunc(Number(qtyRaw)), spaces = Math.trunc(Number(spacesRaw));
  if (!name?.trim() || !Number.isInteger(qty) || qty < 1 || qty > 9999 || !Number.isInteger(spaces) || spaces < 0 || spaces > 9999) {
    ctx.toast('Revisa el nombre, la cantidad y los espacios.', 'err'); return;
  }
  const meta = { ...(item ? metaOf(item) : {}), qty, spaces, category };
  if (category === 'weapon') meta.handMode = handMode;
  if (category === 'armor' || category === 'clothing') meta.equipped = equipped === 'yes';
  if (category === 'tool') meta.needsRecharge = needsRecharge === 'yes';
  if (category === 'consumable' && (chargesRaw !== '' || maxChargesRaw !== '')) {
    const charges = Math.trunc(Number(chargesRaw)), maxCharges = Math.trunc(Number(maxChargesRaw));
    if (!Number.isInteger(charges) || !Number.isInteger(maxCharges) || charges < 0 || maxCharges < 1 || charges > maxCharges) {
      ctx.toast('Las cargas deben ser válidas y no superar el máximo.', 'err'); return;
    }
    meta.charges = charges; meta.maxCharges = maxCharges;
  } else if (category === 'consumable') {
    delete meta.charges; delete meta.maxCharges;
  }
  const payload = { name: name.trim(), summary: summary || '', details: details || '', meta_json: JSON.stringify(meta) };
  if (item) {
    await ctx.write(async () => { await api.updateEntry(item.id, payload); await ctx.refresh(); });
  } else {
    const c = ctx.state.character;
    const order = Math.max(-1, ...(c.entries?.inventory || []).map(x => Number(x.sort_order) || 0)) + 1;
    await ctx.write(async () => { await api.createEntry({
      character_id: c.id, section: 'inventory', name: payload.name, timing: 'Passive/Free',
      cost: '', tag: 'Objeto', summary: payload.summary, details: payload.details,
      min_level: 1, spend_json: null, meta_json: payload.meta_json, sort_order: order
    }); await ctx.refresh(); });
  }
}

async function updateMeta(ctx, item, patch) {
  const meta = { ...metaOf(item), ...patch };
  await ctx.write(async () => { await api.updateEntry(item.id, { meta_json: JSON.stringify(meta) }); await ctx.refresh(); });
}

async function transferItem(ctx, item) {
  const c = ctx.state.character;
  const recipients = (ctx.state.characters || []).filter(x => x.id !== c.id);
  if (!recipients.length) return ctx.toast('No hay otros personajes disponibles.', 'err');
  const max = qtyOf(item);
  const options = recipients.map(x => `<option value="${e(x.id)}">${e(x.character_name)}</option>`).join('');
  const { v, f } = await ctx.askForm('Entregar objeto', `
    <p>Enviar <b>${e(item.name)}</b> a otro personaje.</p>
    <label>Destinatario<select>${options}</select></label>
    <label>Cantidad<input type="number" min="1" max="${max}" value="1"></label>
    <small>Puedes entregar una parte de la cantidad disponible (${max}). La entrega se confirma al pulsar el botón.</small>`,
    [['send', 'Confirmar entrega'], ['x', 'Cancelar']]);
  if (v !== 'send') return;
  const [recipientId, amountRaw] = f;
  const amount = Math.trunc(Number(amountRaw));
  if (!recipientId || !Number.isInteger(amount) || amount < 1 || amount > max) return ctx.toast('La cantidad o el destinatario no son válidos.', 'err');
  const result = await ctx.write(async () => {
    const saved = await api.transferInventory({ fromCharacterId: c.id, toCharacterId: recipientId, entryId: item.id, quantity: amount });
    await ctx.refresh();
    return saved;
  });
  if (result) ctx.toast('Objeto entregado.');
}

export function bindInventory(root, ctx) {
  root.addEventListener('click', async (ev) => {
    const b = ev.target.closest('[data-inv-action]');
    if (!b) return;
    const item = (ctx.state.character?.entries?.inventory || []).find(x => x.id === b.dataset.id);
    const action = b.dataset.invAction;
    if (action === 'add') return editItem(ctx);
    if (!item) return;
    const m = metaOf(item);
    if (action === 'edit') return editItem(ctx, item);
    if (action === 'delete') {
      const answer = await ctx.ask('Eliminar objeto', `<p>¿Eliminar «${e(item.name)}» del inventario?</p>`, [['ok', 'Eliminar'], ['x', 'Cancelar']]);
      if (answer === 'ok') await ctx.write(async () => { await api.deleteEntry(item.id); await ctx.refresh(); });
      return;
    }
    if (action === 'transfer') return transferItem(ctx, item);
    if (action === 'hands') return updateMeta(ctx, item, { handMode: m.handMode === 'two' ? 'one' : 'two' });
    if (action === 'equip') return updateMeta(ctx, item, { equipped: !m.equipped });
    if (action === 'use') {
      if (m.charges !== undefined) {
        if (Number(m.charges) < 1) return ctx.toast('No quedan cargas.', 'err');
        return updateMeta(ctx, item, { charges: Number(m.charges) - 1 });
      }
      return updateMeta(ctx, item, { qty: Math.max(0, qtyOf(item) - 1) });
    }
    if (action === 'tool-use') return updateMeta(ctx, item, { needsRecharge: true });
    if (action === 'recharge') return updateMeta(ctx, item, { needsRecharge: false });
  });
}
