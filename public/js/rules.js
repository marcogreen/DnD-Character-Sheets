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

// Relaciona los recursos consumidos explícitamente y los recursos cuyo nombre
// corresponde a una habilidad (por ejemplo, "Escultor de Carne (invocación)").
export function abilityResourcePairs(entry, character) {
  const resources = character.resources || [];
  const pairs = [];
  const seen = new Set();
  const costs = parseJson(entry.spend_json, []);
  if (Array.isArray(costs)) {
    for (const [id, amount] of costs) {
      const resource = resources.find((r) =>
        String(r.id) === String(id) || String(r.id) === `${character.id}:${id}`
      );
      if (resource && !seen.has(String(resource.id))) {
        pairs.push([resource, Math.max(1, Math.trunc(Number(amount)) || 1)]);
        seen.add(String(resource.id));
      }
    }
  }

  const normalize = (value) => String(value || '').normalize('NFD')
    .replace(/[\\u0300-\\u036f]/g, '').toLowerCase().trim()
    .replace(/\\s*\\([^)]*\\)\\s*$/, '');
  const entryName = normalize(entry.name);
  if (entryName) {
    for (const resource of resources) {
      if (normalize(resource.name) === entryName && !seen.has(String(resource.id))) {
        pairs.push([resource, 1]);
        seen.add(String(resource.id));
      }
    }
  }
  return pairs;
}

export const abilityModifier = (score) => Math.floor(((Number(score) || 10) - 10) / 2);
export const formatMod = (n) => (n >= 0 ? `+${n}` : `\u2212${Math.abs(n)}`);

/* ---------- Hoja completa 5e (Fase F) ---------- */
export const ABILITIES = [
  ['str', 'FUE', 'Fuerza'], ['dex', 'DES', 'Destreza'], ['con', 'CON', 'Constitución'],
  ['int', 'INT', 'Inteligencia'], ['wis', 'SAB', 'Sabiduría'], ['cha', 'CAR', 'Carisma'],
];

export const SKILLS = [
  ['acrobatics', 'Acrobacias', 'dex'], ['animal_handling', 'Trato con Animales', 'wis'],
  ['arcana', 'Arcano', 'int'], ['athletics', 'Atletismo', 'str'],
  ['deception', 'Engañar', 'cha'], ['history', 'Historia', 'int'],
  ['insight', 'Averiguar Intenciones', 'wis'], ['intimidation', 'Intimidación', 'cha'],
  ['investigation', 'Investigación', 'int'], ['medicine', 'Medicina', 'wis'],
  ['nature', 'Naturaleza', 'int'], ['perception', 'Percepción', 'wis'],
  ['performance', 'Interpretación', 'cha'], ['persuasion', 'Persuasión', 'cha'],
  ['religion', 'Religión', 'int'], ['sleight_of_hand', 'Juego de Manos', 'dex'],
  ['stealth', 'Sigilo', 'dex'], ['survival', 'Supervivencia', 'wis'],
];

// Bonificador de competencia: +2 (niv. 1–4) … +6 (niv. 17–20)
export const proficiencyBonus = (level) => Math.ceil(clampLevel(level) / 4) + 1;

const scoreOf = (c, key) => abilityModifier((c.stats || {})[key]);

export const savesProf = (c) => parseJson(c.saves_prof ?? c.saves_prof_json, []) || [];
export const skillsProf = (c) => parseJson(c.skills_prof ?? c.skills_prof_json, {}) || {};

export const abilityCheckBonus = (c, key) => scoreOf(c, key);

export const saveBonus = (c, key) =>
  scoreOf(c, key) + (savesProf(c).includes(key) ? proficiencyBonus(c.level) : 0);

// Nivel de competencia 0 | 1 | 2 (pericia) en una habilidad
export const skillRank = (c, skill) => Number(skillsProf(c)[skill]) || 0;

export const skillBonus = (c, skill) => {
  const def = SKILLS.find(([k]) => k === skill);
  if (!def) return 0;
  return scoreOf(c, def[2]) + skillRank(c, skill) * proficiencyBonus(c.level);
};

// Iniciativa = mod. DES + bonificador adicional guardado en el personaje
export const initiativeBonus = (c) => scoreOf(c, 'dex') + (Number(c.initiative_bonus) || 0);

export const passivePerception = (c) => 10 + skillBonus(c, 'perception');


