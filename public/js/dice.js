// Parser y lanzador de dados. Funciones puras (sin DOM ni red).
// Notación: "1d20+5", "2d8+3", "d6", "4d6kh3", "1d20+1d4+2", "5" (constante).
// Modo: 'normal' | 'adv' | 'dis' (solo afecta a un d20 suelto).

const MAX_DICE = 100;
const MAX_SIDES = 1000;
const TERM = /([+-])?\s*(?:(\d*)d(\d+)(?:(kh|kl)(\d+))?|(\d+))/gi;

// Entero aleatorio uniforme en [1, sides] con crypto (sin sesgo de módulo).
export function rollDie(sides) {
  const limit = Math.floor(0x100000000 / sides) * sides;
  const buf = new Uint32Array(1);
  do { crypto.getRandomValues(buf); } while (buf[0] >= limit);
  return (buf[0] % sides) + 1;
}

export function parseDice(notation) {
  const src = String(notation ?? '').replace(/\s+/g, '');
  if (!src) throw new Error('Fórmula vacía.');
  const terms = [];
  let pos = 0;
  TERM.lastIndex = 0;
  let m;
  while ((m = TERM.exec(src)) && m.index === pos) {
    pos = TERM.lastIndex;
    const sign = m[1] === '-' ? -1 : 1;
    if (m[3]) {
      const count = m[2] === '' ? 1 : Number(m[2]);
      const sides = Number(m[3]);
      if (count < 1 || count > MAX_DICE || sides < 2 || sides > MAX_SIDES) {
        throw new Error('Dados fuera de rango.');
      }
      const keep = m[5] ? Number(m[5]) : null;
      if (keep !== null && (keep < 1 || keep > count)) throw new Error('Conservar fuera de rango.');
      terms.push({ type: 'dice', sign, count, sides, keep: m[4] ? m[4].toLowerCase() : null, keepN: keep });
    } else {
      terms.push({ type: 'flat', sign, value: Number(m[6]) });
    }
  }
  if (pos !== src.length || !terms.length) throw new Error(`Fórmula no válida: "${notation}".`);
  return terms;
}

function rollTerm(t, mode, isFirstD20) {
  const rolls = Array.from({ length: t.count }, () => rollDie(t.sides));
  let alt = null;
  // Ventaja/desventaja: solo sobre un único d20 inicial.
  if (mode !== 'normal' && isFirstD20 && t.count === 1 && t.sides === 20) {
    alt = [rolls[0], rollDie(20)];
    rolls[0] = mode === 'adv' ? Math.max(...alt) : Math.min(...alt);
  }
  let kept = rolls.map((_, i) => i);
  if (t.keep) {
    const order = rolls.map((v, i) => [v, i]).sort((a, b) => (t.keep === 'kh' ? b[0] - a[0] : a[0] - b[0]));
    kept = order.slice(0, t.keepN).map(([, i]) => i);
  }
  const subtotal = kept.reduce((s, i) => s + rolls[i], 0);
  return { rolls, kept, alt, subtotal: t.sign * subtotal };
}

// Devuelve { formula, mode, total, flat, parts[], natural, crit, fumble }
export function roll(notation, { mode = 'normal' } = {}) {
  const terms = parseDice(notation);
  const parts = [];
  let total = 0;
  let flat = 0;
  let natural = null;
  let firstD20 = true;

  for (const t of terms) {
    if (t.type === 'flat') {
      flat += t.sign * t.value;
      total += t.sign * t.value;
      parts.push({ type: 'flat', value: t.sign * t.value });
      continue;
    }
    const r = rollTerm(t, mode, firstD20);
    if (firstD20 && t.count === 1 && t.sides === 20) natural = r.rolls[0];
    firstD20 = false;
    total += r.subtotal;
    parts.push({ type: 'dice', sign: t.sign, sides: t.sides, rolls: r.rolls, kept: r.kept, alt: r.alt });
  }

  return {
    formula: String(notation).replace(/\s+/g, ''),
    mode,
    total,
    flat,
    parts,
    natural,
    crit: natural === 20,
    fumble: natural === 1,
  };
}

// Duplica los dados (críticos 5e): conserva los modificadores planos.
export function critFormula(notation) {
  return parseDice(notation).map((t, i) => {
    const s = t.sign < 0 ? '-' : (i ? '+' : '');
    return t.type === 'flat' ? `${s}${t.value}` : `${s}${t.count * 2}d${t.sides}${t.keep ? t.keep + t.keepN : ''}`;
  }).join('');
}

// Texto corto para el feed: "[15] + 5" / "[18, 7→18] + 5" / "[4, 2, 6] + 3"
export function describeRoll(res) {
  const bits = res.parts.map((p) => {
    if (p.type === 'flat') return p.value >= 0 ? `+ ${p.value}` : `\u2212 ${Math.abs(p.value)}`;
    const faces = p.rolls.map((v, i) => (p.kept.includes(i) ? String(v) : `~${v}~`)).join(', ');
    const adv = p.alt ? ` (${p.alt.join('/')})` : '';
    return `${p.sign < 0 ? '\u2212 ' : ''}[${faces}]${adv}`;
  });
  return bits.join(' ').replace(/^\+ /, '');
}

// Construye una fórmula d20 con modificador: d20Formula(5) -> "1d20+5"
export const d20Formula = (mod = 0) => `1d20${mod ? (mod > 0 ? `+${mod}` : `${mod}`) : ''}`;
