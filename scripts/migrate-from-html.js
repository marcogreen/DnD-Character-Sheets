#!/usr/bin/env node
'use strict';
/*
 * migrate-from-html.js — Steps 13-14
 * Extracts the real CHARACTERS array from the legacy HTML and writes seed.sql.
 *
 * Usage:  node scripts/migrate-from-html.js <legacy.html> [output.sql]
 * Node built-ins only. Never modifies the legacy file.
 *
 * Notes:
 *  - IDs are deterministic: resources  -> "<charId>:<legacyResId>"
 *                           entries    -> "<charId>:<section>:<NNN>" (source order)
 *  - Legacy computes min_level / per-level maxes at runtime (legacyMin, legacyMax,
 *    featureMinLevel, maxSpellLevel). Those rules are ported here so the DB holds
 *    the same values the legacy app displayed.
 *  - spend_json keeps the legacy local resource ids (resolve with character_id + id).
 *  - Plain INSERTs on purpose: re-running against a seeded DB fails instead of duplicating.
 */

const fs = require('fs');
const path = require('path');
const vm = require('vm');

const SEED_TS = 1735689600000; // fixed so output is reproducible
const TIMINGS = ['Action', 'Bonus Action', 'Reaction', 'Passive/Free'];
const RESETS = ['Descanso corto', 'Descanso largo'];
const SECTIONS = ['abilities', 'spells', 'animals'];

const CHAR_KEYS = ['id', 'playerName', 'shortClass', 'characterName', 'className', 'themeColor', 'resources', ...SECTIONS];
const RES_KEYS = ['id', 'name', 'max', 'resetOn'];
const ENTRY_KEYS = ['name', 'timing', 'cost', 'tag', 'summary', 'details', 'spend', 'minLevel'];

function fail(msg) {
  console.error('ERROR: ' + msg);
  process.exit(1);
}