// Cupos automáticos de conjuros para los lanzadores presentes en la campaña.
// Los límites DM (si no son null) sustituyen la progresión automática.
const WARLOCK_SPELLS_KNOWN = [2,3,4,5,6,7,8,9,10,10,11,11,12,12,13,13,14,14,15,15];
const WARLOCK_CANTRIPS_KNOWN = [2,2,2,3,3,3,3,3,3,4,4,4,4,4,4,4,4,4,4,4];

export const isCantrip = (entry) =>
  /^truco$/i.test(String(entry?.tag || '').trim()) ||
  /^truco(?:\s|$)/i.test(String(entry?.cost || '').trim());

export const isMysticArcanum = (entry) =>
  /arcanum místico/i.test(String(entry?.cost || ''));

export function spellPreparationLimits(character) {
  const level = clampLevel(character?.level);
  const classText = `${character?.class_name || ''} ${character?.short_class || ''}`.toLowerCase();
  const stats = character?.stats || parseJson(character?.stats_json, {}) || {};
  const abilityMod = (key) => abilityModifier(stats[key] ?? 10);
  let maxSpells = 0, maxCantrips = 0, maxArcanum = 0, rule = 'Sin progresión automática configurada';

  if (classText.includes('paladín') || classText.includes('paladin')) {
    maxSpells = level >= 2 ? Math.max(1, Math.floor(level / 2) + abilityMod('cha')) : 0;
    rule = 'Paladín: mitad del nivel + modificador de Carisma (mínimo 1)';
  } else if (classText.includes('brujo') || classText.includes('warlock')) {
    maxSpells = WARLOCK_SPELLS_KNOWN[level - 1];
    maxCantrips = WARLOCK_CANTRIPS_KNOWN[level - 1];
    maxArcanum = level >= 17 ? 4 : level >= 15 ? 3 : level >= 13 ? 2 : level >= 11 ? 1 : 0;
    rule = 'Brujo: progresión de conjuros y trucos conocidos';
  } else if (classText.includes('druida') || classText.includes('druid')) {
    maxSpells = Math.max(1, level + abilityMod('wis'));
    maxCantrips = level >= 10 ? 4 : level >= 4 ? 3 : 2;
    rule = 'Druida: nivel + modificador de Sabiduría (mínimo 1)';
  } else if (classText.includes('clérigo') || classText.includes('cleric')) {
    maxSpells = Math.max(1, level + abilityMod('wis'));
    maxCantrips = level >= 10 ? 4 : level >= 4 ? 3 : 3;
    rule = 'Clérigo: nivel + modificador de Sabiduría (mínimo 1)';
  } else if (classText.includes('mago') || classText.includes('wizard')) {
    maxSpells = Math.max(1, level + abilityMod('int'));
    maxCantrips = level >= 10 ? 4 : level >= 4 ? 3 : 3;
    rule = 'Mago: nivel + modificador de Inteligencia (mínimo 1)';
  }

  if (character?.prepared_spells_max !== null && character?.prepared_spells_max !== undefined && character.prepared_spells_max !== '') {
    maxSpells = Math.max(0, Math.min(100, Number(character.prepared_spells_max) || 0));
    rule += ' · límite ajustado por DM';
  }
  if (character?.prepared_cantrips_max !== null && character?.prepared_cantrips_max !== undefined && character.prepared_cantrips_max !== '') {
    maxCantrips = Math.max(0, Math.min(100, Number(character.prepared_cantrips_max) || 0));
  }
  if (character?.prepared_arcanum_max !== null && character?.prepared_arcanum_max !== undefined && character.prepared_arcanum_max !== '') {
    maxArcanum = Math.max(0, Math.min(100, Number(character.prepared_arcanum_max) || 0));
  }
  return { maxSpells, maxCantrips, maxArcanum, rule };
}

export function preparedSpellCounts(character, selectedIds = null) {
  const ids = selectedIds || (Array.isArray(character?.prepared_spells)
    ? character.prepared_spells
    : parseJson(character?.prepared_spells_json, [])) || [];
  const selected = new Set(ids);
  const spells = (character?.entries?.spells || []).filter((entry) => selected.has(entry.id));
  return {
    spells: spells.filter((entry) => !isCantrip(entry) && !isMysticArcanum(entry)).length,
    cantrips: spells.filter(isCantrip).length,
    arcanum: spells.filter(isMysticArcanum).length
  };
}
