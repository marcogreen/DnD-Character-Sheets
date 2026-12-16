import { escapeHtml as e, proficiencyBonus, clampLevel } from '../rules.js';

const FORMS = [
 {id:'espada-larga',name:'Espada Larga',type:'Cortante',damage:'1d8 / 1d10',range:'5 pies',kind:'versatile',effect:'Cada impacto reduce la velocidad del objetivo en 5 pies hasta tu siguiente turno.',role:'Control'},
 {id:'hacha-guerra',name:'Hacha de Guerra',type:'Cortante',damage:'1d8 / 1d10',range:'5 pies',kind:'versatile',effect:'Al impactar, puedes forzar una salvación de FUE; si falla, empujas al objetivo 5 pies.',role:'Presión'},
 {id:'mazo-guerra',name:'Mazo de Guerra',type:'Contundente',damage:'1d8 / 1d10',range:'5 pies',kind:'versatile',effect:'Ignora resistencia al daño contundente. En crítico, aturde al objetivo hasta el final de su turno.',role:'Antiarmadura'},
 {id:'martillo-guerra',name:'Martillo de Guerra',type:'Contundente',damage:'1d8 / 1d10',range:'5 pies',kind:'versatile',effect:'En crítico, el objetivo no puede usar reacciones hasta el inicio de tu siguiente turno.',role:'Supresión'},
 {id:'lanza-energia',name:'Lanza de Energía',type:'Perforante',damage:'1d8',range:'5 / 10 pies',kind:'fixed',max:4,effect:'Puedes atacar a 10 pies sin desventaja. Al impactar al mismo objetivo dos veces seguidas, ignoras su bonificador de CA por armadura.',role:'Precisión'},
 {id:'glaive-fuerza',name:'Glaive de Fuerza',type:'Cortante',damage:'1d10',range:'10 pies',kind:'fixed',max:3,effect:'Al inicio de tu turno, puedes usar tu reacción para dañar a una criatura a 10 pies que entre en tu alcance.',role:'Alcance'},
 {id:'mandoble-radiante',name:'Mandoble Radiante',type:'Cortante',damage:'2d6',range:'5 pies',kind:'fixed',max:2,effect:'Al impactar, puedes gastar tu acción adicional para realizar un segundo ataque con esta arma sin añadir el modificador de característica al daño.',role:'Daño explosivo'},
 {id:'espadon-gamma',name:'Espadón Gamma',type:'Cortante',damage:'2d6',range:'5 pies',kind:'fixed',max:2,effect:'Si impactas al mismo objetivo en dos ataques consecutivos durante tu turno, tu tercer ataque (si lo hay) es crítico automático.',role:'Ráfaga'},
 {id:'mazo-sismico',name:'Mazo Sísmico',type:'Contundente',damage:'2d6',range:'5 pies',kind:'fixed',max:2,effect:'Al impactar, cada criatura a 5 pies del objetivo, excepto tú, recibe 1d4 de daño contundente.',role:'Área'},
 {id:'tridente-plasma',name:'Tridente de Plasma',type:'Perforante',damage:'1d6',range:'5 / 20 pies (arrojadiza)',kind:'fixed',max:4,effect:'Al impactar a distancia, el objetivo debe superar una salvación de DES o queda derribado.',role:'Derribo'}
];
const defaults = () => ({activeForm:null,pendingDissolve:false,forms:{}});
const getState = c => c.genx_state && typeof c.genx_state==='object' ? c.genx_state : defaults();
const isVersatile = f => f.kind==='versatile';
function configOptions(f) {
 return isVersatile(f) ? [['one','Una mano'],['two','Dos manos'],['dual','Dual (dos copias)']] : [['fixed','Dos manos']];
}
function capacity(f,config) {
 if (f.kind==='versatile') return config==='two' ? 3 : 4;
 return f.max;
}
function damage(f,config) {
 if (f.kind!=='versatile') return f.damage;
 if (config==='two') return '1d10';
 if (config==='dual') return '2d8';
 return '1d8';
}
function configLabel(config) { return ({one:'Una mano',two:'Dos manos',dual:'Dual (dos copias)',fixed:'Dos manos'})[config] || 'Sin configurar'; }
function renderWeapon(f,c,s) {
 const rec=s.forms[f.id] || {};
 const active=s.activeForm===f.id;
 const locked=!!rec.unavailable;
 const configured=!!rec.config;
 const options=configOptions(f);
 const config=rec.config || (f.kind==='fixed'?'fixed':'one');
 const max=rec.max || capacity(f,config);
 const current=rec.current ?? null;
 const selectedConfig=rec.config || 'one';
 const canSummon=!locked && !s.pendingDissolve;
 const canSwitch=s.activeForm!==f.id && canSummon;
 const buttonLabel=active ? 'Forma equipada' : s.activeForm && !s.pendingDissolve ? 'Cambiar gratis' : 'Invocar (acción)';
 return `<details class="genx-weapon" ${active?'open':''}>
 <summary>${e(f.name)} <span class="genx-subtitle">· ${e(f.type)} · ${current===null?'Sin invocar':current+'/'+max}</span></summary>
 <p><b>${e(f.damage)} · ${e(f.range)} · ${e(f.role)}</b></p><p>${e(f.effect)}</p>
 <p class="genx-hint">Arquetipo: ${e(f.type)}.</p>
 ${!configured && isVersatile(f) ? `<div class="genx-configs">${options.map(([v,l])=>`<label><input type="radio" name="genx-config-${f.id}" value="${v}" ${selectedConfig===v?'checked':''}> ${l}</label>`).join('')}</div>` : `<p class="genx-hint">Configuración: ${e(configLabel(config))} · Daño: ${e(damage(f,config))} · Máximo: ${max} cargas.</p>`}
 <div class="genx-actions"><button data-genx-summon="${f.id}" ${!canSummon||active?'disabled':''}>${buttonLabel}</button></div>
 </details>`;
}
export function renderGenXPanel(c) {
 const s=getState(c), f=FORMS.find(x=>x.id===s.activeForm), rec=f?(s.forms[f.id]||{}):null;
 const current=rec?.current ?? 0, max=rec?.max ?? 0, config=rec?.config;
 const level=clampLevel(c.level), pb=proficiencyBonus(level);
 const activeHtml=f ? `<div class="genx-active">
  <div class="genx-state"><b>${e(f.name)} · ${e(configLabel(config))}</b><span class="pill">${e(f.type)}</span></div>
  <div class="genx-charges">${current} / ${max} <small class="genx-subtitle">cargas</small></div>
  <p class="genx-hint">${config==='dual'?'Ataque normal: 1d8; ataque dual: 2d8':'Daño: '+damage(f,config)} + ${f.kind==='versatile'?'modificador de FUE o DES (a elección)':'modificador de FUE'} · Alcance: ${e(f.range)}.</p>
  <p>${e(f.effect)}</p>
  <div class="genx-actions">
   <button class="primary" data-genx-attack="1" ${current<1?'disabled':''}>Registrar impacto (−1)</button>
   ${config==='dual'?`<button class="primary" data-genx-attack="2" ${current<2?'disabled':''}>Registrar impacto dual (−2)</button>`:''}
  </div>
  ${current===0 ? '<p class="genx-hint">La forma se disipa al final de tu turno. No puedes volver a invocarla durante este combate.</p><button data-genx-end-turn>Finalizar turno y disipar</button>' : '<p class="genx-hint">Solo consumes cargas cuando el ataque impacta; una tirada de ataque fallida no consume cargas. Cambiar a otra forma disponible es gratuito mientras esta conserve cargas.</p>'}
 </div>` : '<p class="genx-hint">No tienes una Forma Gen-X equipada. Selecciona una del Arsenal para invocarla.</p>';
 return `<div class="genx-wrap">
 <section class="genx-panel"><div class="genx-title"><h2>Formas Gen-X</h2><span class="pill">Nivel 1+</span></div>${activeHtml}</section>
 <section class="genx-arsenal"><h3>Arsenal · 10 formas</h3><p class="genx-hint">Cada forma conserva sus propias cargas y configuración al cambiar. Las formas agotadas quedan bloqueadas hasta terminar el combate o descansar.</p>${FORMS.map(f=>renderWeapon(f,c,s)).join('')}
 <div class="genx-actions"><button data-genx-reset>Finalizar combate · recuperar todas las cargas</button></div></section>
 <section class="genx-rules"><h3>Reglas de combate</h3>
 <p><b>Cortante:</b> ventaja contra criaturas con armadura ligera o media. Crítico: añade 1d6 de sangrado al inicio del siguiente turno del objetivo, durante 1 turno.</p>
 <p><b>Contundente:</b> ignora la mitad del bonificador de CA de armadura (redondeado hacia abajo). Crítico: el objetivo pierde sus reacciones hasta el inicio de tu siguiente turno.</p>
 <p><b>Perforante:</b> contra CA 18 o superior, +2 a la tirada de ataque. Crítico: el daño ignora todas las resistencias y atraviesa inmunidades parciales.</p>
 <p><b>Crítico actual:</b> ${level>=15?"18–20":level>=3?"19–20":"20"}.</p>
 <p><b>Crítico mejorado (nivel 3):</b> desde nivel 3, crítico con 19–20; aplica el efecto crítico del arquetipo activo.</p>
 <p><b>Crítico superior (nivel 15):</b> crítico con 18–20; aplica simultáneamente los tres efectos críticos de arquetipo y recuperas PG iguales a tu bonificador de competencia (+${pb}). Si el objetivo muere por ese golpe, duplicas la curación.</p>
 <p><b>Invocación:</b> si la forma activa conserva cargas, cambiar a otra forma disponible es gratis. Si se agotó, se disipa al final del turno; invocar otra forma requiere una acción. Solo puedes mantener una forma activa.</p>
 <p><b>Configuración:</b> las cuatro armas versátiles permiten una mano (4 cargas), dos manos (3) o dual (4). Las otras seis tienen configuración fija a dos manos. En dual, las dos copias comparten las cargas; el ataque dual cuesta 2, el normal 1. Las armas versátiles usan FUE o DES (a elección); las demás usan FUE. El modificador se suma una sola vez al daño, incluso en dual.</p>
 <p><b>Recuperación:</b> todas las cargas y formas bloqueadas se restablecen al terminar el combate o tras un descanso corto o largo. El seguimiento de impactos, críticos y efectos se realiza manualmente.</p>
 </section></div>`;
}
export function bindGenXPanel(root,ctx) {
 root.addEventListener('change',ev=>{
  const radio=ev.target.closest('input[name^="genx-config-"]'); if(!radio)return;
  const id=radio.name.replace('genx-config-',''); const s=getState(ctx.state.character);
  const f=FORMS.find(x=>x.id===id); if(!f)return;
  ctx.state.genxPendingConfig ||= {}; ctx.state.genxPendingConfig[id]=radio.value;
 });
 root.addEventListener('click',ev=>{
  const summon=ev.target.closest('[data-genx-summon]');
  if(summon){
   const id=summon.dataset.genxSummon, s=getState(ctx.state.character), f=FORMS.find(x=>x.id===id); if(!f)return;
   const rec=s.forms[id]||{};
   if(rec.unavailable)return;
   const chosen=ctx.state.genxPendingConfig?.[id] || (f.kind==='fixed'?'fixed':'one');
   if(!rec.config){rec.config=chosen;rec.max=capacity(f,chosen);rec.current=rec.max;}
   s.forms[id]=rec;s.activeForm=id;s.pendingDissolve=false;ctx.actions.saveGenXState(s);return;
  }
  const attack=ev.target.closest('[data-genx-attack]');
  if(attack){
   const s=getState(ctx.state.character), id=s.activeForm, rec=s.forms[id]; const cost=Number(attack.dataset.genxAttack);
   if(!rec||rec.unavailable||(rec.current||0)<cost)return;
   rec.current-=cost;
   if(rec.current===0){rec.unavailable=true;s.pendingDissolve=true;}
   ctx.actions.saveGenXState(s);return;
  }
  if(ev.target.closest('[data-genx-end-turn]')){
   const s=getState(ctx.state.character);if(!s.pendingDissolve)return;
   s.activeForm=null;s.pendingDissolve=false;ctx.actions.saveGenXState(s);return;
  }
  if(ev.target.closest('[data-genx-reset]')){
   const s=defaults();ctx.actions.saveGenXState(s);return;
  }
 });
}