/* ---------- 1. Extract the CHARACTERS array ---------- */
function extractArrayText(html) {
  const m = /const\s+CHARACTERS\s*=\s*\[/.exec(html);
  if (!m) fail('No se encontró "const CHARACTERS = [" en el archivo.');
  const start = m.index + m[0].length - 1;
  let depth = 0;
  let quote = null;
  for (let i = start; i < html.length; i++) {
    const ch = html[i];
    if (quote) {
      if (ch === '\\') { i++; continue; }
      if (ch === quote) quote = null;
      continue;
    }
    if (ch === '"' || ch === "'" || ch === '`') { quote = ch; continue; }
    if (ch === '/' && html[i + 1] === '/') { const e = html.indexOf('\n', i); i = e === -1 ? html.length : e; continue; }
    if (ch === '/' && html[i + 1] === '*') { const e = html.indexOf('*/', i + 2); if (e === -1) break; i = e + 1; continue; }
    if (ch === '[') depth++;
    else if (ch === ']') {
      depth--;
      if (depth === 0) return html.slice(start, i + 1);
    }
  }
  return fail('No se pudo encontrar el cierre del array CHARACTERS.');
}

function parseArray(text) {
  try { return JSON.parse(text); } catch (_) { /* fall back to JS evaluation */ }
  try { return vm.runInNewContext('(' + text + ')', Object.create(null), { timeout: 2000 }); }
  catch (e) { return fail('No se pudo interpretar el array CHARACTERS: ' + e.message); }
}

/* ---------- 2. Legacy rules (ported verbatim from the legacy app) ---------- */
function maxSpellLevel(c, n) {
  if (c.id === 'paladin') { const t = [0,0,1,1,1,2,2,2,2,3,3,3,3,4,4,4,4,5,5,5,5]; return t[n] || 0; }
  if (c.id === 'brujo')   { const t = [0,1,1,2,2,3,3,4,4,5,5,6,6,7,7,8,8,9,9,9,9]; return t[n] || 0; }
  return 0;
}

function featureMinLevel(a, section) {
  if (a.minLevel !== undefined && a.minLevel !== null) return Number(a.minLevel) || 1;
  const title = String(a.name || '');
  let m = title.match(/\(Nivel\s*(\d+)\)/i);
  if (m) return +m[1];
  const blob = String(a.summary || '') + ' ' + String(a.details || '');
  m = blob.match(/Prerrequisito\s*:\s*nivel\s*(\d+)/i);
  if (m) return +m[1];
  if (section === 'animals') {
    m = String(a.tag || '').match(/Nivel\s*(\d+)/i);
    if (m) return +m[1];
    m = blob.match(/desde nivel\s*(\d+)/i);
    if (m) return +m[1];
  }
  return 1;
}

function legacyMin(c, r) {
  const maps = {
    paladin:  { espacios: 2, sentido: 1, manos: 1, canal: 3, presencia: 7, grieta: 11, avatar: 13, prisionero: 15, voluntad: 17, mente: 9 },
    brujo:    { espacios: 1, aspecto: 1, escape: 6, pacto: 3, castigo: 14, arcanum: 11, maestro: 20 },
    ojo:      { enfoque: 1, instinto: 11, lluvia: 17, inevitable: 20, indomable: 9 },
    monje:    { ki: 2, anillos: 1, integridad: 6, imagen: 13, zero: 15 },
    guerrero: { cargas: 1, energias: 1, oleada: 2, indomable: 9, sobrecarga: 20 },
    inhumano: { fs: 1, movimiento: 13, instintos: 10, metamorfosis: 19 }
  };
  return (maps[c.id] || {})[r.id] || 1;
}

function legacyMax(c, r, n) {
  if (c.id === 'paladin' && r.id === 'manos') return n * 5;
  if (c.id === 'paladin' && r.id === 'espacios') { const t = [0,0,2,3,3,6,6,6,7,7,7,8,8,9,9,9,10,11,11,11,11]; return t[n] || 0; }
  if (c.id === 'brujo' && r.id === 'espacios') return n >= 17 ? 4 : n >= 11 ? 3 : n >= 2 ? 2 : 1;
  if (c.id === 'brujo' && r.id === 'arcanum') return n >= 17 ? 4 : n >= 15 ? 3 : n >= 13 ? 2 : n >= 11 ? 1 : 0;
  if (c.id === 'monje' && r.id === 'ki') return n;
  if (c.id === 'guerrero' && r.id === 'oleada') return n >= 17 ? 2 : n >= 2 ? 1 : 0;
  if (c.id === 'guerrero' && r.id === 'indomable') return n >= 17 ? 3 : n >= 13 ? 2 : n >= 9 ? 1 : 0;
  return r.max;
}

const clampLevel = v => Math.max(1, Math.min(20, Number(v) || 1));

/* ---------- 3. SQL helpers ---------- */
function str(v) {
  const s = v == null ? '' : String(v);
  if (s.includes('\u0000')) fail('Se encontró un carácter NUL en un texto.');
  return "'" + s.replace(/'/g, "''") + "'";
}
function int(v, label) {
  if (!Number.isInteger(v)) fail('Valor entero inválido en ' + label + ': ' + v);
  return String(v);
}
function json(v) { return v == null ? 'NULL' : str(JSON.stringify(v)); }

function checkKeys(obj, allowed, label) {
  if (!obj || typeof obj !== 'object' || Array.isArray(obj)) fail(label + ' no es un objeto.');
  const extra = Object.keys(obj).filter(k => !allowed.includes(k));
  if (extra.length) fail(label + ' tiene campos sin destino en el esquema: ' + extra.join(', '));
}

/* ---------- 4. Build ---------- */
function build(chars) {
  if (!Array.isArray(chars) || !chars.length) fail('CHARACTERS está vacío o no es un array.');
  const out = [];
  const stats = [];
  const seenChars = new Set();
  const seenIds = new Set();
  const claim = id => { if (seenIds.has(id)) fail('ID duplicado generado: ' + id); seenIds.add(id); };

  out.push('-- seed.sql — generado por scripts/migrate-from-html.js');
  out.push('-- Solo INSERT: si ya hay datos con estos IDs, falla en lugar de duplicar.');
  out.push('');

  chars.forEach((c, ci) => {
    const label = 'Personaje #' + (ci + 1);
    checkKeys(c, CHAR_KEYS, label);
    if (!c.id || seenChars.has(c.id)) fail(label + ': id vacío o duplicado.');
    seenChars.add(c.id);
    if (!c.characterName || !c.className) fail(label + ' (' + c.id + '): falta nombre o clase.');
    if (!/^#[0-9a-f]{6}$/i.test(c.themeColor || '')) fail(c.id + ': themeColor inválido.');
    if (!Array.isArray(c.resources)) fail(c.id + ': resources no es un array.');
    claim(c.id);

    const spellLevels = c.spells ? ((c.id === 'paladin' || c.id === 'brujo') ? Array.from({ length: 20 }, (_, i) => maxSpellLevel(c, i + 1)) : null) : null;

    out.push('-- ' + c.characterName + ' (' + c.id + ')');
    out.push(
      'INSERT INTO characters (id, character_name, player_name, class_name, short_class, theme_color, level, spell_levels_json, updated_at) VALUES (' +
      [str(c.id), str(c.characterName), str(c.playerName || ''), str(c.className), str(c.shortClass || ''), str(c.themeColor), '1', json(spellLevels), int(SEED_TS, 'ts')].join(', ') + ');'
    );

    const resIds = new Set();
    c.resources.forEach((r, ri) => {
      const rl = c.id + ' recurso #' + (ri + 1);
      checkKeys(r, RES_KEYS, rl);
      if (!r.id || resIds.has(r.id)) fail(rl + ': id vacío o duplicado en el personaje.');
      if (!RESETS.includes(r.resetOn)) fail(rl + ': resetOn desconocido: ' + r.resetOn);
      resIds.add(r.id);
      const dbId = c.id + ':' + r.id;
      claim(dbId);
      const vals = Array.from({ length: 20 }, (_, i) => legacyMax(c, r, i + 1));
      const byLevel = vals.every(x => x === vals[0]) ? null : vals;
      out.push(
        'INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES (' +
        [str(dbId), str(c.id), str(r.name), int(vals[0], rl + ' current'), int(r.max, rl + ' max'), str(r.resetOn), int(clampLevel(legacyMin(c, r)), rl + ' min'), json(byLevel), int(ri, rl + ' order'), int(SEED_TS, 'ts')].join(', ') + ');'
      );
    });

    const counts = { resources: c.resources.length };
    SECTIONS.forEach(sec => {
      if (c[sec] === undefined) { counts[sec] = 0; return; }
      if (!Array.isArray(c[sec])) fail(c.id + ': ' + sec + ' no es un array.');
      counts[sec] = c[sec].length;
      c[sec].forEach((a, ai) => {
        const el = c.id + ' ' + sec + ' #' + (ai + 1) + ' (' + a.name + ')';
        checkKeys(a, ENTRY_KEYS, el);
        if (!a.name) fail(el + ': sin nombre.');
        if (!TIMINGS.includes(a.timing)) fail(el + ': timing desconocido: ' + a.timing);
        let spend = null;
        if (a.spend !== undefined) {
          if (!Array.isArray(a.spend) || !a.spend.length) fail(el + ': spend inválido.');
          a.spend.forEach(p => {
            if (!Array.isArray(p) || p.length !== 2 || !resIds.has(p[0]) || !Number.isInteger(p[1]) || p[1] < 1) fail(el + ': spend apunta a un recurso inexistente o cantidad inválida: ' + JSON.stringify(p));
          });
          spend = a.spend;
        }
        const dbId = c.id + ':' + sec + ':' + String(ai + 1).padStart(3, '0');
        claim(dbId);
        out.push(
          'INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES (' +
          [str(dbId), str(c.id), str(sec), str(a.name), str(a.timing), str(a.cost), str(a.tag), str(a.summary), str(a.details), int(clampLevel(featureMinLevel(a, sec)), el + ' min'), json(spend), 'NULL', int(ai, el + ' order'), int(SEED_TS, 'ts')].join(', ') + ');'
        );
      });
    });
    out.push('');
    stats.push({ id: c.id, name: c.characterName, ...counts });
  });

  return { sql: out.join('\n'), stats };
}

/* ---------- 5. Main ---------- */
const [, , inputArg, outputArg] = process.argv;
if (!inputArg) fail('Uso: node scripts/migrate-from-html.js <archivo.html> [salida.sql]');
const inputPath = path.resolve(inputArg);
const outputPath = path.resolve(outputArg || 'seed.sql');
if (inputPath === outputPath) fail('El archivo de salida no puede ser el archivo original.');

const html = fs.readFileSync(inputPath, 'utf8');
const chars = parseArray(extractArrayText(html));
const { sql, stats } = build(chars);
fs.writeFileSync(outputPath, sql + '\n', 'utf8');

console.log('seed.sql generado: ' + outputPath);
console.table(stats);
const tot = k => stats.reduce((s, r) => s + r[k], 0);
console.log('Totales -> personajes: ' + stats.length + ', recursos: ' + tot('resources') + ', habilidades: ' + tot('abilities') + ', conjuros: ' + tot('spells') + ', animales: ' + tot('animals'));