// Funciones puras de reglas. Portadas del prototipo (index(2).html).
// Aceptan tanto nombres de D1 (snake_case) como los del prototipo (camelCase).

export const parseJson = (v, fallback = null) => {
  if (v == null || v === '') return fallback;
  if (typeof v !== 'string') return v;
  try { return JSON.parse(v); } catch { return fallback; }
};

export const clampLevel = (n) => Math.max(1, Math.min(20, Number(n) || 1));

export const TIMING = {
  'Action':       { label: 'Acción',           cls: 'a'  },
  'Bonus Action': { label: 'Acción adicional', cls: 'b'  },
  'Reaction':     { label: 'Reacción',         cls: 'r'  },
  'Passive/Free': { label: 'Pasiva/Gratuita',  cls: 'p-' },
};

// Máximo de un recurso según el nivel
export function resourceMax(resource, level) {
  const by = parseJson(resource.by_level_json ?? resource.byLevel, null);
  if (Array.isArray(by) && by.length) {
    return Math.max(0, Number(by[clampLevel(level) - 1]) || 0);
  }
  return Math.max(0, Number(resource.max_base ?? resource.max) || 0);
}

// Nivel desde el que un recurso está disponible
export const resourceMinLevel = (resource) =>
  Math.max(1, Number(resource.min_level ?? resource.minLevel) || 1);

// Nivel mínimo de una entrada (habilidad, conjuro, animal)
export function featureMinLevel(entry, section) {
  const explicit = Number(entry.min_level ?? entry.minLevel);
  if (explicit > 1) return explicit;

  let m = String(entry.name || '').match(/\(Nivel\s*(\d+)\)/i);
  if (m) return +m[1];

  const blob = `${entry.summary || ''} ${entry.details || ''}`;
  m = blob.match(/Prerrequisito\s*:\s*nivel\s*(\d+)/i);
  if (m) return +m[1];

  if (section === 'animals') {
    m = String(entry.tag || '').match(/Nivel\s*(\d+)/i);
    if (m) return +m[1];
    m = blob.match(/desde nivel\s*(\d+)/i);
    if (m) return +m[1];
  }
  return 1;
}

// Niveles máximos de conjuro por nivel de personaje (array de 20 o null)
export const spellLevels = (character) =>
  parseJson(character.spell_levels_json ?? character.spellLevels, null);

// ¿Se muestra esta entrada al jugador? (el modo DM lo ve todo)
export function isEntryVisible(entry, section, level, levels, dmEdit = false) {
  if (dmEdit) return true;
  if (featureMinLevel(entry, section) > clampLevel(level)) return false;
  if (section === 'spells' && Array.isArray(levels)) {
    const m = String(entry.tag || '').match(/^Nivel\s*(\d+)$/i);
    if (m && +m[1] > (levels[clampLevel(level) - 1] || 0)) return false;
  }
  return true;
}

// Escapa HTML y aplica **negrita** y *cursiva*. Los saltos de línea se
// conservan con white-space: pre-line en CSS.
export const escapeHtml = (s) =>
  String(s ?? '').replace(/[&<>"]/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]));

export const formatRichText = (s) =>
  escapeHtml(s)
    .replace(/\*\*(.+?)\*\*/g, '<b>$1</b>')
    .replace(/\*(.+?)\*/g, '<i>$1</i>');

// Valor actual de un recurso, limitado al máximo del nivel
export const resourceCurrent = (resource, level) =>
  Math.max(0, Math.min(resourceMax(resource, level), Number(resource.current_val) || 0));

export const abilityModifier = (score) => Math.floor(((Number(score) || 10) - 10) / 2);
export const formatMod = (n) => (n >= 0 ? `+${n}` : `\u2212${Math.abs(n)}`);