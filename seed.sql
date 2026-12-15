-- seed.sql — generado por scripts/migrate-from-html.js
-- Solo INSERT: si ya hay datos con estos IDs, falla en lugar de duplicar.

-- Ram Paudel (paladin)
INSERT INTO characters (id, character_name, player_name, class_name, short_class, theme_color, level, spell_levels_json, updated_at) VALUES ('paladin', 'Ram Paudel', '', 'Paladín de la Dimensión Oscura', 'Paladín · Hijo de Dormammu', '#8b5cf6', 1, '[0,1,1,1,2,2,2,2,3,3,3,3,4,4,4,4,5,5,5,5]', 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('paladin:espacios', 'paladin', 'Espacios de conjuro (ajustar al nivel)', 0, 3, 'Descanso largo', 2, '[0,2,3,3,6,6,6,7,7,7,8,8,9,9,9,10,11,11,11,11]', 0, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('paladin:sentido', 'paladin', 'Sentido Divino (1 + mod. Car)', 3, 3, 'Descanso largo', 1, NULL, 1, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('paladin:manos', 'paladin', 'Imposición de Manos (nivel × 5)', 5, 25, 'Descanso largo', 1, '[5,10,15,20,25,30,35,40,45,50,55,60,65,70,75,80,85,90,95,100]', 2, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('paladin:canal', 'paladin', 'Canal Divino', 1, 1, 'Descanso corto', 3, NULL, 3, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('paladin:presencia', 'paladin', 'Presencia de la Dimensión Oscura', 1, 1, 'Descanso corto', 7, NULL, 4, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('paladin:grieta', 'paladin', 'Grieta Dimensional (mod. Car, mín. 1)', 2, 2, 'Descanso largo', 11, NULL, 5, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('paladin:avatar', 'paladin', 'Avatar de la Dimensión Oscura', 1, 1, 'Descanso largo', 13, NULL, 6, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('paladin:prisionero', 'paladin', 'Prisionero de la Dimensión Oscura', 1, 1, 'Descanso largo', 15, NULL, 7, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('paladin:voluntad', 'paladin', 'Voluntad de Dormammu (requiere 2 descansos prolongados)', 1, 1, 'Descanso largo', 17, NULL, 8, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('paladin:mente', 'paladin', 'Mente Inamovible', 1, 1, 'Descanso largo', 9, NULL, 9, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:abilities:001', 'paladin', 'abilities', 'Rasgos de Clase', 'Passive/Free', '', 'Información', 'Como paladín, obtienes las siguientes características de clase.', 'Como paladín, obtienes las siguientes características de clase.', 1, NULL, NULL, 0, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:abilities:002', 'paladin', 'abilities', 'Puntos de Golpe', 'Passive/Free', '', 'Información', 'Dado de Golpe: 1d10 por nivel de paladín.', '• **Dado de Golpe: **1d10 por nivel de paladín.

• **Puntos de Golpe en primer nivel: **10 + tu modificador de Constitución.

• **Puntos de Golpe a niveles superiores: **1d10 (o 6) + tu modificador de Constitución por nivel de paladín después del primer nivel.', 1, NULL, NULL, 1, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:abilities:003', 'paladin', 'abilities', 'Competencias', 'Passive/Free', '', 'Información', 'Armadura: todas las armaduras y escudos.', '• **Armadura: **todas las armaduras y escudos.

• **Armas: **armas simples, armas marciales.

• **Herramientas: **ninguna.

• **Tiradas de Salvación: **Sabiduría, Carisma.

• **Habilidades: **escoge dos entre Atletismo, Averiguar Intenciones, Intimidación, Medicina, Persuasión y Religión.', 1, NULL, NULL, 2, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:abilities:004', 'paladin', 'abilities', 'El Daño de Oscuridad', 'Passive/Free', '', 'Información', 'La Dimensión Oscura genera una energía primordial que no es ni magia ni materia: es la negación pura de la luz.', 'La Dimensión Oscura genera una energía primordial que no es ni magia ni materia: es la negación pura de la luz. Muchos de los rasgos de esta clase infligen **daño de oscuridad**, un tipo de daño único que funciona como el opuesto exacto del daño radiante.

• **Las criaturas inmunes al daño radiante **son vulnerables al daño de oscuridad.

• **Las criaturas vulnerables al daño radiante **son inmunes al daño de oscuridad.

• **Las criaturas resistentes al daño radiante **no tienen resistencia al daño de oscuridad, y viceversa.

• **Los muertos vivientes y los demonios **no tienen resistencia ni inmunidad al daño de oscuridad, ya que proviene de una dimensión ajena incluso a ellos.', 1, NULL, NULL, 3, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:abilities:005', 'paladin', 'abilities', 'Sentido Divino (Nivel 1)', 'Action', '1 uso', 'Curación', 'Tus sentidos, corrompidos y amplificados por la Dimensión Oscura, captan perturbaciones en el tejido de la realidad.', 'Tus sentidos, corrompidos y amplificados por la Dimensión Oscura, captan perturbaciones en el tejido de la realidad. Como acción, puedes expandir tu percepción. Hasta el final de tu siguiente turno, conoces la localización de cualquier ser celestial, demoníaco o muerto viviente en un rango de 60 pies que no esté tras cobertura total. También detectas portales, grietas dimensionales o lugares profanados dentro del mismo radio.

Puedes usar esta característica un número de veces igual a **1 + tu modificador de Carisma**. Recuperas todos los usos tras un descanso prolongado.', 1, '[["sentido",1]]', NULL, 4, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:abilities:006', 'paladin', 'abilities', 'Imposición de Manos (Nivel 1)', 'Action', 'Reserva (5 pts por efecto)', 'Curación', 'Tu toque canaliza la energía de la Dimensión Oscura para sanar o consumir.', 'Tu toque canaliza la energía de la Dimensión Oscura para sanar o consumir. Tienes una reserva de poder igual a **tu nivel de paladín × 5∗*. Como acción, tocas a una criatura y eliges uno de los siguientes efectos:

• **Restaurar: **gastar puntos de la reserva para recuperar PG a un aliado o a ti mismo.

• **Drenar: **gastar 5 puntos para infligir daño de oscuridad igual a tu modificador de Carisma a una criatura hostil. La criatura realiza una TS de Constitución (CD 8 + tu bonificador de competencia + tu modificador de Carisma) o queda debilitada hasta el final de tu siguiente turno.

• **Purgar: **gastar 5 puntos para eliminar una enfermedad o neutralizar un veneno en una criatura que toques.

Esta característica no tiene efecto en constructos. Recuperas toda la reserva tras un descanso prolongado.', 1, NULL, NULL, 5, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:abilities:007', 'paladin', 'abilities', 'Modo Dimensional (Nivel 1)', 'Action', 'Inicio de combate', 'Utilidad', 'Eres hijo de Dormammu y heredaste su naturaleza dual: puedes ser un agente de destrucción o un pilar de apoyo.', 'Eres hijo de Dormammu y heredaste su naturaleza dual: puedes ser un agente de destrucción o un pilar de apoyo. Al inicio de cada combate, o como **acción en tu turno**, declaras en cuál de los dos modos operas. Una vez declarado, **no puedes cambiarlo por el resto del combate**.

• **Modo Oscuridad: **te vuelcas en la energía destructiva de la Dimensión Oscura. Tus rasgos ofensivos se potencian y los de curación se debilitan.

• **Modo Nexo: **canalizas la Dimensión Oscura como fuente de vida y protección. Tus rasgos de apoyo se potencian y los ofensivos se debilitan.

Cada rasgo del linaje indica cómo se ve afectado por el modo activo. Cuando no hay combate activo, no tienes ningún modo declarado y los rasgos funcionan en su versión base.', 1, NULL, NULL, 6, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:abilities:008', 'paladin', 'abilities', 'Estilo de Combate (Nivel 2)', 'Passive/Free', '', 'Utilidad', 'Adoptas un estilo de combate como especialidad.', 'Adoptas un estilo de combate como especialidad. Escoge una de las siguientes opciones. No puedes escoger el mismo Estilo de Combate más de una vez.

**Defensa**

Mientras lleves alguna armadura, ganas una bonificación de +1 a tu CA.

**Duelista**

Cuando lleves un arma cuerpo a cuerpo en una mano y ninguna otra arma, ganas una bonificación de +2 a las tiradas de daño con esa arma.

**Lucha con Arma a Dos Manos**

Cuando obtienes un 1 o un 2 en un dado de daño con un arma a dos manos, puedes volver a tirar el dado y usar la nueva tirada, incluso si es un 1 o un 2.

**Protección**

Cuando una criatura que puedas ver ataque a un objetivo que no seas tú y esté a 5 pies o menos de ti, puedes usar tu reacción para hacer que el enemigo tenga desventaja en la tirada de ataque. Debes estar usando un escudo.', 2, NULL, NULL, 7, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:abilities:009', 'paladin', 'abilities', 'Castigo Oscuro (Nivel 2)', 'Passive/Free', 'Espacio de conjuro', 'Daño', 'Cuando impactas a una criatura con un ataque de arma cuerpo a cuerpo, puedes canalizar la energía de la Dimensión Oscura para infligir daño adicional.', 'Cuando impactas a una criatura con un ataque de arma cuerpo a cuerpo, puedes canalizar la energía de la Dimensión Oscura para infligir daño adicional. Este rasgo tiene tres versiones según el modo activo:

**Versión Base (sin modo declarado)**

Gastas un espacio de conjuro. El ataque inflige **1d8 de daño de oscuridad adicional por el nivel del espacio gastado**. Requiere concentración (hasta 1 minuto). Si pierdes la concentración, el efecto termina.

**Modo Oscuridad — Castigo Devorador**

Gastas un espacio de conjuro y, opcionalmente, **hasta la mitad de tus PG actuales** (redondeado hacia abajo) para potenciar el golpe. El daño es **1d10 de oscuridad por nivel del espacio** más **1 de oscuridad adicional por cada 2 PG sacrificados**. No requiere concentración. El daño extra por PG no puede exceder tu nivel de paladín.

**Modo Nexo — Castigo Restaurador**

Gastas un espacio de conjuro. El ataque inflige **1d6 de daño de oscuridad por nivel del espacio** y tú o un aliado a 30 pies recuperan PG igual a **la mitad del daño infligido** (redondeado hacia arriba). No requiere concentración.', 2, NULL, NULL, 8, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:abilities:010', 'paladin', 'abilities', 'Lanzamiento de Conjuros (Nivel 2)', 'Passive/Free', '', 'Información', 'A partir del nivel 2, aprendes a canalizar la energía de la Dimensión Oscura a través de conjuros.', 'A partir del nivel 2, aprendes a canalizar la energía de la Dimensión Oscura a través de conjuros. Tu característica de lanzamiento es **Carisma**.

• **CD de Salvación: **8 + tu bonificador de competencia + tu modificador de Carisma.

• **Bonificador de ataque con conjuro: **tu bonificador de competencia + tu modificador de Carisma.

Preparas conjuros de la lista de paladín tras cada descanso prolongado. El número de conjuros preparados es igual a **tu modificador de Carisma + la mitad de tu nivel de paladín** (mínimo 1).', 2, NULL, NULL, 9, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:abilities:011', 'paladin', 'abilities', 'Aura Dimensional (Nivel 3)', 'Passive/Free', '', 'Defensa', 'La Dimensión Oscura emana de ti como un campo de energía a 10 pies.', 'La Dimensión Oscura emana de ti como un campo de energía a 10 pies. Su efecto depende del modo activo. A nivel 18, el radio aumenta a 30 pies.

**Versión Base**

Las criaturas hostiles dentro del aura tienen desventaja en las tiradas de salvación contra tus conjuros y rasgos.

**Modo Oscuridad — Aura Corrosiva**

Cualquier criatura hostil que inicie su turno dentro del aura recibe **1d4 de daño psíquico**. Además, las criaturas hostiles dentro del aura no pueden recuperar PG por medios no mágicos.

**Modo Nexo — Aura Protectora**

Tú y tus aliados dentro del aura tenéis **resistencia al daño psíquico y de oscuridad**. Cuando un aliado dentro del aura reciba daño, puedes usar tu reacción para transferirte a ti hasta la mitad de ese daño (redondeado hacia abajo).', 3, NULL, NULL, 10, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:abilities:012', 'paladin', 'abilities', 'Salud Divina (Nivel 3)', 'Passive/Free', '', 'Defensa', 'La energía de la Dimensión Oscura purga de ti las debilidades mortales.', 'La energía de la Dimensión Oscura purga de ti las debilidades mortales. Eres **inmune a enfermedades**. Además, los venenos deben superar una CD igual a **8 + tu modificador de Constitución + tu bonificador de competencia** para afectarte; de lo contrario, no tienen efecto.', 3, NULL, NULL, 11, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:abilities:013', 'paladin', 'abilities', 'Mejora de Puntuación de Característica', 'Passive/Free', '', 'Información', 'Cuando alcanzas los niveles 4, 8, 12, 16 y 19, puedes aumentar una puntuación de característica en 2 puntos, o dos puntuaciones en 1 punto cada una.', 'Cuando alcanzas los niveles 4, 8, 12, 16 y 19, puedes aumentar una puntuación de característica en 2 puntos, o dos puntuaciones en 1 punto cada una. No puedes superar 20 mediante este rasgo.', 1, NULL, NULL, 12, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:abilities:014', 'paladin', 'abilities', 'Ataque Extra (Nivel 5)', 'Passive/Free', '', 'Daño', 'A partir del nivel 5, puedes atacar dos veces en lugar de una cuando usas la acción de Atacar.', 'A partir del nivel 5, puedes atacar dos veces en lugar de una cuando usas la acción de Atacar.', 5, NULL, NULL, 13, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:abilities:015', 'paladin', 'abilities', 'Golpe Dimensional (Nivel 5)', 'Passive/Free', '', 'Daño', 'Tus ataques físicos comienzan a rasgar el tejido dimensional del objetivo.', 'Tus ataques físicos comienzan a rasgar el tejido dimensional del objetivo. Tus ataques con armas cuerpo a cuerpo cuentan como **mágicos** para superar resistencias e inmunidades. Además, cuando impactas con un crítico, el objetivo debe superar una TS de Carisma (tu CD de conjuros) o queda **desorientado dimensionalmente**: tiene desventaja en su siguiente tirada de ataque y no puede usar reacciones hasta el inicio de su siguiente turno.', 5, NULL, NULL, 14, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:abilities:016', 'paladin', 'abilities', 'Presencia de la Dimensión Oscura (Nivel 7)', 'Action', '1/descanso corto', 'Control', 'Tu conexión con Dormammu irradia poder.', 'Tu conexión con Dormammu irradia poder. Como acción, puedes forzar a todas las criaturas hostiles a 30 pies que puedan verte a realizar una TS de Sabiduría (tu CD de conjuros). Este rasgo tiene tres versiones:

**Versión Base**

Las criaturas que fallen quedan **asustadas** de ti hasta el final de tu siguiente turno.

**Modo Oscuridad — Terror Dimensional**

Las criaturas que fallen quedan **asustadas y paralizadas** hasta el final de tu siguiente turno. Mientras estén paralizadas por este efecto, los ataques contra ellas tienen ventaja.

**Modo Nexo — Autoridad Protectora**

Las criaturas que fallen quedan **asustadas** y no pueden acercarse a menos de 10 pies de tus aliados hasta el final de tu siguiente turno. Tus aliados dentro de 30 pies ganan **ventaja en sus tiradas de ataque** durante ese turno.

Puedes usar este rasgo una vez por descanso corto o prolongado.', 7, '[["presencia",1]]', NULL, 15, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:abilities:017', 'paladin', 'abilities', 'Pureza Dimensional (Nivel 10)', 'Passive/Free', '', 'Defensa', 'Tu alma está anclada en la Dimensión Oscura, haciéndola impenetrable para la manipulación externa.', 'Tu alma está anclada en la Dimensión Oscura, haciéndola impenetrable para la manipulación externa. Eres **inmune a ser encantado o asustado**. Además, cuando una criatura intente leer tu mente o acceder a tus pensamientos, recibe **2d8 de daño psíquico** automáticamente.', 10, NULL, NULL, 16, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:abilities:018', 'paladin', 'abilities', 'Grieta Dimensional (Nivel 11)', 'Bonus Action', '', 'Utilidad', 'Aprendes a abrir fisuras temporales en el espacio.', 'Aprendes a abrir fisuras temporales en el espacio. Como acción adicional, puedes teletransportarte hasta **30 pies** a un espacio desocupado que puedas ver. Este movimiento no provoca ataques de oportunidad.

**Modo Oscuridad — Desgarro**

Cuando apareces en tu nueva posición, cada criatura a 5 pies de tu destino recibe **2d8 de daño de oscuridad** (sin tirada de salvación).

**Modo Nexo — Extracción**

Puedes llevar contigo a un aliado voluntario que esté a 5 pies de tu posición original. Ambos aparecéis en el destino y ese aliado recupera **1d8 + tu modificador de Carisma PG**.

Puedes usar este rasgo un número de veces igual a tu modificador de Carisma (mínimo 1). Recuperas todos los usos tras un descanso prolongado.', 11, '[["grieta",1]]', NULL, 17, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:abilities:019', 'paladin', 'abilities', 'Avatar de la Dimensión Oscura (Nivel 13)', 'Action', '1/descanso prolongado', 'Daño', 'Tu forma comienza a reflejar la naturaleza de la Dimensión Oscura.', 'Tu forma comienza a reflejar la naturaleza de la Dimensión Oscura. Como acción, puedes activar esta transformación durante **1 minuto**. Mientras estés transformado:

• Tu CA aumenta en 2.

• Eres resistente a todo daño excepto radiante.

• Emites penumbra en un radio de 20 pies (esto suprime cualquier luz mágica de nivel inferior al tuyo en ese radio).

**Modo Oscuridad**

Tus ataques cuerpo a cuerpo infligen **1d8 de daño de oscuridad adicional** y los críticos reducen los PG máximos del objetivo en esa cantidad hasta su próximo descanso prolongado.

**Modo Nexo**

Al inicio de cada uno de tus turnos, tú y todos los aliados a 20 pies recuperáis **1d6 + tu modificador de Carisma PG**. Además, los aliados dentro del aura son inmunes al daño de oscuridad.

Puedes usar este rasgo una vez por descanso prolongado.', 13, '[["avatar",1]]', NULL, 18, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:abilities:020', 'paladin', 'abilities', 'Prisionero de la Dimensión Oscura (Nivel 15)', 'Action', '1/descanso prolongado', 'Control', 'Aprendes a arrastrar criaturas al reino de Dormammu.', 'Aprendes a arrastrar criaturas al reino de Dormammu. Como acción, eliges una criatura que puedas ver a 60 pies. Debe superar una TS de Carisma (tu CD de conjuros) o queda **encarcelada en la Dimensión Oscura** hasta el final de tu siguiente turno: desaparece del plano material, no puede actuar, y al regresar recibe **6d10 de daño psíquico**.

**Modo Oscuridad**

Si la criatura falla la tirada, puedes mantenerla encarcelada hasta **3 turnos** gastando tu acción cada turno para sostener el efecto. Cada turno adicional en la Dimensión Oscura inflige **3d10 de daño psíquico** adicional al regresar.

**Modo Nexo**

Puedes encarcelar a la criatura sin gastar tu acción en turnos posteriores (el efecto dura automáticamente 1 turno). Mientras la criatura esté encarcelada, tú y tus aliados a 30 pies tenéis **ventaja en todas las tiradas de ataque**.

Puedes usar este rasgo una vez por descanso prolongado.', 15, '[["prisionero",1]]', NULL, 19, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:abilities:021', 'paladin', 'abilities', 'Voluntad de Dormammu (Nivel 17)', 'Reaction', '', 'Defensa', 'Tu vínculo con la Dimensión Oscura te hace prácticamente indestructible.', 'Tu vínculo con la Dimensión Oscura te hace prácticamente indestructible. Cuando tus PG se reducen a 0, puedes usar tu reacción para **no quedar inconsciente**. En su lugar, tus PG pasan a **1∗* y todas las criaturas a 10 pies reciben **4d10 de daño de oscuridad** (TS de Constitución, tu CD de conjuros, para la mitad).

Debes completar dos descansos prolongados antes de poder usar este rasgo de nuevo.', 17, '[["voluntad",1]]', NULL, 20, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:abilities:022', 'paladin', 'abilities', 'Hijo de Dormammu (Nivel 20)', 'Passive/Free', '1/descanso prolongado', 'Utilidad', 'Has alcanzado la plenitud de tu herencia.', 'Has alcanzado la plenitud de tu herencia. La Dimensión Oscura habla a través de ti.

• Eres **inmune al daño psíquico y de oscuridad**.

• Tu Aura Dimensional aumenta a 30 pies permanentemente.

• Grieta Dimensional ya no tiene límite de usos: puedes usarla libremente.

Además, una vez por descanso prolongado, puedes declarar **Voluntad Absoluta**: durante 1 minuto, ignoras la restricción de cambio de modo. Puedes cambiar entre Modo Oscuridad y Modo Nexo al inicio de cada uno de tus turnos como parte libre de la acción. Todos tus rasgos del linaje funcionan en su versión potenciada simultáneamente durante este tiempo.', 20, NULL, NULL, 21, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:abilities:023', 'paladin', 'abilities', 'Conjuros de Juramento (Nivel 3)', 'Passive/Free', '', 'Utilidad', 'Al alcanzar el nivel 3 y en niveles posteriores, obtienes conjuros de juramento determinados por tu vínculo con la Dimensión Oscura.', 'Al alcanzar el nivel 3 y en niveles posteriores, obtienes conjuros de juramento determinados por tu vínculo con la Dimensión Oscura. Estos conjuros siempre están preparados y no cuentan contra el número de conjuros que puedes preparar. Si un conjuro de juramento no aparece en la lista de paladín, de todas formas es un conjuro de paladín para ti.

• **Nivel 3: **oscuridad, escudo de fe.

• **Nivel 5: **invisibilidad, pausa mental.

• **Nivel 9: **disipar magia, miedo.

• **Nivel 13: **destierro, confusión.

• **Nivel 17: **viaje entre planos, nube mortal.', 3, NULL, NULL, 22, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:abilities:024', 'paladin', 'abilities', 'Canal Divino (Nivel 3)', 'Bonus Action', '1 uso (corto o prolongado)', 'Control', 'Tu patrón divino es la Dimensión Oscura misma.', 'Tu patrón divino es la Dimensión Oscura misma. A nivel 3 obtienes los siguientes usos de Canal Divino, que puedes usar una vez por descanso corto o prolongado.

**Consagrar Arma**

Como acción adicional, imbuyes tu arma con energía de la Dimensión Oscura durante 1 minuto. Los ataques con esa arma infligen **1d6 de daño de oscuridad adicional** y se consideran mágicos.

**Pulso Dimensional**

Como acción, liberas un pulso de energía dimensional. Todas las criaturas a 15 pies deben superar una TS de Constitución (tu CD de conjuros) o quedan **aturdidas** hasta el final de tu siguiente turno.', 3, '[["canal",1]]', NULL, 23, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:abilities:025', 'paladin', 'abilities', 'Caída Lenta / Resistencia Dimensional (Nivel 6)', 'Passive/Free', '', 'Defensa', 'Ganas resistencia al daño de caída.', 'Ganas resistencia al daño de caída. Además, cuando seas objetivo de un efecto de teletransporte no deseado, puedes usar tu reacción para anularlo.', 6, NULL, NULL, 24, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:abilities:026', 'paladin', 'abilities', 'Mente Inamovible (Nivel 9)', 'Passive/Free', '', 'Defensa', 'Puedes volver a tirar una tirada de salvación fallida.', 'Puedes volver a tirar una tirada de salvación fallida. Debes usar la nueva tirada. No puedes usar este rasgo de nuevo hasta completar un descanso prolongado.', 9, '[["mente",1]]', NULL, 25, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:001', 'paladin', 'spells', 'Información general', 'Passive/Free', '', 'Información', 'Este compendio recoge todos los conjuros disponibles para el Paladín de la Dimensión Oscura, adaptados al universo Marvel.', 'Este compendio recoge todos los conjuros disponibles para el Paladín de la Dimensión Oscura, adaptados al universo Marvel. Los nombres originales del Sistema de Referencia de D&D 5e se incluyen entre paréntesis como referencia. Los componentes materiales no aplican en esta campaña.

**Característica de lanzamiento: **Carisma

**CD de Salvación: **8 + bonificador de competencia + modificador de Carisma

**Bonificador de ataque: **bonificador de competencia + modificador de Carisma', 1, NULL, NULL, 0, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:002', 'paladin', 'spells', 'Bendición del Cosmos', 'Action', 'Nivel 1 · Concentración', 'Nivel 1', 'Hasta tres criaturas de tu elección dentro del rango reciben la bendición cósmica de las Potencias.', '*(Bless) — Nivel 1∗

**Tiempo de lanzamiento: **Acción   **Rango: **30 pies   **Duración: **1 minuto   **Concentración: **Sí

Hasta tres criaturas de tu elección dentro del rango reciben la bendición cósmica de las Potencias. Cada criatura afectada añade 1d4 a sus tiradas de ataque y tiradas de salvación.', 1, NULL, NULL, 1, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:003', 'paladin', 'spells', 'Orden Dimensional', 'Action', 'Nivel 1', 'Nivel 1', 'Una criatura que puedas ver debe superar una TS de Sabiduría o seguir tu orden de una sola palabra (aproximarse, huir, postrarse, soltarse,…', '*(Command) — Nivel 1∗

**Tiempo de lanzamiento: **Acción   **Rango: **60 pies   **Duración: **1 turno   **Concentración: **No

Una criatura que puedas ver debe superar una TS de Sabiduría o seguir tu orden de una sola palabra (aproximarse, huir, postrarse, soltarse, detenerse). No surte efecto en muertos vivientes o en criaturas que no comprendan tu idioma.', 1, NULL, NULL, 2, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:004', 'paladin', 'spells', 'Duelo Forzado', 'Bonus Action', 'Nivel 1 · Concentración', 'Nivel 1', 'Desafías a una criatura a combate singular.', '*(Compelled Duel) — Nivel 1∗

**Tiempo de lanzamiento: **Acción adicional   **Rango: **30 pies   **Duración: **1 minuto   **Concentración: **Sí

Desafías a una criatura a combate singular. Debe superar una TS de Sabiduría o quedar compelida: tiene desventaja en tiradas de ataque contra criaturas que no seas tú y debe superar una TS de Sabiduría para moverse más de 30 pies de ti.', 1, NULL, NULL, 3, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:005', 'paladin', 'spells', 'Canalizar Energía Vital', 'Action', 'Nivel 1', 'Nivel 1', 'Una criatura que toques recupera 1d8 + tu modificador de lanzamiento de conjuros PG.', '*(Cure Wounds) — Nivel 1∗

**Tiempo de lanzamiento: **Acción   **Rango: **Toque   **Duración: **Instantáneo   **Concentración: **No

Una criatura que toques recupera 1d8 + tu modificador de lanzamiento de conjuros PG. No tiene efecto en muertos vivientes ni constructos. Al lanzarlo con un espacio de nivel superior, la curación aumenta en 1d8 por cada nivel por encima del 1.°', 1, NULL, NULL, 4, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:006', 'paladin', 'spells', 'Percepción Extradimensional', 'Action', 'Nivel 1 · Concentración', 'Nivel 1', 'Sientes si hay aberraciones, celestiales, elementales, feéricos, demonios o muertos vivientes a 30 pies, conoces su tipo y ubicación aunque estén…', '*(Detect Evil and Good) — Nivel 1∗

**Tiempo de lanzamiento: **Acción   **Rango: **Propia (30 pies)   **Duración: **10 minutos   **Concentración: **Sí

Sientes si hay aberraciones, celestiales, elementales, feéricos, demonios o muertos vivientes a 30 pies, conoces su tipo y ubicación aunque estén tras cobertura. También detectas lugares consagrados o profanados.', 1, NULL, NULL, 5, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:007', 'paladin', 'spells', 'Visión Arcana', 'Action', 'Nivel 1 · Concentración', 'Nivel 1', 'Sientes la presencia de magia a 30 pies.', '*(Detect Magic) — Nivel 1∗

**Tiempo de lanzamiento: **Acción   **Rango: **Propia (30 pies)   **Duración: **10 minutos   **Concentración: **Sí

Sientes la presencia de magia a 30 pies. Puedes usar tu acción para ver un aura tenue alrededor de cualquier criatura u objeto visible con magia, y conoces la escuela de magia si la hubiera.', 1, NULL, NULL, 6, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:008', 'paladin', 'spells', 'Análisis Tóxico', 'Action', 'Nivel 1 · Concentración', 'Nivel 1', 'Sientes la presencia de venenos, criaturas venenosas y enfermedades a 30 pies.', '*(Detect Poison and Disease) — Nivel 1∗

**Tiempo de lanzamiento: **Acción   **Rango: **Propia (30 pies)   **Duración: **10 minutos   **Concentración: **Sí

Sientes la presencia de venenos, criaturas venenosas y enfermedades a 30 pies. Conoces el tipo de veneno, criatura venenosa o enfermedad que sientes.', 1, NULL, NULL, 7, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:009', 'paladin', 'spells', 'Favor de la Dimensión Oscura', 'Bonus Action', 'Nivel 1 · Concentración', 'Nivel 1', 'Tus ataques con armas infligen 1d4 de daño de oscuridad adicional hasta que el conjuro termine.', '*(Divine Favor) — Nivel 1∗

**Tiempo de lanzamiento: **Acción adicional   **Rango: **Propia   **Duración: **1 minuto   **Concentración: **Sí

Tus ataques con armas infligen 1d4 de daño de oscuridad adicional hasta que el conjuro termine.', 1, NULL, NULL, 8, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:010', 'paladin', 'spells', 'Voluntad de Acero', 'Action', 'Nivel 1 · Concentración', 'Nivel 1', 'Una criatura voluntaria se vuelve inmune al miedo y gana PG temporales iguales a tu modificador de lanzamiento de conjuros al inicio de cada uno de…', '*(Heroism) — Nivel 1∗

**Tiempo de lanzamiento: **Acción   **Rango: **Toque   **Duración: **1 minuto   **Concentración: **Sí

Una criatura voluntaria se vuelve inmune al miedo y gana PG temporales iguales a tu modificador de lanzamiento de conjuros al inicio de cada uno de sus turnos. Al terminar el conjuro, los PG temporales desaparecen.', 1, NULL, NULL, 9, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:011', 'paladin', 'spells', 'Barrera Dimensional', 'Action', 'Nivel 1 · Concentración', 'Nivel 1', 'Una criatura que toques está protegida contra aberraciones, celestiales, elementales, feéricos, demonios y muertos vivientes.', '*(Protection from Evil and Good) — Nivel 1∗

**Tiempo de lanzamiento: **Acción   **Rango: **Toque   **Duración: **10 minutos   **Concentración: **Sí

Una criatura que toques está protegida contra aberraciones, celestiales, elementales, feéricos, demonios y muertos vivientes. Esas criaturas tienen desventaja en tiradas de ataque contra el objetivo, y no pueden encantarlo, asustarlo ni poseerlo.', 1, NULL, NULL, 10, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:012', 'paladin', 'spells', 'Purificación Molecular', 'Action', 'Nivel 1', 'Nivel 1', 'Toda comida y bebida no mágica en un radio de 5 pies en el punto que elijas queda purificada y libre de venenos y enfermedades.', '*(Purify Food and Drink) — Nivel 1∗

**Tiempo de lanzamiento: **Acción   **Rango: **10 pies   **Duración: **Instantáneo   **Concentración: **No

Toda comida y bebida no mágica en un radio de 5 pies en el punto que elijas queda purificada y libre de venenos y enfermedades.', 1, NULL, NULL, 11, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:013', 'paladin', 'spells', 'Castigo Ardiente', 'Bonus Action', 'Nivel 1 · Concentración', 'Nivel 1', 'La próxima vez que impactes con un arma, el objetivo recibe 1d6 de daño de fuego adicional y arde en llamas.', '*(Searing Smite) — Nivel 1∗

**Tiempo de lanzamiento: **Acción adicional   **Rango: **Propia   **Duración: **1 minuto   **Concentración: **Sí

La próxima vez que impactes con un arma, el objetivo recibe 1d6 de daño de fuego adicional y arde en llamas. Al inicio de cada turno del objetivo, hace una TS de Constitución o recibe 1d6 de daño de fuego. Con espacio superior: +1d6 al daño inicial.', 1, NULL, NULL, 12, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:014', 'paladin', 'spells', 'Escudo de Energía', 'Bonus Action', 'Nivel 1 · Concentración', 'Nivel 1', 'Un campo parpadeante de energía dimensional rodea a una criatura de tu elección dentro del rango, otorgándole +2 a la CA durante la duración.', '*(Shield of Faith) — Nivel 1∗

**Tiempo de lanzamiento: **Acción adicional   **Rango: **60 pies   **Duración: **10 minutos   **Concentración: **Sí

Un campo parpadeante de energía dimensional rodea a una criatura de tu elección dentro del rango, otorgándole +2 a la CA durante la duración.', 1, NULL, NULL, 13, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:015', 'paladin', 'spells', 'Castigo Atronador', 'Bonus Action', 'Nivel 1 · Concentración', 'Nivel 1', 'La próxima vez que impactes con un arma, el ataque inflige 2d6 de daño de trueno adicional.', '*(Thunderous Smite) — Nivel 1∗

**Tiempo de lanzamiento: **Acción adicional   **Rango: **Propia   **Duración: **1 minuto   **Concentración: **Sí

La próxima vez que impactes con un arma, el ataque inflige 2d6 de daño de trueno adicional. El objetivo debe superar una TS de Fuerza o ser empujado 10 pies y quedar tumbado.', 1, NULL, NULL, 14, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:016', 'paladin', 'spells', 'Castigo de la Dimensión', 'Bonus Action', 'Nivel 1 · Concentración', 'Nivel 1', 'La próxima vez que impactes con un arma, inflige 1d6 de daño psíquico adicional.', '*(Wrathful Smite) — Nivel 1∗

**Tiempo de lanzamiento: **Acción adicional   **Rango: **Propia   **Duración: **1 minuto   **Concentración: **Sí

La próxima vez que impactes con un arma, inflige 1d6 de daño psíquico adicional. El objetivo debe superar una TS de Sabiduría o quedar asustado de ti hasta que el conjuro termine. Como acción, puede repetir la TS.', 1, NULL, NULL, 15, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:017', 'paladin', 'spells', 'Refuerzo Vital', 'Action', 'Nivel 2', 'Nivel 2', 'Hasta tres criaturas de tu elección incrementan su máximo de PG y sus PG actuales en 5.', '*(Aid) — Nivel 2∗

**Tiempo de lanzamiento: **Acción   **Rango: **30 pies   **Duración: **8 horas   **Concentración: **No

Hasta tres criaturas de tu elección incrementan su máximo de PG y sus PG actuales en 5. Con espacio superior: +5 PG adicionales por cada nivel por encima del 2.°', 1, NULL, NULL, 16, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:018', 'paladin', 'spells', 'Castigo de Rastreo', 'Bonus Action', 'Nivel 2 · Concentración', 'Nivel 2', 'La próxima vez que impactes con un arma, el objetivo recibe 2d6 de daño radiante adicional, emite luz tenue en 5 pies y no puede volverse invisible.', '*(Branding Smite) — Nivel 2∗

**Tiempo de lanzamiento: **Acción adicional   **Rango: **Propia   **Duración: **1 minuto   **Concentración: **Sí

La próxima vez que impactes con un arma, el objetivo recibe 2d6 de daño radiante adicional, emite luz tenue en 5 pies y no puede volverse invisible. Con espacio superior: +1d6 por cada nivel por encima del 2.°', 1, NULL, NULL, 17, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:019', 'paladin', 'spells', 'Invocar Montura', 'Passive/Free', 'Nivel 2 · 10 minutos', 'Nivel 2', 'Convocas un espíritu que toma la forma de una montura excepcionalmente inteligente, fuerte y leal (caballo de guerra, poni, camello, alce o mastín).', '*(Find Steed) — Nivel 2∗

**Tiempo de lanzamiento: **10 minutos   **Rango: **30 pies   **Duración: **Instantáneo   **Concentración: **No

Convocas un espíritu que toma la forma de una montura excepcionalmente inteligente, fuerte y leal (caballo de guerra, poni, camello, alce o mastín). Compartes un vínculo telepático con tu montura mientras estés en el mismo plano.', 1, NULL, NULL, 18, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:020', 'paladin', 'spells', 'Restauración Menor', 'Action', 'Nivel 2', 'Nivel 2', 'Tocas a una criatura y terminas una enfermedad o una condición: cegado, ensordecido, paralizado o envenenado.', '*(Lesser Restoration) — Nivel 2∗

**Tiempo de lanzamiento: **Acción   **Rango: **Toque   **Duración: **Instantáneo   **Concentración: **No

Tocas a una criatura y terminas una enfermedad o una condición: cegado, ensordecido, paralizado o envenenado.', 1, NULL, NULL, 19, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:021', 'paladin', 'spells', 'Localizar Objeto', 'Action', 'Nivel 2 · Concentración', 'Nivel 2', 'Describes o nombras un objeto que te sea familiar.', '*(Locate Object) — Nivel 2∗

**Tiempo de lanzamiento: **Acción   **Rango: **Propia   **Duración: **10 minutos   **Concentración: **Sí

Describes o nombras un objeto que te sea familiar. Sientes la dirección hacia ese objeto mientras esté a 1.000 pies o menos de ti. Si el objeto está en movimiento, sabes en qué dirección se mueve.', 1, NULL, NULL, 20, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:022', 'paladin', 'spells', 'Arma Potenciada', 'Bonus Action', 'Nivel 2 · Concentración', 'Nivel 2', 'Tocas un arma no mágica.', '*(Magic Weapon) — Nivel 2∗

**Tiempo de lanzamiento: **Acción adicional   **Rango: **Toque   **Duración: **1 hora   **Concentración: **Sí

Tocas un arma no mágica. Hasta que el conjuro termine, ese arma se convierte en mágica y obtiene un bonificador de +1 a las tiradas de ataque y daño. Con espacio de 4.°: +2. Con espacio de 6.°: +3.', 1, NULL, NULL, 21, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:023', 'paladin', 'spells', 'Neutralizar Veneno', 'Action', 'Nivel 2', 'Nivel 2', 'Neutralizas cualquier veneno que afecte a la criatura que tocas.', '*(Protection from Poison) — Nivel 2∗

**Tiempo de lanzamiento: **Acción   **Rango: **Toque   **Duración: **1 hora   **Concentración: **No

Neutralizas cualquier veneno que afecte a la criatura que tocas. Durante la duración, la criatura tiene ventaja en las TS contra el veneno y resistencia al daño por veneno.', 1, NULL, NULL, 22, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:024', 'paladin', 'spells', 'Círculo de Verdad', 'Action', 'Nivel 2', 'Nivel 2', 'Creas una zona mágica que impide el engaño en una esfera de 15 pies centrada en un punto dentro del rango.', '*(Zone of Truth) — Nivel 2∗

**Tiempo de lanzamiento: **Acción   **Rango: **60 pies   **Duración: **10 minutos   **Concentración: **No

Creas una zona mágica que impide el engaño en una esfera de 15 pies centrada en un punto dentro del rango. Las criaturas que fallen una TS de Carisma no pueden decir mentiras deliberadas. Las criaturas son conscientes del efecto.', 1, NULL, NULL, 23, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:025', 'paladin', 'spells', 'Crear Sustento', 'Action', 'Nivel 3', 'Nivel 3', 'Creas 45 libras de comida y 30 galones de agua en el suelo o en contenedores dentro del rango.', '*(Create Food and Water) — Nivel 3∗

**Tiempo de lanzamiento: **Acción   **Rango: **30 pies   **Duración: **Instantáneo   **Concentración: **No

Creas 45 libras de comida y 30 galones de agua en el suelo o en contenedores dentro del rango. Puede alimentar a 15 humanos o 5 monturas durante 24 horas. La comida es insípida pero nutritiva y se descompone si no se consume en 24 horas.', 1, NULL, NULL, 24, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:026', 'paladin', 'spells', 'Luz Meridiana', 'Action', 'Nivel 3', 'Nivel 3', 'Luz brillante llena una esfera de 60 pies de radio centrada en un punto que elijas.', '*(Daylight) — Nivel 3∗

**Tiempo de lanzamiento: **Acción   **Rango: **60 pies   **Duración: **1 hora   **Concentración: **No

Luz brillante llena una esfera de 60 pies de radio centrada en un punto que elijas. La esfera se extiende por esquinas. Las tinieblas mágicas creadas con un conjuro de nivel inferior no pueden oscurecer el área.', 1, NULL, NULL, 25, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:027', 'paladin', 'spells', 'Disipar Magia', 'Action', 'Nivel 3', 'Nivel 3', 'Elige una criatura, objeto o efecto mágico dentro del rango.', '*(Dispel Magic) — Nivel 3∗

**Tiempo de lanzamiento: **Acción   **Rango: **120 pies   **Duración: **Instantáneo   **Concentración: **No

Elige una criatura, objeto o efecto mágico dentro del rango. Los conjuros de nivel 3 o inferior terminan automáticamente. Para conjuros de mayor nivel, realiza una prueba de característica de lanzamiento (CD 10 + nivel del conjuro).', 1, NULL, NULL, 26, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:028', 'paladin', 'spells', 'Círculo de Contención', 'Passive/Free', 'Nivel 3 · 1 minuto', 'Nivel 3', 'Creas un cilindro de magia de 10 pies de radio y 20 pies de altura centrado en un punto del suelo.', '*(Magic Circle) — Nivel 3∗

**Tiempo de lanzamiento: **1 minuto   **Rango: **10 pies   **Duración: **1 hora   **Concentración: **No

Creas un cilindro de magia de 10 pies de radio y 20 pies de altura centrado en un punto del suelo. Elige celestiales, elementales, feéricos, demonios o muertos vivientes. Las criaturas de ese tipo tienen desventaja en ataques contra objetivos dentro del círculo y no pueden encantar, asustar ni poseer a los del interior.', 1, NULL, NULL, 27, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:029', 'paladin', 'spells', 'Romper Maldición', 'Action', 'Nivel 3', 'Nivel 3', 'Tu toque termina todas las maldiciones que afecten a una criatura u objeto.', '*(Remove Curse) — Nivel 3∗

**Tiempo de lanzamiento: **Acción   **Rango: **Toque   **Duración: **Instantáneo   **Concentración: **No

Tu toque termina todas las maldiciones que afecten a una criatura u objeto. Si el objeto es un objeto mágico maldito, la maldición se elimina y la criatura puede soltar el objeto.', 1, NULL, NULL, 28, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:030', 'paladin', 'spells', 'Resurrección de Urgencia', 'Action', 'Nivel 3', 'Nivel 3', 'Devuelves a la vida a una criatura que lleve muerta menos de 1 minuto.', '*(Revivify) — Nivel 3∗

**Tiempo de lanzamiento: **Acción   **Rango: **Toque   **Duración: **Instantáneo   **Concentración: **No

Devuelves a la vida a una criatura que lleve muerta menos de 1 minuto. La criatura vuelve con 1 PG. Este conjuro no puede restaurar a una criatura que haya muerto de vejez.', 1, NULL, NULL, 29, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:031', 'paladin', 'spells', 'Manto del Espíritu', 'Bonus Action', 'Nivel 3 · Concentración', 'Nivel 3', 'Evocas espíritus que te rodean.', '*(Spirit Shroud) — Nivel 3∗

**Tiempo de lanzamiento: **Acción adicional   **Rango: **Propia   **Duración: **1 minuto   **Concentración: **Sí

Evocas espíritus que te rodean. Hasta que termine, cada vez que ataques, el primero que impacte inflige 1d8 de daño adicional (frío, necrótico o radiante, a tu elección). Las criaturas a 10 pies tienen reducida su velocidad en 10 pies. Con espacio superior: +1d8 por cada 2 niveles por encima del 3.°', 1, NULL, NULL, 30, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:032', 'paladin', 'spells', 'Destierro Menor', 'Action', 'Nivel 3 · Concentración', 'Nivel 3', 'Presentas tu símbolo de poder y designas a una criatura que puedas ver dentro del rango.', '*(Abjure Enemy) — Nivel 3∗

**Tiempo de lanzamiento: **Acción   **Rango: **60 pies   **Duración: **1 minuto   **Concentración: **Sí

Presentas tu símbolo de poder y designas a una criatura que puedas ver dentro del rango. Debe superar una TS de Sabiduría o quedar asustada y su velocidad reducida a 0. Las aberraciones, los demonios, los muertos vivientes y los elementales tienen desventaja en la tirada. Si recibe daño, puede repetir la TS.', 1, NULL, NULL, 31, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:033', 'paladin', 'spells', 'Destierro Dimensional', 'Action', 'Nivel 4 · Concentración', 'Nivel 4', 'Intentas enviar a una criatura que puedas ver a otro plano de existencia.', '*(Banishment) — Nivel 4∗

**Tiempo de lanzamiento: **Acción   **Rango: **60 pies   **Duración: **1 minuto   **Concentración: **Sí

Intentas enviar a una criatura que puedas ver a otro plano de existencia. Debe superar una TS de Carisma. Si falla, es desterrada. Si es nativa de otro plano, desaparece permanentemente. Si es nativa de este plano, regresa al final del conjuro. Con espacio superior: una criatura adicional por nivel por encima del 4.°', 1, NULL, NULL, 32, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:034', 'paladin', 'spells', 'Escudo ante la Muerte', 'Action', 'Nivel 4', 'Nivel 4', 'Tocas a una criatura y la proteges contra la muerte.', '*(Death Ward) — Nivel 4∗

**Tiempo de lanzamiento: **Acción   **Rango: **Toque   **Duración: **8 horas   **Concentración: **No

Tocas a una criatura y la proteges contra la muerte. La primera vez que sus PG caigan a 0 como resultado de recibir daño, sus PG pasan a 1 en su lugar. Si el efecto causaría la muerte inmediata sin reducir los PG a 0, ese efecto es anulado.', 1, NULL, NULL, 33, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:035', 'paladin', 'spells', 'Localizar Criatura', 'Action', 'Nivel 4 · Concentración', 'Nivel 4', 'Describes o nombras a una criatura familiar.', '*(Locate Creature) — Nivel 4∗

**Tiempo de lanzamiento: **Acción   **Rango: **Propia   **Duración: **1 hora   **Concentración: **Sí

Describes o nombras a una criatura familiar. Sientes la dirección hacia esa criatura mientras esté a 1.000 pies o menos. El conjuro es bloqueado por agua corriente de más de 10 pies de anchura.', 1, NULL, NULL, 34, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:036', 'paladin', 'spells', 'Aura de Vida', 'Action', 'Nivel 4 · Concentración', 'Nivel 4', 'Un aura de energía vital irradia de ti en 30 pies.', '*(Aura of Life) — Nivel 4∗

**Tiempo de lanzamiento: **Acción   **Rango: **Propia (30 pies)   **Duración: **10 minutos   **Concentración: **Sí

Un aura de energía vital irradia de ti en 30 pies. Tú y las criaturas amistosas dentro del aura tenéis resistencia al daño necrótico y vuestros PG máximos no pueden reducirse. Además, una criatura amistosa inconsciente dentro del aura recupera 1 PG al inicio de cada uno de tus turnos.', 1, NULL, NULL, 35, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:037', 'paladin', 'spells', 'Aura de Pureza', 'Action', 'Nivel 4 · Concentración', 'Nivel 4', 'Un aura de pureza emana de ti en 30 pies.', '*(Aura of Purity) — Nivel 4∗

**Tiempo de lanzamiento: **Acción   **Rango: **Propia (30 pies)   **Duración: **10 minutos   **Concentración: **Sí

Un aura de pureza emana de ti en 30 pies. Tú y las criaturas amistosas dentro del área no podéis ser envenenados y tenéis resistencia al daño por veneno. Además, tenéis ventaja en las TS contra las siguientes condiciones: cegado, encantado, ensordecido, asustado, paralizado, envenenado y aturdido.', 1, NULL, NULL, 36, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:038', 'paladin', 'spells', 'Castigo Desterrador', 'Bonus Action', 'Nivel 4 · Concentración', 'Nivel 4', 'La próxima vez que impactes con un arma, inflige 5d10 de daño de fuerza adicional.', '*(Banishing Smite) — Nivel 4∗

**Tiempo de lanzamiento: **Acción adicional   **Rango: **Propia   **Duración: **1 minuto   **Concentración: **Sí

La próxima vez que impactes con un arma, inflige 5d10 de daño de fuerza adicional. Si con este ataque los PG del objetivo se reducen a 50 o menos, es desterrado a un demiplane inofensivo. Al terminar el conjuro, reaparece en su espacio o el más cercano disponible.', 1, NULL, NULL, 37, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:039', 'paladin', 'spells', 'Restauración Mayor', 'Action', 'Nivel 4', 'Nivel 4', 'Canalizas energía positiva hacia una criatura y eliminas uno de los siguientes efectos: una reducción de puntuación de característica, una reducción…', '*(Greater Restoration) — Nivel 4∗

**Tiempo de lanzamiento: **Acción   **Rango: **Toque   **Duración: **Instantáneo   **Concentración: **No

Canalizas energía positiva hacia una criatura y eliminas uno de los siguientes efectos: una reducción de puntuación de característica, una reducción de PG máximos, una condición (encantado, petrificado o maldito), o un nivel de agotamiento.', 1, NULL, NULL, 38, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:040', 'paladin', 'spells', 'Romper el Velo', 'Action', 'Nivel 5 · Concentración', 'Nivel 5', 'Energía dimensional te rodea.', '*(Dispel Evil and Good) — Nivel 5∗

**Tiempo de lanzamiento: **Acción   **Rango: **Propia   **Duración: **1 minuto   **Concentración: **Sí

Energía dimensional te rodea. Las aberraciones, celestiales, elementales, feéricos, demonios y muertos vivientes tienen desventaja en tiradas de ataque contra ti. Puedes terminar el conjuro para desterrar a una de esas criaturas que te golpee (TS de Carisma) o para romper su posesión/encantamiento sobre un aliado que toques.', 1, NULL, NULL, 39, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:041', 'paladin', 'spells', 'Geas Dimensional', 'Passive/Free', 'Nivel 5 · 1 minuto', 'Nivel 5', 'Ordenas a una criatura que ejecute un servicio o que se abstenga de una acción.', '*(Geas) — Nivel 5∗

**Tiempo de lanzamiento: **1 minuto   **Rango: **60 pies   **Duración: **30 días   **Concentración: **No

Ordenas a una criatura que ejecute un servicio o que se abstenga de una acción. Debe superar una TS de Sabiduría. Si falla, recibe 5d10 de daño psíquico cada vez que actúe en contra directa de tu instrucción. La criatura solo puede recibir esto una vez al día.', 1, NULL, NULL, 40, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:042', 'paladin', 'spells', 'Resurrección', 'Passive/Free', 'Nivel 5 · 1 hora', 'Nivel 5', 'Devuelves a la vida a una criatura muerta que lleve muerta no más de 10 días, siempre que su alma esté libre y dispuesta.', '*(Raise Dead) — Nivel 5∗

**Tiempo de lanzamiento: **1 hora   **Rango: **Toque   **Duración: **Instantáneo   **Concentración: **No

Devuelves a la vida a una criatura muerta que lleve muerta no más de 10 días, siempre que su alma esté libre y dispuesta. La criatura regresa con 1 PG. Penalización de resurrección: -4 a tiradas de ataque, TS y pruebas. Se reduce en 1 por cada descanso prolongado (4 descansos para recuperarse).', 1, NULL, NULL, 41, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:043', 'paladin', 'spells', 'Aura de Valentía', 'Action', 'Nivel 5', 'Nivel 5', 'Tú y las criaturas amistosas a 10 pies de ti no podéis quedar asustados mientras estéis conscientes.', '*(Aura of Courage) — Nivel 5∗

**Tiempo de lanzamiento: **Acción   **Rango: **Propia (10 pies)   **Duración: **Permanente (activa)   **Concentración: **No

Tú y las criaturas amistosas a 10 pies de ti no podéis quedar asustados mientras estéis conscientes. A nivel 18, el radio aumenta a 30 pies.', 1, NULL, NULL, 42, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:044', 'paladin', 'spells', 'Castigo Cegador', 'Bonus Action', 'Nivel 5 · Concentración', 'Nivel 5', 'La próxima vez que impactes con un arma, el objetivo recibe 3d8 de daño radiante adicional y debe superar una TS de Constitución o quedar cegado.', '*(Blinding Smite) — Nivel 5∗

**Tiempo de lanzamiento: **Acción adicional   **Rango: **Propia   **Duración: **1 minuto   **Concentración: **Sí

La próxima vez que impactes con un arma, el objetivo recibe 3d8 de daño radiante adicional y debe superar una TS de Constitución o quedar cegado. Al inicio de cada uno de sus turnos puede repetir la TS para terminar el efecto.', 1, NULL, NULL, 43, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:045', 'paladin', 'spells', 'Destruir no Muertos', 'Action', 'Nivel 5', 'Nivel 5', 'Golpeas el suelo liberando una onda de energía.', '*(Destructive Wave) — Nivel 5∗

**Tiempo de lanzamiento: **Acción   **Rango: **Propia (30 pies)   **Duración: **Instantáneo   **Concentración: **No

Golpeas el suelo liberando una onda de energía. Cada criatura a 30 pies debe superar una TS de Constitución o recibir 5d6 de daño de trueno y 5d6 de daño adicional (radiante o necrótico, a tu elección) y quedar tumbada. Con éxito, la mitad del daño y no queda tumbada.', 1, NULL, NULL, 44, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('paladin:spells:046', 'paladin', 'spells', 'Viaje entre Planos', 'Action', 'Nivel 5', 'Nivel 5', 'Puedes transportarte a ti mismo y a hasta ocho aliados voluntarios a un plano de existencia diferente.', '*(Plane Shift) — Nivel 5∗

**Tiempo de lanzamiento: **Acción   **Rango: **Toque   **Duración: **Instantáneo   **Concentración: **No

Puedes transportarte a ti mismo y a hasta ocho aliados voluntarios a un plano de existencia diferente. Alternativamente, puedes usar este conjuro como ataque: una criatura que falle una TS de Carisma es desterrada a un plano aleatorio.', 1, NULL, NULL, 45, 1735689600000);

-- Lilahue Ankara (brujo)
INSERT INTO characters (id, character_name, player_name, class_name, short_class, theme_color, level, spell_levels_json, updated_at) VALUES ('brujo', 'Lilahue Ankara', '', 'Brujo — Patrón Gaea', 'Brujo · Hijo de Gaea', '#3fae6a', 1, '[1,1,2,2,3,3,4,4,5,5,6,6,7,7,8,8,9,9,9,9]', 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('brujo:espacios', 'brujo', 'Espacios de conjuro de pacto (ajustar al nivel)', 1, 2, 'Descanso corto', 1, '[1,2,2,2,2,2,2,2,2,2,3,3,3,3,3,3,4,4,4,4]', 0, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('brujo:aspecto', 'brujo', 'Aspecto Aterrador', 1, 1, 'Descanso corto', 1, NULL, 1, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('brujo:escape', 'brujo', 'Escape Brumoso', 1, 1, 'Descanso corto', 6, NULL, 2, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('brujo:pacto', 'brujo', 'Don del Pacto (Árbol / Núcleo)', 1, 1, 'Descanso corto', 3, NULL, 3, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('brujo:castigo', 'brujo', 'Castigo Extraterrenal', 1, 1, 'Descanso largo', 14, NULL, 4, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('brujo:arcanum', 'brujo', 'Arcanum Místico (uno por nivel de conjuro 6-9)', 0, 1, 'Descanso largo', 11, '[0,0,0,0,0,0,0,0,0,0,1,1,2,2,3,3,4,4,4,4]', 5, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('brujo:maestro', 'brujo', 'Maestro Arcano', 1, 1, 'Descanso largo', 20, NULL, 6, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('brujo:inv6082', 'brujo', 'Escultor de Carne (invocación)', 1, 1, 'Descanso largo', 1, NULL, 7, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('brujo:inv8528', 'brujo', 'Señal de Mal Agüero (invocación)', 1, 1, 'Descanso largo', 1, NULL, 8, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('brujo:inv5870', 'brujo', 'Sirvientes del Caos (invocación)', 1, 1, 'Descanso largo', 1, NULL, 9, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('brujo:inv5216', 'brujo', 'Sumir la Mente (invocación)', 1, 1, 'Descanso largo', 1, NULL, 10, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('brujo:inv5686', 'brujo', 'Susurros Encantadores (invocación)', 1, 1, 'Descanso largo', 1, NULL, 11, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:001', 'brujo', 'abilities', 'Puntos de Golpe', 'Passive/Free', '', 'Información', 'Dado de Golpe: 1d8 por nivel de brujo.', '• **Dado de Golpe: **1d8 por nivel de brujo.

• **Puntos de Golpe en primer nivel: **8 + tu modificador de Constitución.

• **Puntos de Golpe a niveles superiores: **1d8 (o 5) + tu modificador de Constitución por cada nivel de brujo después del primer nivel.', 1, NULL, NULL, 0, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:002', 'brujo', 'abilities', 'Competencias', 'Passive/Free', '', 'Información', 'Armadura: armadura ligera.', '• **Armadura: **armadura ligera.

• **Armas: **todas las armas simples.

• **Herramientas: **ninguna.

• **Tiradas de Salvación: **Sabiduría, Carisma.

• **Habilidades: **escoge dos entre Arcano, Engañar, Historia, Intimidación, Investigación, Naturaleza y Religión.', 1, NULL, NULL, 1, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:003', 'brujo', 'abilities', 'Patrón de Otro Mundo — Gaea', 'Passive/Free', '', 'Utilidad', 'Al comenzar el nivel 1, has sido obligado a firmar un pacto con la tierra misma: Gaea, la Diosa Primordial de la vida y el equilibrio planetario.', 'Al comenzar el nivel 1, has sido obligado a firmar un pacto con la tierra misma: **Gaea**, la Diosa Primordial de la vida y el equilibrio planetario. Gaea no da órdenes: **despierta**. Te convierte en un conducto viviente de la voluntad del planeta, canalizando ecosistemas antiguos, placas tectónicas y la energía vital del mundo. Este patrón te proporciona rasgos en el nivel 1 y nuevamente en los niveles 6, 10 y 14.', 1, NULL, NULL, 2, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:004', 'brujo', 'abilities', 'Característica para el Lanzamiento de Conjuros', 'Passive/Free', '', 'Información', 'El Carisma es tu característica para lanzar conjuros de brujo.', 'El **Carisma** es tu característica para lanzar conjuros de brujo. La usas cuando un conjuro hace referencia a ella, cuando determinas la CD para las tiradas de salvación de tus conjuros, y cuando realizas una tirada de ataque con un conjuro.

• **CD de Salvación: **8 + tu bonificador de competencia + tu modificador de Carisma.

• **Bonificador de ataque con conjuro: **tu bonificador de competencia + tu modificador de Carisma.', 1, NULL, NULL, 3, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:005', 'brujo', 'abilities', 'Personificación de la Vida (Nivel 1)', 'Passive/Free', '', 'Utilidad', 'Siempre que entres en combate, inflijas daño o sufras daño, te transformas inmediatamente en una zarigüeya humanoide durante 5 minutos o hasta que…', 'Siempre que entres en combate, inflijas daño o sufras daño, te transformas inmediatamente en una **zarigüeya humanoide** durante 5 minutos o hasta que termine el combate.

Mientras estás transformado:

• Se te dificulta hablar con naturalidad.

• Eres inmune a ser encantado o hechizado.

• Cuando una criatura intenta encantarte o hechizarte, puedes usar tu reacción para devolverle el hechizo. La criatura debe superar una TS de Sabiduría (tu CD de conjuros) o queda encantada por ti durante 1 minuto o hasta recibir daño.

• Siempre que debas hacer una TS contra ser asustado, la realizas con **desventaja**, y el miedo tiene el doble de efecto sobre ti.', 1, NULL, NULL, 4, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:006', 'brujo', 'abilities', 'Olfato Agudo', 'Passive/Free', '', 'Utilidad', 'Tienes ventaja en las pruebas de Sabiduría (Percepción) basadas en el olfato.', 'Tienes ventaja en las pruebas de Sabiduría (Percepción) basadas en el olfato.', 1, NULL, NULL, 5, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:007', 'brujo', 'abilities', 'Tácticas de Manada', 'Passive/Free', '', 'Daño', 'Tienes ventaja en una tirada de ataque contra una criatura si al menos uno de tus aliados está a 5 pies de ella y no está incapacitado.', 'Tienes ventaja en una tirada de ataque contra una criatura si al menos uno de tus aliados está a 5 pies de ella y no está incapacitado.', 1, NULL, NULL, 6, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:008', 'brujo', 'abilities', 'Aspecto Aterrador', 'Action', '1/descanso corto', 'Control', 'Como acción, fuerzas a cada criatura en un cubo de 10 pies centrado en ti a realizar una TS de Sabiduría (tu CD de conjuros).', 'Como acción, fuerzas a cada criatura en un cubo de 10 pies centrado en ti a realizar una TS de Sabiduría (tu CD de conjuros). Las que fallen quedan asustadas por ti hasta el final de tu siguiente turno. Una vez usado, no puedes volver a usarlo hasta completar un descanso corto o prolongado.', 1, '[["aspecto",1]]', NULL, 7, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:009', 'brujo', 'abilities', 'Mordisco (Nivel 1)', 'Action', '', 'Daño', 'tu bonificador de ataque con conjuro para impactar, alcance 5 pies, un objetivo.', 'Ataque de arma cuerpo a cuerpo: tu bonificador de ataque con conjuro para impactar, alcance 5 pies, un objetivo. **Impacto: **1d4 + tu modificador de Carisma de daño perforante.

Si el objetivo es una criatura, debe superar una TS de Constitución (tu CD de conjuros) o queda **envenenado** con el **Veneno de Gaea**. El veneno evoluciona según el número de veces que el objetivo haya fallado esta TS durante el combate actual:

• **1.ª vez (Inoculado): **el objetivo está envenenado. Tiene desventaja en tiradas de ataque y pruebas de característica.

• **2.ª vez (Arraigado): **además, no puede recuperar PG por medios no mágicos. Su PG máximo disminuye en 1d6 al inicio de cada uno de sus turnos.

• **3.ª vez o más (Saturado): **además, queda **paralizado** hasta el final de su siguiente turno cada vez que falla la TS. El DM puede determinar que criaturas de tamaño Enorme o mayor son inmunes a la parálisis.

La TS para resistir el avance del veneno se realiza al inicio de cada turno del objetivo. En caso de éxito, el estado del veneno no avanza ese turno pero no retrocede. El veneno desaparece si el objetivo completa un descanso corto o prolongado.

*A partir del nivel 10, puedes usar Mordisco como acción adicional (ver Escudo de Pensamientos).*', 1, NULL, NULL, 8, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:010', 'brujo', 'abilities', 'Escape Brumoso (Nivel 6)', 'Reaction', '1/descanso corto', 'Daño', 'Cuando recibes daño, puedes usar tu reacción para volverte invisible y teletransportarte hasta 60 pies a un espacio desocupado que puedas ver.', 'Cuando recibes daño, puedes usar tu reacción para volverte invisible y teletransportarte hasta **60 pies** a un espacio desocupado que puedas ver. Permaneces invisible hasta el comienzo de tu siguiente turno o hasta que ataques o lances un conjuro. Una vez usado, no puedes volver a usarlo hasta completar un descanso corto o prolongado.', 6, '[["escape",1]]', NULL, 9, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:011', 'brujo', 'abilities', 'Escudo de Pensamientos (Nivel 10)', 'Passive/Free', '', 'Daño', 'Tus pensamientos no pueden ser leídos mediante telepatía u otros medios, a menos que lo permitas.', '• Tus pensamientos no pueden ser leídos mediante telepatía u otros medios, a menos que lo permitas.

• Ganas resistencia al daño psíquico.

• Siempre que una criatura te haga daño psíquico, recibe la misma cantidad de daño.

Además, ahora puedes usar **Mordisco como acción adicional**.', 10, NULL, NULL, 10, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:012', 'brujo', 'abilities', 'Castigo Extraterrenal (Nivel 14)', 'Passive/Free', '', 'Daño', 'Cuando golpeas a una criatura con un ataque, puedes transportar inmediatamente al objetivo a través de los planos inferiores.', 'Cuando golpeas a una criatura con un ataque, puedes transportar inmediatamente al objetivo a través de los planos inferiores. Al final de tu siguiente turno, la criatura reaparece en el espacio que ocupaba o en el espacio desocupado más cercano. Si el objetivo no es un diablo, recibe **10d10 de daño psíquico**. Una vez usado, no puedes volver a usarlo hasta completar un descanso prolongado.', 14, '[["castigo",1]]', NULL, 11, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:013', 'brujo', 'abilities', 'Invocaciones Sobrenaturales (Nivel 2)', 'Passive/Free', '', 'Información', 'A partir del nivel 2 ganas dos invocaciones sobrenaturales de tu elección.', 'A partir del nivel 2 ganas dos invocaciones sobrenaturales de tu elección. Al subir de nivel, puedes reemplazar una invocación conocida por otra que puedas aprender.', 2, NULL, NULL, 12, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:014', 'brujo', 'abilities', 'Don del Pacto (Nivel 3)', 'Passive/Free', '', 'Información', 'A partir del nivel 3, tu Patrón de Otro Mundo te recompensa con un don.', 'A partir del nivel 3, tu Patrón de Otro Mundo te recompensa con un don. Elige uno de los siguientes:', 3, NULL, NULL, 13, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:015', 'brujo', 'abilities', 'Pacto de la Cadena', 'Passive/Free', '', 'Utilidad', 'Aprendes el conjuro encontrar familiar, que puedes lanzar como ritual.', 'Aprendes el conjuro *encontrar familiar*, que puedes lanzar como ritual. Puedes elegir una de las siguientes formas especiales para tu familiar: Serpiente voladora, Halcón de piedra, Jaguar de hielo, Lobo de fuego o Criatura de lianas. Cuando realizas la acción de Atacar, puedes sustituir uno de tus ataques para permitir que tu familiar haga uno de los suyos.', 1, NULL, NULL, 14, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:016', 'brujo', 'abilities', 'Pacto del Núcleo', 'Bonus Action', '1/descanso corto', 'Curación', 'Como acción adicional, puedes curarte 1d10 + tu modificador de Carisma + tu nivel de brujo PG, o curar a un aliado que puedas ver a 60 pies por la…', 'Como acción adicional, puedes curarte **1d10 + tu modificador de Carisma + tu nivel de brujo** PG, o curar a un aliado que puedas ver a 60 pies por la mitad de esa cantidad. Debes completar un descanso corto o prolongado para volver a usar esta curación.

Además, una vez por combate, cuando te cures por un medio externo, recibes la mitad de esa curación como PG temporales adicionales.', 1, '[["pacto",1]]', NULL, 15, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:017', 'brujo', 'abilities', 'Pacto del Árbol Eterno', 'Action', '1/descanso corto', 'Control', 'Puedes extender tus brazos e invocar las raíces de Gaea para envolver a un enemigo que puedas ver a 30 pies.', 'Puedes extender tus brazos e invocar las raíces de Gaea para envolver a un enemigo que puedas ver a **30 pies**. El objetivo debe superar una TS de Sabiduría (tu CD de conjuros) o queda atrapado en un **capullo de raíces** durante **1 a 3 turnos** (tú eliges al activarlo).

Mientras está atrapado en el capullo:

• El objetivo queda **restringido**: su velocidad se reduce a 0 y tiene desventaja en las tiradas de ataque.

• El objetivo tiene **resistencia a todo daño** mientras el capullo permanezca intacto, ya que las raíces lo envuelven y absorben parte del impacto.

• El objetivo puede intentar liberarse gastando toda su acción y superando una TS de Fuerza (tu CD de conjuros). Si lo consigue, el capullo se rompe y el efecto termina.

Al terminar el capullo (por duración o por liberación forzada):

• El objetivo pierde la mitad de su velocidad de movimiento hasta el final del combate.

• Tienes **ventaja en las tiradas de ataque** contra él hasta el final de tu siguiente turno.

Si el objetivo supera la TS inicial, puedes volver a usar este rasgo en tu siguiente turno contra el mismo objetivo, pero la CD se reduce en 1 por cada intento consecutivo fallido contra la misma criatura. Debes completar un descanso corto o prolongado para volver a usar este rasgo.

*Nota de diseño: el capullo saca temporalmente a un enemigo del combate activo sin hacerlo intocable por completo. Un aliado puede decidir atacarlo (aprovechando su desventaja y resistencia) o ignorarlo mientras dura. La resistencia al daño incentiva a no desperdiciar recursos en él mientras esté atrapado, creando decisiones tácticas reales.*', 1, '[["pacto",1]]', NULL, 16, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:018', 'brujo', 'abilities', 'Mejora de Puntuación de Característica', 'Passive/Free', '', 'Información', 'Niveles 4, 8, 12, 16 y 19.', 'Niveles 4, 8, 12, 16 y 19. Puedes aumentar una puntuación de característica en 2 puntos, o dos puntuaciones en 1 punto cada una. No puedes superar 20.', 1, NULL, NULL, 17, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:019', 'brujo', 'abilities', 'Arcanum Místico (Nivel 11)', 'Passive/Free', '1/descanso prolongado', 'Utilidad', 'Eliges un conjuro de nivel 6 de la lista del brujo como arcanum.', 'Eliges un conjuro de nivel 6 de la lista del brujo como arcanum. Puedes lanzarlo una vez sin gastar espacio de conjuro. Recuperas su uso tras un descanso prolongado. Obtienes conjuros adicionales: nivel 7 al nivel 13, nivel 8 al nivel 15, nivel 9 al nivel 17. Recuperas todos los usos del Arcanum Místico tras un descanso prolongado.', 11, '[["arcanum",1]]', NULL, 18, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:020', 'brujo', 'abilities', 'Maestro Arcano (Nivel 20)', 'Passive/Free', '1 minuto · 1/descanso prolongado', 'Utilidad', 'Puedes pasar un minuto rogando a tu patrón para recuperar todos los espacios de conjuro de Magia de Pacto gastados.', 'Puedes pasar un minuto rogando a tu patrón para recuperar todos los espacios de conjuro de Magia de Pacto gastados. Una vez usado, debes completar un descanso prolongado antes de volver a hacerlo.', 20, '[["maestro",1]]', NULL, 19, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:021', 'brujo', 'abilities', 'Armadura de Sombras', 'Passive/Free', 'A voluntad', 'Invocación', 'Puedes lanzar armadura de mago sobre ti mismo a voluntad, sin gastar espacio de conjuro, como acción adicional.', 'Puedes lanzar *armadura de mago* sobre ti mismo a voluntad, sin gastar espacio de conjuro, como acción adicional.', 1, NULL, NULL, 20, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:022', 'brujo', 'abilities', 'Pulso del Mundo', 'Passive/Free', '', 'Invocación', 'Puedes detectar peligros, violencia o desequilibrios cercanos mediante vibraciones del suelo.', 'Puedes detectar peligros, violencia o desequilibrios cercanos mediante vibraciones del suelo.', 1, NULL, NULL, 21, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:023', 'brujo', 'abilities', 'Cadenas de Secuoya Gigante', 'Passive/Free', '', 'Invocación', 'Prerrequisito: nivel 15, Pacto del Árbol Eterno.', '*Prerrequisito: nivel 15, Pacto del Árbol Eterno.*

Puedes usar el Pacto del Árbol Eterno contra un segundo objetivo simultáneamente. Si alguno de estos objetivos es un diablo, un celestial o un elemental, recibes su velocidad de movimiento reducida como velocidad adicional hasta el final del combate.', 15, NULL, NULL, 22, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:024', 'brujo', 'abilities', 'Chupavidas', 'Passive/Free', '', 'Invocación', 'Prerrequisito: nivel 12, Pacto del Núcleo.', '*Prerrequisito: nivel 12, Pacto del Núcleo.*

Cuando te curas con la habilidad del Pacto del Núcleo, todas las criaturas hostiles en un radio de 10 pies reciben daño necrótico igual a tu modificador de Carisma (mínimo 1).', 12, NULL, NULL, 23, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:025', 'brujo', 'abilities', 'Escultor de Carne', 'Passive/Free', 'Espacio de conjuro · 1/descanso prolongado', 'Invocación', 'Prerrequisito: nivel 7.', '*Prerrequisito: nivel 7.*

Puedes lanzar *polimorfar* una vez usando un espacio de conjuro de brujo. No puedes volver a hacerlo hasta completar un descanso prolongado.', 7, '[["inv6082",1]]', NULL, 24, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:026', 'brujo', 'abilities', 'Respiración Primordial', 'Passive/Free', '', 'Invocación', 'Puedes respirar en aire tóxico, bajo el agua o en zonas sin oxígeno durante hasta 10 minutos seguidos.', 'Puedes respirar en aire tóxico, bajo el agua o en zonas sin oxígeno durante hasta 10 minutos seguidos.', 1, NULL, NULL, 25, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:027', 'brujo', 'abilities', 'Alma Sedienta', 'Passive/Free', '', 'Invocación', 'Prerrequisito: nivel 5, Pacto del Núcleo.', '*Prerrequisito: nivel 5, Pacto del Núcleo.*

Cuando usas la curación del Pacto del Núcleo en un aliado, puedes duplicar la cantidad curada. Alternativamente, puedes curar a dos aliados diferentes por el valor base (sin duplicar).', 5, NULL, NULL, 26, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:028', 'brujo', 'abilities', 'Ausencia Familiar', 'Passive/Free', '', 'Invocación', 'Prerrequisito: Pacto de la Cadena.', '*Prerrequisito: Pacto de la Cadena.*

Puedes invocar a tu familiar como acción o acción adicional consumiendo un espacio de conjuro. Tu familiar así invocado siempre ataca con ventaja y, si recibiría daño letal, evita la muerte una vez por combate quedando a 1 PG.', 1, NULL, NULL, 27, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:029', 'brujo', 'abilities', 'Estallido Agonizante', 'Passive/Free', '', 'Invocación', 'Prerrequisito: el truco Estallido Arcano.', '*Prerrequisito: el truco Estallido Arcano.*

Cuando lanzas Estallido Arcano, añades tu modificador de Carisma al daño en cada impacto.', 1, NULL, NULL, 28, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:030', 'brujo', 'abilities', 'Estallido Repulsor', 'Passive/Free', '', 'Invocación', 'Prerrequisito: el truco Estallido Arcano.', '*Prerrequisito: el truco Estallido Arcano.*

Cuando golpeas a una criatura con tu Estallido Arcano, puedes empujarla 10 pies lejos de ti en línea recta.', 1, NULL, NULL, 29, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:031', 'brujo', 'abilities', 'Lengua de las Bestias', 'Passive/Free', 'A voluntad', 'Invocación', 'Puedes lanzar hablar con los animales a voluntad, sin gastar espacio de conjuro.', 'Puedes lanzar *hablar con los animales* a voluntad, sin gastar espacio de conjuro.', 1, NULL, NULL, 30, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:032', 'brujo', 'abilities', 'Maestro de Innumerables Formas', 'Passive/Free', 'A voluntad', 'Invocación', 'Prerrequisito: nivel 15.', '*Prerrequisito: nivel 15.*

Puedes lanzar *alterar el propio aspecto* a voluntad, sin gastar espacio de conjuro.', 15, NULL, NULL, 31, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:033', 'brujo', 'abilities', 'Máscara de Muchos Rostros', 'Passive/Free', 'A voluntad', 'Invocación', 'Puedes lanzar disfrazarse a voluntad, sin gastar espacio de conjuro.', 'Puedes lanzar *disfrazarse* a voluntad, sin gastar espacio de conjuro.', 1, NULL, NULL, 32, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:034', 'brujo', 'abilities', 'Ojos del Guardián de las Runas', 'Passive/Free', '', 'Invocación', 'Puedes leer todas las escrituras, independientemente del idioma o sistema de escritura.', 'Puedes leer todas las escrituras, independientemente del idioma o sistema de escritura.', 1, NULL, NULL, 33, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:035', 'brujo', 'abilities', 'Paso Ascendente', 'Passive/Free', 'A voluntad', 'Invocación', 'Prerrequisito: nivel 9.', '*Prerrequisito: nivel 9.*

Puedes lanzar *levitar* sobre ti mismo a voluntad, sin gastar espacio de conjuro.', 9, NULL, NULL, 34, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:036', 'brujo', 'abilities', 'Salto de Otro Mundo', 'Passive/Free', 'A voluntad', 'Invocación', 'Prerrequisito: nivel 9.', '*Prerrequisito: nivel 9.*

Puedes lanzar *salto* sobre ti mismo a voluntad, sin gastar espacio de conjuro.', 9, NULL, NULL, 35, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:037', 'brujo', 'abilities', 'Señal de Mal Agüero', 'Passive/Free', 'Espacio de conjuro · 1/descanso prolongado', 'Invocación', 'Prerrequisito: nivel 5.', '*Prerrequisito: nivel 5.*

Puedes lanzar *maldición* una vez usando un espacio de conjuro de brujo. No puedes volver a hacerlo hasta completar un descanso prolongado.', 5, '[["inv8528",1]]', NULL, 36, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:038', 'brujo', 'abilities', 'Sirvientes del Caos', 'Passive/Free', 'Espacio de conjuro · 1/descanso prolongado', 'Invocación', 'Prerrequisito: nivel 9.', '*Prerrequisito: nivel 9.*

Puedes lanzar *invocar elemental* una vez usando un espacio de conjuro de brujo. No puedes volver a hacerlo hasta completar un descanso prolongado.', 9, '[["inv5870",1]]', NULL, 37, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:039', 'brujo', 'abilities', 'Sumir la Mente', 'Passive/Free', 'Espacio de conjuro · 1/descanso prolongado', 'Invocación', 'Prerrequisito: nivel 5.', '*Prerrequisito: nivel 5.*

Puedes lanzar *ralentizar* una vez usando un espacio de conjuro de brujo. No puedes volver a hacerlo hasta completar un descanso prolongado.', 5, '[["inv5216",1]]', NULL, 38, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:040', 'brujo', 'abilities', 'Susurros de la Tumba', 'Passive/Free', 'A voluntad', 'Invocación', 'Prerrequisito: nivel 9.', '*Prerrequisito: nivel 9.*

Puedes lanzar *hablar con los muertos* a voluntad, sin gastar espacio de conjuro.', 9, NULL, NULL, 39, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:041', 'brujo', 'abilities', 'Susurros Encantadores', 'Passive/Free', 'Espacio de conjuro · 1/descanso prolongado', 'Invocación', 'Prerrequisito: nivel 7.', '*Prerrequisito: nivel 7.*

Puedes lanzar *compulsión* una vez usando un espacio de conjuro de brujo. No puedes volver a hacerlo hasta completar un descanso prolongado.', 7, '[["inv5686",1]]', NULL, 40, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:042', 'brujo', 'abilities', 'Vigor Diabólico', 'Passive/Free', 'A voluntad', 'Invocación', 'Puedes lanzar vida falsa sobre ti mismo a voluntad como conjuro de nivel 1, sin gastar espacio de conjuro.', 'Puedes lanzar *vida falsa* sobre ti mismo a voluntad como conjuro de nivel 1, sin gastar espacio de conjuro.', 1, NULL, NULL, 41, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:043', 'brujo', 'abilities', 'Visión de Reinos Distantes', 'Passive/Free', 'A voluntad', 'Invocación', 'Prerrequisito: nivel 15.', '*Prerrequisito: nivel 15.*

Puedes lanzar *ojo arcano* a voluntad, sin gastar espacio de conjuro.', 15, NULL, NULL, 42, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:044', 'brujo', 'abilities', 'Vista Arcana', 'Passive/Free', 'A voluntad', 'Invocación', 'Puedes lanzar detectar magia a voluntad, sin gastar espacio de conjuro.', 'Puedes lanzar *detectar magia* a voluntad, sin gastar espacio de conjuro.', 1, NULL, NULL, 43, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:045', 'brujo', 'abilities', 'Vista de Bruja', 'Passive/Free', '', 'Invocación', 'Prerrequisito: nivel 15.', '*Prerrequisito: nivel 15.*

Puedes ver la verdadera forma de cualquier cambiaformas o criatura disfrazada mediante magia de ilusión o transmutación, siempre que esté en tu línea de visión y a 30 pies o menos de ti.', 15, NULL, NULL, 44, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:abilities:046', 'brujo', 'abilities', 'Voz del Amo de la Cadena', 'Passive/Free', '', 'Invocación', 'Prerrequisito: Pacto de la Cadena.', '*Prerrequisito: Pacto de la Cadena.*

Puedes comunicarte telepáticamente con tu familiar y percibir a través de sus sentidos mientras estéis en el mismo plano. Además, puedes hablar a través de él con tu propia voz, incluso si tu familiar es incapaz de hablar.', 1, NULL, NULL, 45, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:001', 'brujo', 'spells', 'Información general', 'Passive/Free', '', 'Información', 'Este compendio recoge todos los conjuros disponibles para el Brujo Hijo de Gaea, incluyendo trucos (cantrips) y conjuros de nivel 1 a 9 disponibles a…', 'Este compendio recoge todos los conjuros disponibles para el Brujo Hijo de Gaea, incluyendo trucos (cantrips) y conjuros de nivel 1 a 9 disponibles a través del Arcanum Místico. Los nombres originales del Sistema de Referencia de D&D 5e aparecen entre paréntesis como referencia. Los componentes materiales no aplican en esta campaña.

**Característica de lanzamiento: **Carisma

**CD de Salvación: **8 + bonificador de competencia + modificador de Carisma

**Bonificador de ataque: **bonificador de competencia + modificador de Carisma

**Espacios de conjuro: **todos del mismo nivel, se recuperan tras descanso corto o prolongado.

**Arcanum Místico: **conjuros de nivel 6 (nivel 11), 7 (nivel 13), 8 (nivel 15) y 9 (nivel 17), una vez por descanso prolongado sin gastar espacio.', 1, NULL, NULL, 0, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:002', 'brujo', 'spells', 'Encantar', 'Action', 'Nivel 1', 'Nivel 1', 'Intentas encantar a un humanoide que puedas ver dentro del rango.', '*(Charm Person) — Nivel 1∗

**Tiempo: **Acción   **Rango: **30 pies   **Duración: **1 hora   **Concentración: **No   **Escala: **Sí (criaturas adicionales)

Intentas encantar a un humanoide que puedas ver dentro del rango. Debe superar una TS de Sabiduría, con ventaja si tú o tus aliados estáis en combate con él. Si falla, queda encantado por ti hasta que termine el conjuro o le hagas daño. Mientras esté encantado, te considera un conocido amistoso. Al terminar el conjuro, sabe que fue encantado. Con espacio superior: una criatura adicional por nivel por encima del 1.°', 1, NULL, NULL, 1, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:003', 'brujo', 'spells', 'Comprender Lenguas', 'Action', 'Nivel 1', 'Nivel 1', 'Durante la duración, entiendes el significado literal de cualquier idioma hablado que oigas.', '*(Comprehend Languages) — Nivel 1∗

**Tiempo: **Acción   **Rango: **Propia   **Duración: **1 hora   **Concentración: **No   **Escala: **No

Durante la duración, entiendes el significado literal de cualquier idioma hablado que oigas. También entiendes escrituras en cualquier idioma, pero debes tocar la superficie en la que están las palabras. El conjuro tarda aproximadamente 1 minuto en descifrar una página de texto.', 1, NULL, NULL, 2, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:004', 'brujo', 'spells', 'Retirada Veloz', 'Bonus Action', 'Nivel 1 · Concentración', 'Nivel 1', 'Este conjuro te permite moverte a una velocidad increíble.', '*(Expeditious Retreat) — Nivel 1∗

**Tiempo: **Acción adicional   **Rango: **Propia   **Duración: **10 minutos   **Concentración: **Sí   **Escala: **No

Este conjuro te permite moverte a una velocidad increíble. Cuando lanzas este conjuro y como acción adicional en cada uno de tus turnos hasta que el conjuro termine, puedes usar la acción de Correr.', 1, NULL, NULL, 3, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:005', 'brujo', 'spells', 'Represalia de Gaea', 'Reaction', 'Nivel 1', 'Nivel 1', 'Cuando una criatura te daña, la envuelves en energía primordial de la tierra.', '*(Hellish Rebuke) — Nivel 1∗

**Tiempo: **Reacción   **Rango: **60 pies   **Duración: **Instantáneo   **Concentración: **No   **Escala: **Sí (daño adicional)

Cuando una criatura te daña, la envuelves en energía primordial de la tierra. La criatura debe superar una TS de Destreza o recibir 2d10 de daño de fuego, o la mitad si supera la tirada. Con espacio superior: +1d10 por nivel por encima del 1.°', 1, NULL, NULL, 4, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:006', 'brujo', 'spells', 'Escritura Oculta', 'Passive/Free', 'Nivel 1 · 1 minuto', 'Nivel 1', 'Escribes en papel u otro material escribible y lo imbuyes con una poderosa ilusión que dura la duración.', '*(Illusory Script) — Nivel 1∗

**Tiempo: **1 minuto   **Rango: **Toque   **Duración: **10 días   **Concentración: **No   **Escala: **No

Escribes en papel u otro material escribible y lo imbuyes con una poderosa ilusión que dura la duración. Para ti y para las criaturas que designes al lanzar el conjuro, la escritura parece normal, escrita en tu mano y transmite el significado que le diste cuando la escribiste. Para todos los demás, la escritura parece ser en un idioma arcano, desconocido y elaborado.', 1, NULL, NULL, 5, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:007', 'brujo', 'spells', 'Barrera Primordial', 'Action', 'Nivel 1 · Concentración', 'Nivel 1', 'Hasta que el conjuro termine, una criatura voluntaria que toques está protegida contra aberraciones, celestiales, elementales, feéricos, demonios y…', '*(Protection from Evil and Good) — Nivel 1∗

**Tiempo: **Acción   **Rango: **Toque   **Duración: **10 minutos   **Concentración: **Sí

Hasta que el conjuro termine, una criatura voluntaria que toques está protegida contra aberraciones, celestiales, elementales, feéricos, demonios y muertos vivientes. Esas criaturas tienen desventaja en tiradas de ataque contra el objetivo. No pueden encantar, asustar ni poseer al objetivo.', 1, NULL, NULL, 6, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:008', 'brujo', 'spells', 'Sirviente Invisible', 'Action', 'Nivel 1', 'Nivel 1', 'Creas una fuerza invisible e informe que realiza tareas simples siguiendo tus órdenes hasta que el conjuro termine.', '*(Unseen Servant) — Nivel 1∗

**Tiempo: **Acción   **Rango: **60 pies   **Duración: **1 hora   **Concentración: **No   **Escala: **No

Creas una fuerza invisible e informe que realiza tareas simples siguiendo tus órdenes hasta que el conjuro termine. El sirviente tiene CA 10, 1 PG, Fuerza 2 y no puede atacar. Puede transportar hasta 25 libras, abrir puertas, servir comida, sostener antorchas y tareas similares.', 1, NULL, NULL, 7, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:009', 'brujo', 'spells', 'Oscuridad Primordial', 'Action', 'Nivel 2 · Concentración', 'Nivel 2', 'La oscuridad mágica se extiende desde un punto que elijas dentro del rango para llenar una esfera de 15 pies de radio hasta que termine el conjuro.', '*(Darkness) — Nivel 2∗

**Tiempo: **Acción   **Rango: **60 pies   **Duración: **10 minutos   **Concentración: **Sí   **Escala: **No

La oscuridad mágica se extiende desde un punto que elijas dentro del rango para llenar una esfera de 15 pies de radio hasta que termine el conjuro. La oscuridad se extiende por las esquinas. Una criatura con visión en la oscuridad no puede ver a través de esta oscuridad mágica, y la luz no mágica no puede iluminarla.', 1, NULL, NULL, 8, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:010', 'brujo', 'spells', 'Dominar la Voluntad', 'Action', 'Nivel 2', 'Nivel 2', 'Tejes un diapasón de palabras que seduce a las criaturas que puedan oírte.', '*(Enthrall) — Nivel 2∗

**Tiempo: **Acción   **Rango: **60 pies   **Duración: **1 minuto   **Concentración: **No   **Escala: **No

Tejes un diapasón de palabras que seduce a las criaturas que puedan oírte. Cada criatura de tu elección que puedas ver dentro del rango y que pueda oírte debe superar una TS de Sabiduría. Si falla, tiene desventaja en las pruebas de Sabiduría (Percepción) para percibir a cualquier criatura que no seas tú hasta que el conjuro termine.', 1, NULL, NULL, 9, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:011', 'brujo', 'spells', 'Paralizar Persona', 'Action', 'Nivel 2 · Concentración', 'Nivel 2', 'Elige a un humanoide que puedas ver dentro del rango.', '*(Hold Person) — Nivel 2∗

**Tiempo: **Acción   **Rango: **60 pies   **Duración: **1 minuto   **Concentración: **Sí   **Escala: **Sí (criaturas adicionales)

Elige a un humanoide que puedas ver dentro del rango. El objetivo debe superar una TS de Sabiduría o quedar paralizado durante la duración. Al final de cada turno del objetivo, puede repetir la TS. Con espacio superior: una criatura humanoide adicional por nivel por encima del 2.°', 1, NULL, NULL, 10, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:012', 'brujo', 'spells', 'Invisibilidad', 'Action', 'Nivel 2 · Concentración', 'Nivel 2', 'Una criatura que toques se vuelve invisible hasta que el conjuro termine.', '*(Invisibility) — Nivel 2∗

**Tiempo: **Acción   **Rango: **Toque   **Duración: **1 hora   **Concentración: **Sí   **Escala: **Sí (criaturas adicionales)

Una criatura que toques se vuelve invisible hasta que el conjuro termine. Todo lo que lleve o transporte la criatura queda invisible mientras lo tenga. El conjuro termina para ese objetivo si ataca o lanza un conjuro. Con espacio superior: una criatura adicional por nivel por encima del 2.°', 1, NULL, NULL, 11, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:013', 'brujo', 'spells', 'Imagen Espejo', 'Action', 'Nivel 2', 'Nivel 2', 'Tres duplicados ilusorios de ti mismo aparecen en tu espacio.', '*(Mirror Image) — Nivel 2∗

**Tiempo: **Acción   **Rango: **Propia   **Duración: **1 minuto   **Concentración: **No   **Escala: **No

Tres duplicados ilusorios de ti mismo aparecen en tu espacio. Hasta que termine el conjuro, los duplicados se mueven contigo. Puedes usar tu acción para descartar los duplicados ilusorios. Cada vez que una criatura te apunte con un ataque, lanza un d20 para determinar si el ataque te apunta a ti o a uno de tus duplicados (reemplaza el AC del objetivo).', 1, NULL, NULL, 12, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:014', 'brujo', 'spells', 'Paso Brumoso', 'Bonus Action', 'Nivel 2', 'Nivel 2', 'Brevemente rodeado por niebla plateada, te teletransportas hasta 30 pies a un espacio desocupado que puedas ver.', '*(Misty Step) — Nivel 2∗

**Tiempo: **Acción adicional   **Rango: **Propia   **Duración: **Instantáneo   **Concentración: **No   **Escala: **No

Brevemente rodeado por niebla plateada, te teletransportas hasta 30 pies a un espacio desocupado que puedas ver.', 1, NULL, NULL, 13, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:015', 'brujo', 'spells', 'Rayo Debilitador', 'Action', 'Nivel 2 · Concentración', 'Nivel 2', 'Un rayo de energía enervante surge de tu dedo hacia una criatura dentro del rango.', '*(Ray of Enfeeblement) — Nivel 2∗

**Tiempo: **Acción   **Rango: **60 pies   **Duración: **1 minuto   **Concentración: **Sí   **Escala: **No

Un rayo de energía enervante surge de tu dedo hacia una criatura dentro del rango. Realiza una tirada de ataque de conjuro a distancia. Si impactas, el objetivo inflige solo la mitad de daño con los ataques con armas basados en Fuerza hasta que el conjuro termine. Al final de cada turno del objetivo, puede repetir la TS de Constitución para terminar el conjuro.', 1, NULL, NULL, 14, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:016', 'brujo', 'spells', 'Estallido Sísmico', 'Action', 'Nivel 2', 'Nivel 2', 'Un sonido repentino y doloroso de origen sísmico surge de un punto de tu elección dentro del rango.', '*(Shatter) — Nivel 2∗

**Tiempo: **Acción   **Rango: **60 pies   **Duración: **Instantáneo   **Concentración: **No   **Escala: **Sí (daño adicional)

Un sonido repentino y doloroso de origen sísmico surge de un punto de tu elección dentro del rango. Cada criatura en una esfera de 10 pies centrada en ese punto debe superar una TS de Constitución. Si falla, recibe 3d8 de daño de trueno, o la mitad si supera. Las criaturas hechas de materia inorgánica como piedra o cristal tienen desventaja en la tirada. Los objetos no mágicos en el área reciben automáticamente daño. Con espacio superior: +1d8 por nivel por encima del 2.°', 1, NULL, NULL, 15, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:017', 'brujo', 'spells', 'Escalar Superficies', 'Action', 'Nivel 2 · Concentración', 'Nivel 2', 'Hasta que termine el conjuro, una criatura voluntaria que toques gana la habilidad de moverse por superficies verticales y techos boca abajo dejando…', '*Nivel 2∗

**Tiempo: **Acción   **Rango: **Toque   **Duración: **1 hora   **Concentración: **Sí   **Escala: **No

Hasta que termine el conjuro, una criatura voluntaria que toques gana la habilidad de moverse por superficies verticales y techos boca abajo dejando las manos libres. La velocidad de escalada de la criatura es igual a su velocidad de movimiento.', 1, NULL, NULL, 16, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:018', 'brujo', 'spells', 'Sugestión', 'Action', 'Nivel 2 · Concentración', 'Nivel 2', 'Sugieres una actividad (formulada en un par de oraciones) a una criatura que pueda oírte y entenderte.', '*(Suggestion) — Nivel 2∗

**Tiempo: **Acción   **Rango: **30 pies   **Duración: **8 horas   **Concentración: **Sí   **Escala: **No

Sugieres una actividad (formulada en un par de oraciones) a una criatura que pueda oírte y entenderte. La criatura debe superar una TS de Sabiduría. Si falla, sigue la sugestión en la medida de lo posible. La sugestión debe sonar razonable; pedirle a una criatura que se dañe termina el conjuro.', 1, NULL, NULL, 17, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:019', 'brujo', 'spells', 'Contrahechizo', 'Reaction', 'Nivel 3', 'Nivel 3', 'Intentas interrumpir a una criatura en el proceso de lanzar un conjuro.', '*(Counterspell) — Nivel 3∗

**Tiempo: **Reacción   **Rango: **60 pies   **Duración: **Instantáneo   **Concentración: **No   **Escala: **Sí (nivel de contrarrestar)

Intentas interrumpir a una criatura en el proceso de lanzar un conjuro. Si la criatura está lanzando un conjuro de nivel 3 o inferior, su conjuro falla y no tiene efecto. Si está lanzando un conjuro de nivel 4 o superior, realiza una prueba de característica usando tu característica de lanzamiento (CD 10 + nivel del conjuro). Con espacio superior: el conjuro interrumpido automáticamente si es de nivel igual o inferior al espacio usado.', 1, NULL, NULL, 18, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:020', 'brujo', 'spells', 'Disipar Magia', 'Action', 'Nivel 3', 'Nivel 3', 'Elige una criatura, objeto o efecto mágico dentro del rango.', '*(Dispel Magic) — Nivel 3∗

**Tiempo: **Acción   **Rango: **120 pies   **Duración: **Instantáneo   **Concentración: **No   **Escala: **Sí (nivel de disipar)

Elige una criatura, objeto o efecto mágico dentro del rango. Los conjuros de nivel 3 o inferior sobre el objetivo terminan automáticamente. Para conjuros de mayor nivel, realiza una prueba de característica de lanzamiento (CD 10 + nivel del conjuro). Con espacio superior: termina automáticamente conjuros de nivel igual o inferior al espacio usado.', 1, NULL, NULL, 19, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:021', 'brujo', 'spells', 'Aura de Terror', 'Action', 'Nivel 3 · Concentración', 'Nivel 3', 'Proyectas una imagen fantasmal de los peores miedos de las criaturas.', '*(Fear) — Nivel 3∗

**Tiempo: **Acción   **Rango: **Propia (30 pies, cono)   **Duración: **1 minuto   **Concentración: **Sí   **Escala: **No

Proyectas una imagen fantasmal de los peores miedos de las criaturas. Cada criatura en un cono de 30 pies debe superar una TS de Sabiduría o quedar asustada de ti por la duración. Una criatura asustada debe usar sus turnos para alejarse de ti. Si no tiene a dónde huir, puede usar Esquivar. Al final de cada turno puede repetir la TS.', 1, NULL, NULL, 20, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:022', 'brujo', 'spells', 'Vuelo', 'Action', 'Nivel 3 · Concentración', 'Nivel 3', 'Tocas a una criatura voluntaria.', '*(Fly) — Nivel 3∗

**Tiempo: **Acción   **Rango: **Toque   **Duración: **10 minutos   **Concentración: **Sí   **Escala: **Sí (criaturas adicionales)

Tocas a una criatura voluntaria. El objetivo gana una velocidad de vuelo de 60 pies por la duración. Cuando el conjuro termina, si el objetivo todavía está en el aire, cae a menos que algo lo detenga. Con espacio superior: dos criaturas adicionales por nivel por encima del 3.°', 1, NULL, NULL, 21, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:023', 'brujo', 'spells', 'Forma Gaseosa', 'Action', 'Nivel 3 · Concentración', 'Nivel 3', 'Transformas a una criatura voluntaria que toques, junto con todo lo que lleve, en una nube de vapor.', '*(Gaseous Form) — Nivel 3∗

**Tiempo: **Acción   **Rango: **Toque   **Duración: **1 hora   **Concentración: **Sí   **Escala: **No

Transformas a una criatura voluntaria que toques, junto con todo lo que lleve, en una nube de vapor. El objetivo tiene una velocidad de vuelo de 10 pies, puede entrar en el espacio de otras criaturas y permanecer ahí. Es resistente al daño no mágico. No puede atacar, lanzar conjuros ni hablar.', 1, NULL, NULL, 22, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:024', 'brujo', 'spells', 'Patrón Hipnótico', 'Action', 'Nivel 3 · Concentración', 'Nivel 3', 'Creas un patrón retorcido de colores que teje por el aire dentro de un cubo de 30 pies dentro del rango.', '*(Hypnotic Pattern) — Nivel 3∗

**Tiempo: **Acción   **Rango: **120 pies   **Duración: **1 minuto   **Concentración: **Sí   **Escala: **No

Creas un patrón retorcido de colores que teje por el aire dentro de un cubo de 30 pies dentro del rango. Las criaturas en el área que puedan ver el patrón deben superar una TS de Sabiduría. Si fallan, quedan encantadas durante la duración: incapacitadas con velocidad 0. El efecto termina si el objetivo recibe daño o si otra criatura usa su acción para sacudirlo.', 1, NULL, NULL, 23, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:025', 'brujo', 'spells', 'Círculo de Contención', 'Passive/Free', 'Nivel 3 · 1 minuto', 'Nivel 3', 'Creas un cilindro de energía de 10 pies de radio y 20 pies de altura.', '*(Magic Circle) — Nivel 3∗

**Tiempo: **1 minuto   **Rango: **10 pies   **Duración: **1 hora   **Concentración: **No   **Escala: **Sí (duración)

Creas un cilindro de energía de 10 pies de radio y 20 pies de altura. Elige celestiales, elementales, feéricos, demonios o muertos vivientes. Las criaturas del tipo elegido tienen desventaja en ataques contra objetivos dentro del círculo y no pueden encantar, asustar ni poseer a los del interior. Con espacio superior: +1 hora de duración por nivel por encima del 3.°', 1, NULL, NULL, 24, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:026', 'brujo', 'spells', 'Ilusión Mayor', 'Action', 'Nivel 3 · Concentración', 'Nivel 3', 'Creas la imagen de un objeto, criatura o fenómeno visible que no sea mayor que un cubo de 20 pies.', '*(Major Image) — Nivel 3∗

**Tiempo: **Acción   **Rango: **120 pies   **Duración: **10 minutos   **Concentración: **Sí   **Escala: **No

Creas la imagen de un objeto, criatura o fenómeno visible que no sea mayor que un cubo de 20 pies. La imagen parece completamente real, incluyendo sonidos, olores y temperatura. Una criatura que interactúe físicamente con la imagen sabrá que es una ilusión (TS de Investigación para descubrirlo antes). Si se lanza con espacio de 6.° nivel o superior, el conjuro dura hasta que sea disipado.', 1, NULL, NULL, 25, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:027', 'brujo', 'spells', 'Romper Maldición', 'Action', 'Nivel 3', 'Nivel 3', 'Tu toque termina todas las maldiciones que afecten a una criatura u objeto.', '*(Remove Curse) — Nivel 3∗

**Tiempo: **Acción   **Rango: **Toque   **Duración: **Instantáneo   **Concentración: **No   **Escala: **No

Tu toque termina todas las maldiciones que afecten a una criatura u objeto. Si el objeto es un objeto mágico maldito, la maldición se elimina y la criatura puede soltar el objeto.', 1, NULL, NULL, 26, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:028', 'brujo', 'spells', 'Lenguas', 'Action', 'Nivel 3', 'Nivel 3', 'Este conjuro concede a la criatura que tocas la habilidad de entender cualquier idioma hablado que oiga.', '*(Tongues) — Nivel 3∗

**Tiempo: **Acción   **Rango: **Toque   **Duración: **1 hora   **Concentración: **No   **Escala: **No

Este conjuro concede a la criatura que tocas la habilidad de entender cualquier idioma hablado que oiga. Además, cuando el objetivo habla, cualquier criatura que conozca al menos un idioma y pueda oírle entiende lo que dice.', 1, NULL, NULL, 27, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:029', 'brujo', 'spells', 'Toque Vampírico', 'Action', 'Nivel 3 · Concentración', 'Nivel 3', 'El toque de tu mano empapada en sombras puede siphonear la fuerza de vida de los demás para sanar tus heridas.', '*(Vampiric Touch) — Nivel 3∗

**Tiempo: **Acción   **Rango: **Propia   **Duración: **1 minuto   **Concentración: **Sí   **Escala: **Sí (daño adicional)

El toque de tu mano empapada en sombras puede siphonear la fuerza de vida de los demás para sanar tus heridas. Realiza un ataque de conjuro de arma cuerpo a cuerpo contra una criatura dentro de tu alcance. Si impactas, el objetivo recibe 3d6 de daño necrótico y recuperas PG igual a la mitad del daño infligido. Mientras dure el conjuro, puedes repetir el ataque en cada uno de tus turnos como acción. Con espacio superior: +1d6 por nivel por encima del 3.°', 1, NULL, NULL, 28, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:030', 'brujo', 'spells', 'Destierro', 'Action', 'Nivel 4 · Concentración', 'Nivel 4', 'Intentas enviar a una criatura a otro plano.', '*(Banishment) — Nivel 4∗

**Tiempo: **Acción   **Rango: **60 pies   **Duración: **1 minuto   **Concentración: **Sí   **Escala: **Sí (criaturas adicionales)

Intentas enviar a una criatura a otro plano. Debe superar una TS de Carisma. Si falla, es desterrada. Si la criatura es nativa de un plano diferente al que estás, desaparece y regresa a su plano de origen. Si es nativa de este plano, queda en un demiplane inofensivo y regresa al final del conjuro al espacio que ocupaba. Con espacio superior: una criatura adicional por nivel por encima del 4.°', 1, NULL, NULL, 29, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:031', 'brujo', 'spells', 'Plaga de Gaea', 'Action', 'Nivel 4', 'Nivel 4', 'La energía necrótica invade a una criatura de tu elección que puedas ver dentro del rango, marchitando su vitalidad.', '*(Blight) — Nivel 4∗

**Tiempo: **Acción   **Rango: **30 pies   **Duración: **Instantáneo   **Concentración: **No   **Escala: **Sí (daño adicional)

La energía necrótica invade a una criatura de tu elección que puedas ver dentro del rango, marchitando su vitalidad. El objetivo debe superar una TS de Constitución. Si falla, recibe 8d8 de daño necrótico, o la mitad si supera. Las plantas no mágicas que fallen la TS se marchitan y mueren. Con espacio superior: +1d8 por nivel por encima del 4.°', 1, NULL, NULL, 30, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:032', 'brujo', 'spells', 'Puerta Dimensional', 'Action', 'Nivel 4', 'Nivel 4', 'Te teletransportas desde tu posición actual a cualquier otro lugar dentro del rango.', '*(Dimension Door) — Nivel 4∗

**Tiempo: **Acción   **Rango: **500 pies   **Duración: **Instantáneo   **Concentración: **No   **Escala: **No

Te teletransportas desde tu posición actual a cualquier otro lugar dentro del rango. Llegas exactamente al lugar deseado. Puedes llevar contigo objetos siempre que su peso no supere lo que puedes transportar. También puedes llevar a una criatura de tu tamaño o más pequeña que esté a 5 pies de ti, siempre que sea voluntaria. Si aparecéis en un espacio ocupado, ambos recibís 4d6 de daño de fuerza.', 1, NULL, NULL, 31, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:033', 'brujo', 'spells', 'Terreno Ilusorio', 'Passive/Free', 'Nivel 4 · 10 minutos', 'Nivel 4', 'Haces que el terreno natural en un cubo de 150 pies dentro del rango parezca, suene y huela como otro tipo de terreno natural.', '*(Hallucinatory Terrain) — Nivel 4∗

**Tiempo: **10 minutos   **Rango: **300 pies   **Duración: **24 horas   **Concentración: **No   **Escala: **No

Haces que el terreno natural en un cubo de 150 pies dentro del rango parezca, suene y huela como otro tipo de terreno natural. Un pantano abierto podría parecer un prado, o una colina rocosa podría parecerse a un amplio llanura. Las criaturas que entren en el área pueden ver a través de la ilusión con una TS de Investigación contra tu CD de conjuro.', 1, NULL, NULL, 32, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:034', 'brujo', 'spells', 'Contactar con Gaea', 'Passive/Free', 'Nivel 5 · 1 minuto', 'Nivel 5', 'Mentalmente contactas a Gaea o a alguna entidad primordial de un plano diferente para solicitar su sabiduría.', '*(Contact Other Plane) — Nivel 5∗

**Tiempo: **1 minuto   **Rango: **Propia   **Duración: **1 minuto   **Concentración: **No   **Escala: **No

Mentalmente contactas a Gaea o a alguna entidad primordial de un plano diferente para solicitar su sabiduría. Debes superar una TS de Inteligencia CD 15 o sufrir 6d6 de daño psíquico y quedar inconsciente hasta tu próximo descanso prolongado. Si superas la tirada, puedes hacer hasta cinco preguntas con respuesta sí/no. Las respuestas pueden ser ''sí'', ''no'', ''quizás'', ''nunca'', ''irrelevante'' u ''desconocido''.', 1, NULL, NULL, 33, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:035', 'brujo', 'spells', 'Viaje Onírico', 'Passive/Free', 'Nivel 5 · 1 minuto', 'Nivel 5', 'Este conjuro moldea los sueños de otra criatura.', '*(Dream) — Nivel 5∗

**Tiempo: **1 minuto   **Rango: **Especial   **Duración: **8 horas   **Concentración: **No   **Escala: **No

Este conjuro moldea los sueños de otra criatura. Elige una criatura conocida por ti como objetivo. El objetivo debe estar dormido. Tú o una criatura voluntaria que toques entra en un estado de trance y actúa como mensajero. El mensajero puede moldear el entorno del sueño del objetivo. Si el objetivo es hostil, puede intentar hacer daño al mensajero (4d6 de daño psíquico al despertar el mensajero).', 1, NULL, NULL, 34, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:036', 'brujo', 'spells', 'Paralizar Monstruo', 'Action', 'Nivel 5 · Concentración', 'Nivel 5', 'Elige a una criatura que puedas ver dentro del rango.', '*(Hold Monster) — Nivel 5∗

**Tiempo: **Acción   **Rango: **90 pies   **Duración: **1 minuto   **Concentración: **Sí   **Escala: **Sí (criaturas adicionales)

Elige a una criatura que puedas ver dentro del rango. El objetivo debe superar una TS de Sabiduría o quedar paralizado durante la duración. Al final de cada turno del objetivo, puede repetir la TS para terminar el efecto. Con espacio superior: una criatura adicional por nivel por encima del 5.°', 1, NULL, NULL, 35, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:037', 'brujo', 'spells', 'Escrutinio', 'Passive/Free', 'Nivel 5 · Concentración · 10 minutos', 'Nivel 5', 'Ves y oyes a una criatura particular de tu elección que está en el mismo plano que tú.', '*(Scrying) — Nivel 5∗

**Tiempo: **10 minutos   **Rango: **Propia   **Duración: **10 minutos   **Concentración: **Sí   **Escala: **No

Ves y oyes a una criatura particular de tu elección que está en el mismo plano que tú. El objetivo debe superar una TS de Sabiduría (modificada según tu familiaridad con él). Si falla, creas un sensor invisible a 10 pies de él. Una criatura que perciba el sensor puede verlo como una esfera luminosa. Puedes ver y oír a través del sensor como si estuvieras ahí.', 1, NULL, NULL, 36, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:038', 'brujo', 'spells', 'Anillo de la Muerte', 'Action', 'Nivel 6 · Arcanum Místico', 'Nivel 6', 'Una esfera de energía negativa se expande desde un punto dentro del rango.', '*(Circle of Death) — Nivel 6∗

**Tiempo: **Acción   **Rango: **150 pies   **Duración: **Instantáneo   **Concentración: **No   **Escala: **Sí (daño adicional)

Una esfera de energía negativa se expande desde un punto dentro del rango. Cada criatura en una esfera de 60 pies debe superar una TS de Constitución. Si falla, recibe 8d6 de daño necrótico, o la mitad si supera. Con espacio superior: +2d6 por nivel por encima del 6.°', 1, NULL, NULL, 37, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:039', 'brujo', 'spells', 'Invocar Elemental de Gaea', 'Passive/Free', 'Nivel 6 · Arcanum Místico · Concentración · 1 minuto', 'Nivel 6', 'Invocas a un espíritu primordial de Gaea (elemental de GN 6 o inferior) que aparece en un espacio desocupado dentro del rango.', '*(Conjure Fey) — Nivel 6∗

**Tiempo: **1 minuto   **Rango: **90 pies   **Duración: **1 hora   **Concentración: **Sí   **Escala: **No

Invocas a un espíritu primordial de Gaea (elemental de GN 6 o inferior) que aparece en un espacio desocupado dentro del rango. El espíritu desaparece cuando sus PG caen a 0 o cuando el conjuro termina. El elemental es amistoso contigo y tus aliados. En combate, comparte tu iniciativa y actúa en tu turno. Si pierdes la concentración, el elemental se vuelve hostil.', 1, NULL, NULL, 38, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:040', 'brujo', 'spells', 'Crear No Muerto', 'Passive/Free', 'Nivel 6 · Arcanum Místico · 1 minuto', 'Nivel 6', 'Puedes lanzar este conjuro solo durante la noche.', '*(Create Undead) — Nivel 6∗

**Tiempo: **1 minuto   **Rango: **10 pies   **Duración: **Instantáneo   **Concentración: **No   **Escala: **Sí (criaturas adicionales)

Puedes lanzar este conjuro solo durante la noche. Elige hasta tres cadáveres de humanoides de tamaño pequeño o mediano dentro del rango. Cada cadáver se convierte en un ghoul bajo tu control. Al final de cada uno de tus descansos prolongados, puedes dar órdenes mentales a todos los ghoul que controles. Con espacio superior: los ghoul se convierten en undead más poderosos a niveles 8 y 9.', 1, NULL, NULL, 39, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:041', 'brujo', 'spells', 'Mirada de Gaea', 'Action', 'Nivel 6 · Arcanum Místico · Concentración', 'Nivel 6', 'Durante la duración, tus ojos se vuelven como los de una bestia primordial.', '*(Eyebite) — Nivel 6∗

**Tiempo: **Acción   **Rango: **Propia   **Duración: **1 minuto   **Concentración: **Sí   **Escala: **No

Durante la duración, tus ojos se vuelven como los de una bestia primordial. Cuando el conjuro comienza y como acción adicional en cada turno hasta que termine, puedes apuntar a una criatura que puedas ver a 60 pies. El objetivo debe superar una TS de Sabiduría o sufrir uno de los siguientes efectos a tu elección: Dormido (incapacitado hasta recibir daño), Aterrado (asustado de ti, velocidad 0), o Enfermo (desventaja en tiradas de ataque y pruebas de característica).', 1, NULL, NULL, 40, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:042', 'brujo', 'spells', 'Carne a Piedra', 'Action', 'Nivel 6 · Arcanum Místico · Concentración', 'Nivel 6', 'Intentas convertir a una criatura que puedas ver dentro del rango en piedra.', '*(Flesh to Stone) — Nivel 6∗

**Tiempo: **Acción   **Rango: **60 pies   **Duración: **1 minuto   **Concentración: **Sí   **Escala: **No

Intentas convertir a una criatura que puedas ver dentro del rango en piedra. Si el cuerpo del objetivo es de carne, debe superar una TS de Constitución. Si falla, queda restringida mientras la piedra comienza a formarse. Si falla tres veces la TS durante la duración, queda petrificada hasta que el efecto sea eliminado. Si supera tres veces la TS, el conjuro termina.', 1, NULL, NULL, 41, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:043', 'brujo', 'spells', 'Sugestión Masiva', 'Action', 'Nivel 6 · Arcanum Místico', 'Nivel 6', 'Sugieres una actividad (formulada en un par de oraciones) a hasta doce criaturas de tu elección dentro del rango que puedan oírte y entenderte.', '*(Mass Suggestion) — Nivel 6∗

**Tiempo: **Acción   **Rango: **60 pies   **Duración: **24 horas   **Concentración: **No   **Escala: **Sí (duración)

Sugieres una actividad (formulada en un par de oraciones) a hasta doce criaturas de tu elección dentro del rango que puedan oírte y entenderte. Las criaturas que fallen una TS de Sabiduría seguirán la sugestión en la medida de lo posible. Con espacio superior: 10 días de duración a nivel 7, 30 días a nivel 8, un año a nivel 9.', 1, NULL, NULL, 42, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:044', 'brujo', 'spells', 'Visión Verdadera', 'Action', 'Nivel 6 · Arcanum Místico', 'Nivel 6', 'Concedes a la criatura voluntaria que tocas la habilidad de ver las cosas como realmente son.', '*(True Seeing) — Nivel 6∗

**Tiempo: **Acción   **Rango: **Toque   **Duración: **1 hora   **Concentración: **No   **Escala: **No

Concedes a la criatura voluntaria que tocas la habilidad de ver las cosas como realmente son. Durante la duración, la criatura tiene visión real, nota las puertas y pasadizos secretos ocultos mediante magia, puede ver hacia el Plano Etéreo, todo hasta una distancia de 120 pies.', 1, NULL, NULL, 43, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:045', 'brujo', 'spells', 'Forma Etérea', 'Action', 'Nivel 7 · Arcanum Místico', 'Nivel 7', 'Entras en el Plano Etéreo desde el Plano Material.', '*(Etherealness) — Nivel 7∗

**Tiempo: **Acción   **Rango: **Propia   **Duración: **8 horas   **Concentración: **No   **Escala: **Sí (criaturas adicionales)

Entras en el Plano Etéreo desde el Plano Material. Permaneces en el Plano Etéreo Fronterizo por la duración o hasta que uses tu acción para volver. Mientras estés en el Plano Etéreo, puedes ver y oír el plano del que viniste en un radio de 60 pies, pero todo aparece en tonos de gris y no puedes ver más allá. Puedes moverte en cualquier dirección; moverte hacia arriba o hacia abajo cuesta la mitad del movimiento. Con espacio superior: hasta tres criaturas voluntarias adicionales por nivel por encima del 7.°', 1, NULL, NULL, 44, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:046', 'brujo', 'spells', 'Dedo de la Muerte', 'Action', 'Nivel 7 · Arcanum Místico', 'Nivel 7', 'Envías energía necrótica negativa en dirección a una criatura que puedas ver dentro del rango para intentar sumir su fuerza de vida.', '*(Finger of Death) — Nivel 7∗

**Tiempo: **Acción   **Rango: **60 pies   **Duración: **Instantáneo   **Concentración: **No   **Escala: **No

Envías energía necrótica negativa en dirección a una criatura que puedas ver dentro del rango para intentar sumir su fuerza de vida. El objetivo debe superar una TS de Constitución. Si falla, recibe 7d8 + 30 de daño necrótico, o la mitad si supera. Un humanoide muerto por este conjuro se levanta al inicio de tu siguiente turno como zombi permanentemente bajo tu control.', 1, NULL, NULL, 45, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:047', 'brujo', 'spells', 'Jaula de Fuerza', 'Action', 'Nivel 7 · Arcanum Místico', 'Nivel 7', 'Una jaula inmóvil invisible de energía mágica de fuerza aparece en un lugar de tu elección dentro del rango.', '*(Forcecage) — Nivel 7∗

**Tiempo: **Acción   **Rango: **100 pies   **Duración: **1 hora   **Concentración: **No   **Escala: **No

Una jaula inmóvil invisible de energía mágica de fuerza aparece en un lugar de tu elección dentro del rango. La jaula puede ser un cubo de 20 pies con barras de 0,5 pulgadas de grosor, o un cubo sólido de 10 pies. Cualquier criatura en el área cuando aparece la jaula queda atrapada. Las criaturas atrapadas no pueden escapar con medios no mágicos. Lanzar Teletransporte o Puerta Dimensional requiere una TS de Carisma para salir; si falla, el conjuro falla.', 1, NULL, NULL, 46, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:048', 'brujo', 'spells', 'Viaje entre Planos', 'Action', 'Nivel 7 · Arcanum Místico', 'Nivel 7', 'Puedes transportarte a ti mismo y a hasta ocho aliados voluntarios a un plano de existencia diferente.', '*(Plane Shift) — Nivel 7∗

**Tiempo: **Acción   **Rango: **Toque   **Duración: **Instantáneo   **Concentración: **No   **Escala: **No

Puedes transportarte a ti mismo y a hasta ocho aliados voluntarios a un plano de existencia diferente. Alternativamente, como ataque, puedes forzar a una criatura a través de los planos: debe superar una TS de Carisma o ser transportada al plano que elijas. Una criatura así desterrada debe encontrar su propio camino de regreso al plano actual.', 1, NULL, NULL, 47, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:049', 'brujo', 'spells', 'Demiplano', 'Action', 'Nivel 8 · Arcanum Místico', 'Nivel 8', 'Aparece una puerta en una superficie plana dentro del rango que ves.', '*(Demiplane) — Nivel 8∗

**Tiempo: **Acción   **Rango: **60 pies   **Duración: **1 hora   **Concentración: **No   **Escala: **No

Aparece una puerta en una superficie plana dentro del rango que ves. La puerta lleva a un demiplane con forma de habitación vacía de 30 pies en cada dimensión, hecha de madera o piedra. Cuando el conjuro termina, la puerta desaparece y cualquier criatura u objeto en el demiplane queda atrapado allí.', 1, NULL, NULL, 48, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:050', 'brujo', 'spells', 'Dominar Monstruo', 'Action', 'Nivel 8 · Arcanum Místico · Concentración', 'Nivel 8', 'Intentas encantar a una criatura que puedas ver dentro del rango.', '*(Dominate Monster) — Nivel 8∗

**Tiempo: **Acción   **Rango: **60 pies   **Duración: **1 hora   **Concentración: **Sí   **Escala: **No

Intentas encantar a una criatura que puedas ver dentro del rango. Debe superar una TS de Sabiduría o quedar encantada por ti durante la duración. Mientras esté encantada, tienes un vínculo telepático con ella siempre que estéis en el mismo plano. Puedes usar este vínculo para dar órdenes (sin gastar tu acción), que hace lo mejor posible para ejecutarlas. Cada vez que recibe daño puede repetir la TS.', 1, NULL, NULL, 49, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:051', 'brujo', 'spells', 'Mente Destruida', 'Action', 'Nivel 8 · Arcanum Místico', 'Nivel 8', 'Asaltas y fragmentas la mente de una criatura que puedas ver dentro del rango.', '*(Feeblemind) — Nivel 8∗

**Tiempo: **Acción   **Rango: **150 pies   **Duración: **30 días   **Concentración: **No   **Escala: **No

Asaltas y fragmentas la mente de una criatura que puedas ver dentro del rango. El objetivo debe superar una TS de Inteligencia. Si falla, su puntuación de Inteligencia y Carisma se convierten en 1. El objetivo no puede lanzar conjuros, activar objetos mágicos, entender idiomas ni comunicarse de forma inteligible. Puede, sin embargo, identificar a sus amigos, seguirles y protegerles. Al final de cada 30 días el objetivo puede repetir la TS.', 1, NULL, NULL, 50, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:052', 'brujo', 'spells', 'Elocuencia Sobrenatural', 'Action', 'Nivel 8 · Arcanum Místico', 'Nivel 8', 'Hasta que el conjuro termine, cuando hagas una prueba de Carisma, puedes reemplazar el número que obtienes en el d20 con 15.', '*(Glibness) — Nivel 8∗

**Tiempo: **Acción   **Rango: **Propia   **Duración: **1 hora   **Concentración: **No   **Escala: **No

Hasta que el conjuro termine, cuando hagas una prueba de Carisma, puedes reemplazar el número que obtienes en el d20 con 15. Además, independientemente de lo que digas, la magia que determinaría si estás diciéndole la verdad a alguien indica que estás siendo sincero.', 1, NULL, NULL, 51, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:053', 'brujo', 'spells', 'Palabra de Poder: Aturdir', 'Action', 'Nivel 8 · Arcanum Místico', 'Nivel 8', 'Hablas una palabra de poder que abruma la mente de una criatura que puedas ver dentro del rango, dejándola aturdida.', '*(Power Word Stun) — Nivel 8∗

**Tiempo: **Acción   **Rango: **60 pies   **Duración: **Hasta disiparse   **Concentración: **No   **Escala: **No

Hablas una palabra de poder que abruma la mente de una criatura que puedas ver dentro del rango, dejándola aturdida. Si el objetivo tiene 150 PG o menos, queda aturdido. En caso contrario, el conjuro no tiene efecto. El objetivo aturdido debe superar una TS de Constitución al final de cada uno de sus turnos para recuperarse del aturdimiento.', 1, NULL, NULL, 52, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:054', 'brujo', 'spells', 'Proyección Astral', 'Passive/Free', 'Nivel 9 · Arcanum Místico · 1 hora', 'Nivel 9', 'Tú y hasta ocho criaturas voluntarias dentro del rango proyectáis vuestros cuerpos astrales en el Plano Astral.', '*(Astral Projection) — Nivel 9∗

**Tiempo: **1 hora   **Rango: **10 pies   **Duración: **Especial   **Concentración: **No   **Escala: **No

Tú y hasta ocho criaturas voluntarias dentro del rango proyectáis vuestros cuerpos astrales en el Plano Astral. El cuerpo físico de cada criatura queda en estado latente en un estado de animación suspendida. Tú y tus compañeros aparecéis en el Plano Astral con copias de todos los objetos que llevéis. El conjuro termina si usas tu acción para terminarlo o si eres alcanzado por el conjuro Disipar Magia.', 1, NULL, NULL, 53, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:055', 'brujo', 'spells', 'Presciencia de Gaea', 'Passive/Free', 'Nivel 9 · Arcanum Místico · 1 minuto', 'Nivel 9', 'Tocas a una criatura voluntaria y le otorgas una visión limitada del futuro inmediato.', '*(Foresight) — Nivel 9∗

**Tiempo: **1 minuto   **Rango: **Toque   **Duración: **8 horas   **Concentración: **No   **Escala: **No

Tocas a una criatura voluntaria y le otorgas una visión limitada del futuro inmediato. Durante la duración, el objetivo no puede ser sorprendido y tiene ventaja en tiradas de ataque, pruebas de característica y tiradas de salvación. Además, otras criaturas tienen desventaja en las tiradas de ataque contra el objetivo. El conjuro termina inmediatamente si lo lanzas de nuevo.', 1, NULL, NULL, 54, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:056', 'brujo', 'spells', 'Encarcelamiento', 'Passive/Free', 'Nivel 9 · Arcanum Místico · 1 minuto', 'Nivel 9', 'Creas una trampa mágica que aprisiona a una criatura que puedas ver dentro del rango.', '*(Imprisonment) — Nivel 9∗

**Tiempo: **1 minuto   **Rango: **30 pies   **Duración: **Hasta disiparse   **Concentración: **No   **Escala: **No

Creas una trampa mágica que aprisiona a una criatura que puedas ver dentro del rango. El objetivo debe superar una TS de Sabiduría o quedar aprisionado. Elige una de estas formas: Enterrado (hundido bajo tierra), Encadenado (inmovilizado en el espacio), Bajo cubierto (contenido en una esfera), Durmiente (sumido en sueño), o Reducido (encogido dentro de una gema). Solo una criatura específica puede deshacer el aprisionamiento.', 1, NULL, NULL, 55, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:057', 'brujo', 'spells', 'Palabra de Poder: Matar', 'Action', 'Nivel 9 · Arcanum Místico', 'Nivel 9', 'Pronuncias una palabra de poder que puede obligar a una criatura que puedas ver dentro del rango a morir instantáneamente.', '*(Power Word Kill) — Nivel 9∗

**Tiempo: **Acción   **Rango: **60 pies   **Duración: **Instantáneo   **Concentración: **No   **Escala: **No

Pronuncias una palabra de poder que puede obligar a una criatura que puedas ver dentro del rango a morir instantáneamente. Si la criatura que eliges tiene 100 PG o menos, muere. En caso contrario, el conjuro no tiene efecto.', 1, NULL, NULL, 56, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:058', 'brujo', 'spells', 'Polimorfismo Verdadero', 'Action', 'Nivel 9 · Arcanum Místico · Concentración', 'Nivel 9', 'Elige a una criatura u objeto no mágico que puedas ver dentro del rango.', '*(True Polymorph) — Nivel 9∗

**Tiempo: **Acción   **Rango: **30 pies   **Duración: **1 hora   **Concentración: **Sí   **Escala: **No

Elige a una criatura u objeto no mágico que puedas ver dentro del rango. Lo transformas en una criatura diferente, en un objeto no mágico, o en una criatura hecha de un material no mágico. Si concentras durante toda la duración, el cambio se vuelve permanente. Si el nuevo forma es de una criatura, usa sus estadísticas. Puede revertirse con Disipar Magia.', 1, NULL, NULL, 57, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:059', 'brujo', 'spells', 'Toque del Vacío', 'Action', 'Truco', 'Truco', 'Creas una mano espectral que alcanza a una criatura dentro del rango.', '*(Chill Touch) — Truco*

**Tiempo: **Acción   **Rango: **120 pies   **Duración: **1 turno   **Concentración: **No   **Escala: **Sí (nivel del personaje)

Creas una mano espectral que alcanza a una criatura dentro del rango. Realiza una tirada de ataque de conjuro a distancia. Si impacta, inflige 1d8 de daño necrótico y el objetivo no puede recuperar PG hasta el inicio de tu siguiente turno. Si el objetivo es un muerto viviente, también tiene desventaja en sus tiradas de ataque contra ti hasta el final de tu siguiente turno. Daño: 1d8 (niveles 1–4), 2d8 (niveles 5–10), 3d8 (niveles 11–16), 4d8 (niveles 17–20).', 1, NULL, NULL, 58, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:060', 'brujo', 'spells', 'Estallido Arcano', 'Action', 'Truco', 'Truco', 'Disparas un rayo de energía primordial canalizado desde Gaea.', '*(Eldritch Blast) — Truco*

**Tiempo: **Acción   **Rango: **120 pies   **Duración: **Instantáneo   **Concentración: **No   **Escala: **Sí (rayos adicionales por nivel)

Disparas un rayo de energía primordial canalizado desde Gaea. Realiza una tirada de ataque de conjuro a distancia. Si impacta, inflige 1d10 de daño de fuerza. El conjuro crea más de un rayo al alcanzar niveles superiores: dos rayos al nivel 5, tres al nivel 11 y cuatro al nivel 17. Puedes dirigir los rayos al mismo objetivo o a objetivos distintos.', 1, NULL, NULL, 59, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:061', 'brujo', 'spells', 'Mano Invisible', 'Action', 'Truco', 'Truco', 'Una mano espectral flotante aparece en un punto dentro del rango.', '*(Mage Hand) — Truco*

**Tiempo: **Acción   **Rango: **30 pies   **Duración: **1 minuto   **Concentración: **No   **Escala: **No

Una mano espectral flotante aparece en un punto dentro del rango. Puedes usar la mano para manipular objetos, abrir puertas o recipientes, guardar o sacar objetos, o verter el contenido de un recipiente. La mano puede transportar hasta 10 libras. No puede atacar ni activar objetos mágicos.', 1, NULL, NULL, 60, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:062', 'brujo', 'spells', 'Ilusión Menor', 'Action', 'Truco', 'Truco', 'Creas un sonido o imagen de un objeto dentro del rango que dura mientras dure el conjuro.', '*(Minor Illusion) — Truco*

**Tiempo: **Acción   **Rango: **30 pies   **Duración: **1 minuto   **Concentración: **No   **Escala: **No

Creas un sonido o imagen de un objeto dentro del rango que dura mientras dure el conjuro. Una criatura que interactúe físicamente con la imagen o supere una prueba de Investigación (CD de tu conjuro) sabrá que es una ilusión. El sonido puede ser un susurro o un rugido y puede variar durante la duración.', 1, NULL, NULL, 61, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:063', 'brujo', 'spells', 'Rociado Venenoso', 'Action', 'Truco', 'Truco', 'Extiendes tu mano y proyectas una nube de gas venenoso de Gaea.', '*(Poison Spray) — Truco*

**Tiempo: **Acción   **Rango: **10 pies   **Duración: **Instantáneo   **Concentración: **No   **Escala: **Sí (nivel del personaje)

Extiendes tu mano y proyectas una nube de gas venenoso de Gaea. Una criatura dentro del rango debe superar una TS de Constitución o recibir 1d12 de daño por veneno. Daño: 1d12 (niveles 1–4), 2d12 (niveles 5–10), 3d12 (niveles 11–16), 4d12 (niveles 17–20).', 1, NULL, NULL, 62, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:064', 'brujo', 'spells', 'Prestidigitación', 'Action', 'Truco', 'Truco', 'Truco menor que te permite crear pequeños efectos sensoriales: un instante de fuego, una ráfaga de viento, notas musicales débiles, un olor peculiar.', '*(Prestidigitation) — Truco*

**Tiempo: **Acción   **Rango: **10 pies   **Duración: **1 hora (efectos menores)   **Concentración: **No   **Escala: **No

Truco menor que te permite crear pequeños efectos sensoriales: un instante de fuego, una ráfaga de viento, notas musicales débiles, un olor peculiar. Puedes limpiar o ensuciar un objeto pequeño, enfriar, calentar o dar sabor a hasta 1 pie cúbico de materia no viva por hasta 1 hora, hacer que un color, marca pequeña o símbolo aparezca en un objeto por 1 hora, o crear una baratija no mágica que quepa en tu mano.', 1, NULL, NULL, 63, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('brujo:spells:065', 'brujo', 'spells', 'Golpe Certero', 'Action', 'Truco · Concentración', 'Truco', 'Extiendes tu mano y señalas a un objetivo dentro del rango.', '*(True Strike) — Truco*

**Tiempo: **Acción   **Rango: **30 pies   **Duración: **Concentración, hasta 1 turno   **Concentración: **Sí   **Escala: **No

Extiendes tu mano y señalas a un objetivo dentro del rango. Tu magia te concede una visión breve de sus defensas. En tu siguiente turno, tienes ventaja en tu primera tirada de ataque contra ese objetivo, siempre que el conjuro no haya terminado.', 1, NULL, NULL, 64, 1735689600000);

-- Oliver Rey (ojo)
INSERT INTO characters (id, character_name, player_name, class_name, short_class, theme_color, level, spell_levels_json, updated_at) VALUES ('ojo', 'Oliver Rey', '', 'Explorador — Arquero', 'Explorador · Ojo de Duquesne', '#c8873a', 1, NULL, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('ojo:enfoque', 'ojo', 'Puntos de Enfoque (2/3/4/5/6 por nivel)', 2, 2, 'Descanso corto', 1, NULL, 0, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('ojo:instinto', 'ojo', 'El Instinto', 1, 1, 'Descanso corto', 11, NULL, 1, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('ojo:lluvia', 'ojo', 'Lluvia de Flechas', 1, 1, 'Descanso largo', 17, NULL, 2, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('ojo:inevitable', 'ojo', 'Disparo Inevitable', 1, 1, 'Descanso largo', 20, NULL, 3, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('ojo:indomable', 'ojo', 'Indomable', 1, 1, 'Descanso largo', 9, NULL, 4, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('ojo:abilities:001', 'ojo', 'abilities', 'Rasgos de Clase', 'Passive/Free', '', 'Información', 'Como explorador, ganas los siguientes rasgos de clase.', 'Como explorador, ganas los siguientes rasgos de clase.', 1, NULL, NULL, 0, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('ojo:abilities:002', 'ojo', 'abilities', 'Puntos de Golpe', 'Passive/Free', '', 'Información', 'Dado de Golpe: 1d10 por nivel de explorador.', '• **Dado de Golpe: **1d10 por nivel de explorador.

• **Puntos de Golpe en primer nivel: **10 + tu modificador de Constitución.

• **Puntos de Golpe a niveles superiores: **1d10 (o 6) + tu modificador de Constitución por cada nivel de explorador después del primer nivel.', 1, NULL, NULL, 1, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('ojo:abilities:003', 'ojo', 'abilities', 'Competencias', 'Passive/Free', '', 'Información', 'Armadura: armadura ligera, armadura media, escudos.', '• **Armadura: **armadura ligera, armadura media, escudos.

• **Armas: **armas simples, armas marciales.

• **Herramientas: **ninguna.

• **Tiradas de Salvación: **Fuerza, Destreza.

• **Habilidades: **escoge tres entre Atletismo, Averiguar Intenciones, Investigación, Trato con Animales, Naturaleza, Percepción, Sigilo y Supervivencia.', 1, NULL, NULL, 2, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('ojo:abilities:004', 'ojo', 'abilities', 'Entrenamiento de Arquero Predilecto', 'Passive/Free', '', 'Utilidad', 'Tus años de entrenamiento te permiten controlar tu respiración cuando realmente lo necesitas.', 'Tus años de entrenamiento te permiten controlar tu respiración cuando realmente lo necesitas. Tienes un número de **Puntos de Enfoque** que escala según tu nivel de explorador, como se indica a continuación:

• **Niveles 1–4: **2 puntos de enfoque.

• **Niveles 5–8: **3 puntos de enfoque.

• **Niveles 9–12: **4 puntos de enfoque.

• **Niveles 13–16: **5 puntos de enfoque.

• **Niveles 17–20: **6 puntos de enfoque.

Los recuperas tras un descanso corto o prolongado.', 1, NULL, NULL, 3, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('ojo:abilities:005', 'ojo', 'abilities', 'Estilo de Tiro Versátil (Nivel 1)', 'Passive/Free', '1 Enfoque', 'Daño', 'A partir del nivel 1, puedes elegir gastar un Punto de Enfoque para realizar una de las siguientes acciones.', 'A partir del nivel 1, puedes elegir gastar un Punto de Enfoque para realizar una de las siguientes acciones. Deberás completar un descanso corto antes de poder usar el mismo modificador de tiro de nuevo:

**Tiro de Precisión**

Una vez por turno, cuando impactas con un arma a distancia, añades tu modificador de Sabiduría al daño.

**Tiro Rápido**

Ignoras la propiedad *recarga* de ballestas ligeras y puedes sacar o guardar un arma a distancia como parte del ataque.

**Tiro de Control**

Cuando impactas, puedes reducir la velocidad del objetivo en 10 pies hasta el inicio de tu siguiente turno.', 1, NULL, NULL, 4, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('ojo:abilities:006', 'ojo', 'abilities', 'Disparo Especial (Nivel 2)', 'Passive/Free', '1 Enfoque (+1 al cambiar)', 'Control', 'A partir del nivel 2, puedes gastar 1 Punto de Enfoque para aplicar uno de estos efectos de manera pasiva por el resto del combate:', 'A partir del nivel 2, puedes gastar 1 Punto de Enfoque para aplicar uno de estos efectos de manera pasiva por el resto del combate:

• **Disparo Desarmante: **TS de Fuerza o suelta un objeto que lleve.

• **Disparo de Anclaje: **TS de Destreza o queda *reducido a velocidad 0∗ hasta el final de su siguiente turno.

• **Disparo Distractor: **el siguiente ataque contra el objetivo tiene ventaja.

Solo podrás tener uno de estos disparos activo a la vez. Puedes cambiarlo en medio del combate, pero deberás gastar un Punto de Enfoque adicional para hacerlo.', 2, '[["enfoque",1]]', NULL, 5, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('ojo:abilities:007', 'ojo', 'abilities', 'Legado del Arquero Perfecto (Nivel 1)', 'Passive/Free', '', 'Daño', 'Desde el nivel 1, tu cuerpo ha sido forjado para el tiro.', 'Desde el nivel 1, tu cuerpo ha sido forjado para el tiro. Cuando realizas un ataque con un arma a distancia, no provocas ataques de oportunidad por moverte antes de disparar ese turno. Además, el rango corto de tus armas a distancia aumenta en 30 pies.', 1, NULL, NULL, 6, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('ojo:abilities:008', 'ojo', 'abilities', 'Tiro Improvisado (Nivel 2)', 'Action', '', 'Daño', 'Cuando no tienes acceso a tu arma a distancia o estás en un entorno que impide su uso, puedes lanzar cualquier objeto pequeño que tengas a mano…', 'Cuando no tienes acceso a tu arma a distancia o estás en un entorno que impide su uso, puedes lanzar cualquier objeto pequeño que tengas a mano (monedas, bolígrafos, piedras, flechas sueltas) como acción de ataque. Estos proyectiles improvisados infligen **1d6 + tu modificador de Destreza** de daño perforante, usan tu competencia con armas marciales, y tienen un alcance de 20/60 pies. Su daño no puede incrementarse por rasgos que requieran un arma a distancia específica, pero sí por Puntos de Enfoque.

Además, si un enemigo te agarra o intenta reducirte a velocidad 0 mientras tienes un objeto a mano, puedes usar tu reacción para realizar un Tiro Improvisado contra él antes de que el agarre se complete.', 2, NULL, NULL, 7, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('ojo:abilities:009', 'ojo', 'abilities', 'Tiro Sostenido (Nivel 3)', 'Passive/Free', '1 Enfoque', 'Utilidad', 'A partir del nivel 3, cuando usas la acción de Atacar con un arma a distancia, puedes gastar 1 Punto de Enfoque para ignorar cobertura media durante…', 'A partir del nivel 3, cuando usas la acción de Atacar con un arma a distancia, puedes gastar 1 Punto de Enfoque para ignorar cobertura media durante ese turno. Al nivel 9, esto se extiende también a cobertura total.', 3, '[["enfoque",1]]', NULL, 8, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('ojo:abilities:010', 'ojo', 'abilities', 'Ataque Extra (Nivel 5)', 'Passive/Free', '', 'Daño', 'Empezando en el nivel 5, puedes atacar dos veces, en lugar de una, siempre que uses la acción de Atacar en tu turno.', 'Empezando en el nivel 5, puedes atacar dos veces, en lugar de una, siempre que uses la acción de Atacar en tu turno. El número de ataques aumenta a tres cuando alcanzas el nivel 11.', 5, NULL, NULL, 9, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('ojo:abilities:011', 'ojo', 'abilities', 'Punto Ciego (Nivel 6)', 'Reaction', '', 'Daño', 'A partir del nivel 6, cuando una criatura que puedas ver realiza un ataque contra un aliado a 60 pies de ti, puedes usar tu reacción para disparar un…', 'A partir del nivel 6, cuando una criatura que puedas ver realiza un ataque contra un aliado a 60 pies de ti, puedes usar tu reacción para disparar un proyectil que distrae al atacante. El atacante sufre **desventaja en esa tirada de ataque**. Debes tener tu arma a distancia empuñada. No gasta Puntos de Enfoque.', 6, NULL, NULL, 10, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('ojo:abilities:012', 'ojo', 'abilities', 'Flujo del Arquero (Nivel 7)', 'Passive/Free', '', 'Utilidad', 'Cuando reduces a 0 los puntos de golpe de una criatura con un ataque a distancia, recuperas 1 Punto de Enfoque.', 'Cuando reduces a 0 los puntos de golpe de una criatura con un ataque a distancia, recuperas 1 Punto de Enfoque. Este rasgo no puede activarse más de una vez por turno.', 7, NULL, NULL, 11, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('ojo:abilities:013', 'ojo', 'abilities', 'Disparo en Movimiento (Nivel 9)', 'Bonus Action', '1 Enfoque', 'Daño', 'A partir del nivel 9, puedes gastar 1 Punto de Enfoque para realizar un ataque a distancia como acción adicional inmediatamente después de usar la…', 'A partir del nivel 9, puedes gastar 1 Punto de Enfoque para realizar un ataque a distancia como acción adicional inmediatamente después de usar la acción de Correr o Retirada. Este ataque no sufre desventaja por el movimiento y no interrumpe tu desplazamiento.', 9, '[["enfoque",1]]', NULL, 12, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('ojo:abilities:014', 'ojo', 'abilities', 'El Instinto (Nivel 11)', 'Action', '1/descanso corto', 'Control', 'Tu percepción del campo de batalla alcanza un nivel casi sobrenatural.', 'Tu percepción del campo de batalla alcanza un nivel casi sobrenatural. A partir del nivel 11, tienes ventaja en las pruebas de **Sabiduría (Percepción)** y **Sabiduría (Averiguar Intenciones)**. Además, no puedes ser sorprendido mientras estés consciente.

Como acción, puedes concentrarte en una criatura que puedas ver. Durante 1 minuto, puedes detectar automáticamente si está mintiendo, si lleva intenciones hostiles ocultas, o si está usando disfraz o ilusión (la criatura realiza una TS de Carisma contra CD 8 + tu modificador de Sabiduría + tu bonificador de competencia). Este rasgo no requiere Puntos de Enfoque y se recarga tras un descanso corto o prolongado.', 11, '[["instinto",1]]', NULL, 13, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('ojo:abilities:015', 'ojo', 'abilities', 'Tiro a Ciegas (Nivel 13)', 'Action', '2 Enfoque', 'Daño', 'A partir del nivel 13, puedes gastar 2 Puntos de Enfoque para realizar un ataque a distancia contra una criatura que no puedas ver pero cuya posición…', 'A partir del nivel 13, puedes gastar 2 Puntos de Enfoque para realizar un ataque a distancia contra una criatura que no puedas ver pero cuya posición conozcas (por sonido, rastro mágico, u otro sentido). Si impactas, el daño ignora resistencias no mágicas. Si la criatura estaba invisible, deja de estarlo hasta el inicio de tu siguiente turno.', 13, '[["enfoque",2]]', NULL, 14, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('ojo:abilities:016', 'ojo', 'abilities', 'Precisión Letal (Nivel 15)', 'Passive/Free', '1 Enfoque', 'Daño', 'A partir del nivel 15, cuando impactas con un ataque a distancia al que hayas aplicado Tiro de Precisión, puedes gastar 1 Punto de Enfoque adicional…', 'A partir del nivel 15, cuando impactas con un ataque a distancia al que hayas aplicado Tiro de Precisión, puedes gastar 1 Punto de Enfoque adicional para convertir automáticamente ese impacto en un golpe crítico. Solo puedes usar este rasgo una vez por turno.

Además, tus críticos con armas a distancia añaden un dado de daño extra adicional (en total tres dados en lugar de dos).', 15, '[["enfoque",1]]', NULL, 15, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('ojo:abilities:017', 'ojo', 'abilities', 'Lluvia de Flechas (Nivel 17)', 'Action', '1/descanso prolongado', 'Daño', 'Una vez por descanso prolongado, como acción, puedes descargar un torrente de proyectiles sobre un área.', 'Una vez por descanso prolongado, como acción, puedes descargar un torrente de proyectiles sobre un área. Elige hasta **4 criaturas** dentro del alcance normal de tu arma a distancia. Realizas un ataque a distancia independiente contra cada una de ellas. Puedes gastar 1 Punto de Enfoque para añadir tu modificador de Sabiduría al daño de cada impacto en este ataque.', 17, '[["lluvia",1]]', NULL, 16, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('ojo:abilities:018', 'ojo', 'abilities', 'Disparo Inevitable (Nivel 20)', 'Action', '1/descanso prolongado', 'Daño', 'Has alcanzado la cima del arte del tiro.', 'Has alcanzado la cima del arte del tiro. Una vez por descanso prolongado, puedes declarar un **Disparo Inevitable** contra una criatura que puedas ver y que esté dentro del alcance de tu arma a distancia.

Este disparo no requiere tirada de ataque: **impacta automáticamente**. El daño se calcula normalmente, pero añade tu modificador de Sabiduría y tu bonificador de competencia al daño total. Si tienes activo un Disparo Especial, su efecto se aplica sin permitir tirada de salvación.

Si la criatura está oculta, invisible o tiene cobertura total, el Disparo Inevitable no puede usarse contra ella a menos que tengas activo **Tiro a Ciegas**.', 20, '[["inevitable",1]]', NULL, 17, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('ojo:abilities:019', 'ojo', 'abilities', 'Mejora de Puntuación de Característica', 'Passive/Free', '', 'Información', 'Cuando alcanzas los niveles 4, 8, 12, 16 y 19, puedes aumentar una puntuación de característica en 2 puntos, o dos puntuaciones de característica en…', 'Cuando alcanzas los niveles 4, 8, 12, 16 y 19, puedes aumentar una puntuación de característica en 2 puntos, o dos puntuaciones de característica en 1 punto cada una. No puedes superar 20 mediante este rasgo.', 1, NULL, NULL, 18, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('ojo:abilities:020', 'ojo', 'abilities', 'Sentido del Peligro (Nivel 2)', 'Passive/Free', '', 'Defensa', 'Tienes ventaja en las tiradas de salvación de Destreza contra efectos que puedas ver, como trampas y conjuros.', 'Tienes ventaja en las tiradas de salvación de Destreza contra efectos que puedas ver, como trampas y conjuros. Para ganar este beneficio no debes estar cegado, ensordecido ni incapacitado.', 2, NULL, NULL, 19, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('ojo:abilities:021', 'ojo', 'abilities', 'Evasión (Nivel 7)', 'Passive/Free', '', 'Defensa', 'Cuando estás sujeto a un efecto que te permite hacer una tirada de salvación de Destreza para recibir solo la mitad de daño, en su lugar no recibes…', 'Cuando estás sujeto a un efecto que te permite hacer una tirada de salvación de Destreza para recibir solo la mitad de daño, en su lugar no recibes daño si la tirada de salvación es exitosa y solo la mitad si es un fracaso.', 7, NULL, NULL, 20, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('ojo:abilities:022', 'ojo', 'abilities', 'Indomable (Nivel 9)', 'Passive/Free', '', 'Utilidad', 'Puedes volver a tirar una tirada de salvación que hayas fallado.', 'Puedes volver a tirar una tirada de salvación que hayas fallado. Si lo haces, debes usar la nueva tirada. No puedes volver a usar este rasgo hasta que hayas realizado un descanso prolongado.', 9, '[["indomable",1]]', NULL, 21, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('ojo:abilities:023', 'ojo', 'abilities', 'Pureza del Enfoque (Nivel 10)', 'Passive/Free', '1 Enfoque', 'Defensa', 'Eres inmune a efectos de miedo y encantamiento mientras tengas al menos 1 Punto de Enfoque disponible.', 'Eres inmune a efectos de miedo y encantamiento mientras tengas al menos 1 Punto de Enfoque disponible. Si un aliado que puedas ver en un rango de 10 pies es afectado, puedes gastar un Punto de Enfoque como reacción, el efecto termina inmediatamente.', 10, '[["enfoque",1]]', NULL, 22, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('ojo:abilities:024', 'ojo', 'abilities', 'Superviviente (Nivel 18)', 'Passive/Free', '', 'Curación', 'Al principio de cada uno de tus turnos, si tienes la mitad o menos de tus Puntos de Golpe máximos, recuperas Puntos de Golpe igual a 5 + tu…', 'Al principio de cada uno de tus turnos, si tienes la mitad o menos de tus Puntos de Golpe máximos, recuperas Puntos de Golpe igual a **5 + tu modificador de Constitución**. No puedes ganar este beneficio si tienes 0 Puntos de Golpe.', 18, NULL, NULL, 23, 1735689600000);

-- Xi Han (monje)
INSERT INTO characters (id, character_name, player_name, class_name, short_class, theme_color, level, spell_levels_json, updated_at) VALUES ('monje', 'Xi Han', '', 'Monje de los Diez Anillos', 'Monje · Diez Anillos', '#d9534f', 1, NULL, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('monje:ki', 'monje', 'Puntos de ki (= nivel de monje)', 1, 10, 'Descanso corto', 2, '[1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20]', 0, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('monje:anillos', 'monje', 'Anillos invocados (1 por combate)', 1, 1, 'Descanso corto', 1, NULL, 1, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('monje:integridad', 'monje', 'Integridad del Portador de la Noche', 1, 1, 'Descanso largo', 6, NULL, 2, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('monje:imagen', 'monje', 'Imagen de Reconstrucción', 1, 1, 'Descanso largo', 13, NULL, 3, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('monje:zero', 'monje', 'Zero Fallas', 1, 1, 'Descanso largo', 15, NULL, 4, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('monje:abilities:001', 'monje', 'abilities', 'Rasgos de Clase', 'Passive/Free', '', 'Información', 'Como monje, ganas los siguientes rasgos de clase.', 'Como monje, ganas los siguientes rasgos de clase.', 1, NULL, NULL, 0, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('monje:abilities:002', 'monje', 'abilities', 'Puntos de Golpe', 'Passive/Free', '', 'Información', 'Dado de Golpe: 1d8 por nivel de monje.', '• **Dado de Golpe: **1d8 por nivel de monje.

• **Puntos de Golpe en primer nivel: **8 + tu modificador de Constitución.

• **Puntos de Golpe a niveles superiores: **1d8 (o 5) + tu modificador de Constitución por cada nivel de monje después del primero.', 1, NULL, NULL, 1, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('monje:abilities:003', 'monje', 'abilities', 'Competencias', 'Passive/Free', '', 'Información', 'Armadura: ninguna.', '• **Armadura: **ninguna.

• **Armas: **armas simples, espadas cortas.

• **Herramientas: **elige un instrumento musical.

• **Tiradas de Salvación: **Fuerza, Destreza.

• **Habilidades: **elige dos entre Acrobacias, Atletismo, Averiguar Intenciones, Historia, Religión y Sigilo.', 1, NULL, NULL, 2, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('monje:abilities:004', 'monje', 'abilities', 'Defensa sin Armadura', 'Passive/Free', '', 'Defensa', 'Siempre que no uses armadura y no lleves escudo, tu CA es igual a 11 + tu modificador de Destreza + tu modificador de Sabiduría.', 'Siempre que no uses armadura y no lleves escudo, tu CA es igual a **11 + tu modificador de Destreza + tu modificador de Sabiduría**.', 1, NULL, NULL, 3, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('monje:abilities:005', 'monje', 'abilities', 'Artes Marciales', 'Passive/Free', '', 'Daño', 'Puedes usar tu Destreza en lugar de tu Fuerza para las tiradas de ataque y daño de tus golpes sin armas y con armas de monje.', '• Puedes usar tu Destreza en lugar de tu Fuerza para las tiradas de ataque y daño de tus golpes sin armas y con armas de monje.

• Cuando uses la acción de Atacar en tu turno estando desarmado o usando un arma de monje, puedes realizar un ataque sin armas como acción adicional, siempre que no hayas usado una acción adicional ese turno.', 1, NULL, NULL, 4, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('monje:abilities:006', 'monje', 'abilities', 'Ki (Nivel 2)', 'Passive/Free', '', 'Utilidad', 'Tu entrenamiento te permite utilizar la energía mística del ki.', 'Tu entrenamiento te permite utilizar la energía mística del ki. Tu número de puntos de ki es igual a tu nivel de monje.

**CD de Salvación de Ki: **8 + tu bonificador de competencia + tu modificador de Sabiduría.', 2, NULL, NULL, 5, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('monje:abilities:007', 'monje', 'abilities', 'Ráfaga de Golpes', 'Bonus Action', '1 ki', 'Daño', 'Tras usar la acción de Atacar, puedes gastar 1 punto de ki para hacer dos ataques sin armas como acción adicional.', 'Tras usar la acción de Atacar, puedes gastar 1 punto de ki para hacer dos ataques sin armas como acción adicional.', 1, '[["ki",1]]', NULL, 6, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('monje:abilities:008', 'monje', 'abilities', 'Defensa Paciente', 'Bonus Action', '1 ki', 'Utilidad', 'Gasta 1 punto de ki para usar Esquivar como acción adicional.', 'Gasta 1 punto de ki para usar Esquivar como acción adicional.', 1, '[["ki",1]]', NULL, 7, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('monje:abilities:009', 'monje', 'abilities', 'Andar del Viento', 'Bonus Action', '1 ki', 'Utilidad', 'Gasta 1 punto de ki para usar Retirada o Carrera como acción adicional y duplicar tu distancia de salto durante el turno.', 'Gasta 1 punto de ki para usar Retirada o Carrera como acción adicional y duplicar tu distancia de salto durante el turno.', 1, '[["ki",1]]', NULL, 8, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('monje:abilities:010', 'monje', 'abilities', 'Movimiento sin Armadura (Nivel 2)', 'Passive/Free', '', 'Utilidad', 'Tu velocidad aumenta en 10 pies mientras no uses armadura ni escudo.', 'Tu velocidad aumenta en 10 pies mientras no uses armadura ni escudo. Esta bonificación aumenta con el nivel. A partir del **nivel 9∗*, puedes moverte por superficies verticales y líquidos durante tu turno sin caer.', 2, NULL, NULL, 9, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('monje:abilities:011', 'monje', 'abilities', 'Desviar Proyectiles (Nivel 3)', 'Reaction', '1 ki para devolver', 'Defensa', 'Puedes usar tu reacción para reducir el daño de un ataque a distancia en 10 + tu modificador de Destreza + tu nivel de monje.', 'Puedes usar tu reacción para reducir el daño de un ataque a distancia en **10 + tu modificador de Destreza + tu nivel de monje**. Si reduces el daño a 0, puedes atrapar el proyectil y gastar 1 punto de ki para devolverlo como parte de la misma reacción.', 3, NULL, NULL, 10, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('monje:abilities:012', 'monje', 'abilities', 'Linaje de los Diez Anillos (Nivel 1)', 'Action', '1 por combate', 'Defensa', 'Puedes invocar tus anillos como una acción, incluso si estás hechizado, asustado o paralizado.', 'Puedes invocar tus anillos como una acción, incluso si estás hechizado, asustado o paralizado. Al invocarlos, obtienes **PG temporales iguales a tu nivel de monje**. Una vez desterrados, no pueden volver a invocarse hasta el final del combate. Mientras estén equipados, eres inmune a *orden imperiosa* y no puedes ser desarmado.', 1, '[["anillos",1]]', NULL, 11, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('monje:abilities:013', 'monje', 'abilities', 'Rotación Inmediata (Nivel 2)', 'Bonus Action', '1 ki', 'Utilidad', 'Gasta 1 punto de ki para intercambiar posición con un aliado a 10 pies como acción adicional.', 'Gasta 1 punto de ki para intercambiar posición con un aliado a 10 pies como acción adicional. Ambos ganan **(5 + tu bonificador de competencia) PG temporales**. Este rasgo no activa reacciones basadas en movimiento ni genera ataques de oportunidad.', 2, '[["ki",1]]', NULL, 12, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('monje:abilities:014', 'monje', 'abilities', 'La Técnica Incandescente (Nivel 3)', 'Passive/Free', '1 ki (+2 ki)', 'Daño', 'Cuando impactas con un ataque de Ráfaga de Golpes, puedes gastar 1 punto de ki para aplicar uno de los siguientes efectos:', 'Cuando impactas con un ataque de Ráfaga de Golpes, puedes gastar 1 punto de ki para aplicar uno de los siguientes efectos:

• TS de Destreza o queda tumbado y recibe la mitad del daño nuevamente.

• TS de Fuerza o es empujado 15 pies y queda cegado por 1 turno.

• No puede hacer reacciones y tiene desventaja en su siguiente ataque.

• Si el objetivo tiene todos sus PG, puedes gastar 2 puntos de ki adicionales para añadir un dado de artes marciales al daño.', 3, '[["ki",1]]', NULL, 13, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('monje:abilities:015', 'monje', 'abilities', 'Golpe de Influencia (Nivel 4)', 'Passive/Free', '1 ki', 'Daño', 'Al asestar un crítico, tienes ventaja en el siguiente ataque contra ese objetivo y recuperas 1 punto de ki.', 'Al asestar un crítico, tienes ventaja en el siguiente ataque contra ese objetivo y recuperas 1 punto de ki. Si fallas ese ataque con ventaja, recibes 1d10 de daño.

Además, puedes gastar 1 punto de ki para establecer una **conexión psíquica** con una criatura consciente a 30 pies durante 1 hora. Mientras el vínculo esté activo, ambos pueden comunicarse telepáticamente sin necesidad de palabras, gestos ni línea de visión. La comunicación es bidireccional y no depende de un idioma común.', 4, NULL, NULL, 14, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('monje:abilities:016', 'monje', 'abilities', 'Fragmentar Escudo de Mentiras (Nivel 5)', 'Passive/Free', '1 ki (ignorar −)', 'Daño', 'Tu habilidad para leer intenciones y anticipar movimientos te da ventaja táctica en combate.', 'Tu habilidad para leer intenciones y anticipar movimientos te da ventaja táctica en combate. Al inicio de cada turno, observas a un objetivo que puedas ver y evalúas su estado:

• **Si el objetivo ha fallado alguna tirada de salvación o tirada de ataque este combate: **+2 a tus tiradas de ataque contra él (+3 al nivel 15).

• **Si el objetivo aún no ha fallado ninguna tirada este combate: **–1 a tus tiradas de ataque contra él, porque sus defensas están intactas.

Puedes gastar **1 punto de ki** para ignorar el penalizador negativo durante tu turno. Al nivel 15, el bonificador positivo aumenta a +3 y el penalizador a –2.

*Nota de diseño: este rasgo premia la paciencia táctica. Atacar a un enemigo que ya ha tropezado es más fácil; hacerlo cuando todavía está en plena forma es genuinamente más difícil.*', 5, NULL, NULL, 15, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('monje:abilities:017', 'monje', 'abilities', 'Integridad del Portador de la Noche (Nivel 6)', 'Action', '3 ki · 1/descanso prolongado', 'Curación', 'Como acción, gasta 3 puntos de ki para curarte 3 × tu nivel de monje PG.', 'Como acción, gasta 3 puntos de ki para curarte **3 × tu nivel de monje** PG. Puedes usar este rasgo una vez por descanso prolongado.

Además, cuando te encuentras en penumbra u oscuridad, puedes teletransportarte como acción adicional hasta **60 pies** a un espacio desocupado que también esté en penumbra u oscuridad. Tienes ventaja en el primer ataque cuerpo a cuerpo que realices antes de finalizar ese turno.', 6, '[["ki",3],["integridad",1]]', NULL, 16, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('monje:abilities:018', 'monje', 'abilities', 'Capa Espectral (Nivel 11)', 'Bonus Action', '1 ki/turno · 3 ki invisibilidad', 'Daño', 'Tu dominio de las sombras se extiende más allá de tu propio cuerpo: puedes darles forma y usarlas como armas.', 'Tu dominio de las sombras se extiende más allá de tu propio cuerpo: puedes darles forma y usarlas como armas.

**Crear zona de penumbra. **Como acción adicional, puedes extender tu ki para crear una zona de **penumbra artificial** en un área de 10 pies de radio centrada en un punto que puedas ver dentro de **60 pies**. Esta penumbra dura hasta el inicio de tu siguiente turno y puede superponerse a luz no mágica atenuándola. Puedes mantenerla activa gastando 1 punto de ki al inicio de cada turno.

**Daño escalado por zonas de penumbra. **Cuando realizas un ataque, añades **1d8 de daño de oscuridad** por cada zona de penumbra (tuya o natural) que exista dentro de **30 pies** de ti en el momento del ataque. El máximo de dados acumulables es igual a tu bonificador de competencia.

**Inmunidad a la penumbra. **No sufres ningún penalizador por atacar, moverte o usar habilidades estando en penumbra u oscuridad. Las tiradas de ataque contra ti en esas condiciones no obtienen ventaja por falta de visibilidad.

**Invisibilidad. **Puedes gastar 3 puntos de ki para volverte invisible hasta el inicio de tu siguiente turno. Si estás en penumbra u oscuridad cuando usas este rasgo, la invisibilidad dura hasta que ataques o lances un conjuro, sin límite de turnos.', 11, NULL, NULL, 17, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('monje:abilities:019', 'monje', 'abilities', 'Imagen de Reconstrucción (Nivel 13)', 'Passive/Free', '4 ki · 1/descanso prolongado', 'Daño', 'Cuando impactas con un ataque, puedes gastar 4 puntos de ki para implantar energía latente en el objetivo.', 'Cuando impactas con un ataque, puedes gastar 4 puntos de ki para implantar energía latente en el objetivo. Esta energía permanece durante un número de días igual a tu nivel de monje.

**Requisito de implantación: **este rasgo solo puede usarse contra criaturas cuya puntuación de **Inteligencia, Sabiduría o Carisma** sea inferior a la tuya en al menos 2 puntos (a tu elección cuál comparar). Si el objetivo iguala o supera tu puntuación elegida, la energía latente solo puede activarse para infligir daño, no para reducir los PG a 0.

**Activación: **como acción, activas la energía latente. El objetivo realiza una **TS de Constitución (CD igual a tu CD de ki – 2)**:

• **Fallo: **sus PG se reducen a 1 y queda aturdido hasta el final de su siguiente turno.

• **Éxito: **recibe **10d10 de daño necrótico**.

• **Si el objetivo supera el requisito de stat: **en caso de fallo solo recibe **5d10 de daño necrótico**; no puede reducirse a 1 PG por este efecto.

Solo puedes tener a una criatura bajo este efecto al mismo tiempo. Puedes eliminar la energía de forma inofensiva sin gastar una acción. La energía se desvanece automáticamente si expira el tiempo. Debes completar un descanso prolongado antes de volver a usar este rasgo.', 13, '[["ki",4],["imagen",1]]', NULL, 18, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('monje:abilities:020', 'monje', 'abilities', 'Zero Fallas (Nivel 15)', 'Passive/Free', '', 'Defensa', 'Si tus PG se reducen a 0, empujas a todas las criaturas a 5 pies (10 pies) y tus PG pasan a 1 + triple del número de enemigos empujados.', 'Si tus PG se reducen a 0, empujas a todas las criaturas a 5 pies (10 pies) y tus PG pasan a **1 + triple del número de enemigos empujados**. Debes completar un descanso prolongado antes de volver a usar este rasgo.', 15, '[["zero",1]]', NULL, 19, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('monje:abilities:021', 'monje', 'abilities', 'Rayo Oportunista (Nivel 17)', 'Reaction', '', 'Daño', 'Cuando una criatura a 5 pies es golpeada por otra criatura, puedes usar tu reacción para hacer un ataque cuerpo a cuerpo que inflige daño de rayo.', 'Cuando una criatura a 5 pies es golpeada por otra criatura, puedes usar tu reacción para hacer un ataque cuerpo a cuerpo que inflige daño de rayo.', 17, NULL, NULL, 20, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('monje:abilities:022', 'monje', 'abilities', 'Estilo Demoníaco (Nivel 20)', 'Reaction', '', 'Daño', 'Cuando recibes daño cuerpo a cuerpo, puedes usar tu reacción para atacar al enemigo más cercano.', 'Cuando recibes daño cuerpo a cuerpo, puedes usar tu reacción para atacar al enemigo más cercano. El ataque es **crítico automático**, salvo que el objetivo sea inmune al daño psíquico, en cuyo caso recibirá la mitad del daño. Si el objetivo muere por este ataque, recuperas el uso de tu reacción para el resto del enfrentamiento.', 20, NULL, NULL, 21, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('monje:abilities:023', 'monje', 'abilities', 'Mejora de Puntuación de Característica', 'Passive/Free', '', 'Información', 'Niveles 4, 8, 12, 16 y 19.', 'Niveles 4, 8, 12, 16 y 19.', 1, NULL, NULL, 22, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('monje:abilities:024', 'monje', 'abilities', 'Caída Lenta (Nivel 4)', 'Reaction', '', 'Utilidad', 'Puedes usar tu reacción mientras caes para reducir el daño por caída en una cantidad igual a tu nivel de monje × 5∗.', 'Puedes usar tu reacción mientras caes para reducir el daño por caída en una cantidad igual a **tu nivel de monje × 5∗*.', 4, NULL, NULL, 23, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('monje:abilities:025', 'monje', 'abilities', 'Ataque Extra (Nivel 5)', 'Passive/Free', '', 'Daño', 'Atacas dos veces al usar la acción de Atacar.', 'Atacas dos veces al usar la acción de Atacar.', 5, NULL, NULL, 24, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('monje:abilities:026', 'monje', 'abilities', 'Golpe Aturdidor (Nivel 5)', 'Passive/Free', '1 ki', 'Control', 'Gasta 1 punto de ki cuando impactas para forzar una TS de Constitución o el objetivo queda aturdido y recibe +1d8 de daño de trueno.', 'Gasta 1 punto de ki cuando impactas para forzar una TS de Constitución o el objetivo queda aturdido y recibe **+1d8 de daño de trueno**.', 5, '[["ki",1]]', NULL, 25, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('monje:abilities:027', 'monje', 'abilities', 'Golpes Potenciados con Ki (Nivel 6)', 'Passive/Free', '', 'Defensa', 'Tus ataques con los anillos cuentan como mágicos para superar resistencias e inmunidades.', 'Tus ataques con los anillos cuentan como mágicos para superar resistencias e inmunidades.', 6, NULL, NULL, 26, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('monje:abilities:028', 'monje', 'abilities', 'Evasión (Nivel 7)', 'Passive/Free', '', 'Defensa', 'No recibes daño con una TS de Destreza exitosa; recibes la mitad si fallas.', 'No recibes daño con una TS de Destreza exitosa; recibes la mitad si fallas.', 7, NULL, NULL, 27, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('monje:abilities:029', 'monje', 'abilities', 'Quietud de la Mente (Nivel 7)', 'Action', '', 'Defensa', 'Usa tu acción para terminar efectos de encantado o asustado sobre ti.', 'Usa tu acción para terminar efectos de encantado o asustado sobre ti.', 7, NULL, NULL, 28, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('monje:abilities:030', 'monje', 'abilities', 'Pureza del Cuerpo (Nivel 10)', 'Passive/Free', '', 'Defensa', 'Eres inmune a enfermedad y veneno.', 'Eres inmune a enfermedad y veneno.', 10, NULL, NULL, 29, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('monje:abilities:031', 'monje', 'abilities', 'Alma de Guerrero (Nivel 10)', 'Passive/Free', '5 ki', 'Daño', 'Puedes gastar 5 puntos de ki para adoptar la postura de guerrero.', 'Puedes gastar 5 puntos de ki para adoptar la **postura de guerrero**. Mientras la mantengas, inflinges el doble de daño pero recibes también el doble de daño. Debes gastar 1 punto de ki para terminarla. Si no tienes ki suficiente, reduces tus PG en 1d8 para salir. Solo puedes abandonar la postura al inicio de tu turno; sufrir cualquier condición también la termina.', 10, '[["ki",5]]', NULL, 30, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('monje:abilities:032', 'monje', 'abilities', 'Lengua del Sol y la Luna (Nivel 13)', 'Passive/Free', '', 'Utilidad', 'Entiendes cualquier idioma hablado.', 'Entiendes cualquier idioma hablado. Además, cualquier criatura capaz de entender un idioma puede comprender lo que dices.', 13, NULL, NULL, 31, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('monje:abilities:033', 'monje', 'abilities', 'Alma Diamantina (Nivel 14)', 'Passive/Free', '1 ki', 'Utilidad', 'Tienes competencia en todas las tiradas de salvación.', 'Tienes competencia en todas las tiradas de salvación. Puedes gastar 1 punto de ki para repetir una TS fallida y quedarte con el segundo resultado.', 14, '[["ki",1]]', NULL, 32, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('monje:abilities:034', 'monje', 'abilities', 'Cuerpo Imperecedero (Nivel 15)', 'Passive/Free', '', 'Utilidad', 'No sufres penalizadores por vejez ni necesitas comida o agua.', 'No sufres penalizadores por vejez ni necesitas comida o agua.', 15, NULL, NULL, 33, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('monje:abilities:035', 'monje', 'abilities', 'Puños de Furia (Nivel 17)', 'Passive/Free', '', 'Daño', 'Obtienes ventaja en tus tiradas de ataque si golpeas más de dos veces al mismo objetivo en el turno, o si has fallado dos ataques en ese mismo turno.', 'Obtienes ventaja en tus tiradas de ataque si golpeas más de dos veces al mismo objetivo en el turno, o si has fallado dos ataques en ese mismo turno.', 17, NULL, NULL, 34, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('monje:abilities:036', 'monje', 'abilities', 'Cuerpo Vacío (Nivel 18)', 'Passive/Free', '4 ki / 8 ki', 'Daño', 'Gasta 4 puntos de ki para volverte invisible durante 1 minuto y obtener resistencia a todo daño excepto fuerza.', 'Gasta 4 puntos de ki para volverte invisible durante 1 minuto y obtener resistencia a todo daño excepto fuerza. Además, puedes gastar 8 puntos de ki para aumentar tu rango de ataque en 5 pies durante 1 minuto, permitiéndote golpear a un enemigo a través de una pared siempre que al menos uno de tus aliados pueda ver al objetivo.', 18, NULL, NULL, 35, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('monje:abilities:037', 'monje', 'abilities', 'Perfección de Uno Mismo (Nivel 20)', 'Passive/Free', '', 'Utilidad', 'Al tirar iniciativa sin puntos de ki, recuperas 4 puntos de ki.', 'Al tirar iniciativa sin puntos de ki, recuperas 4 puntos de ki. Si tienes más de 10 puntos de ki, obtienes PG temporales iguales a tu nivel + bonificador de competencia.', 20, NULL, NULL, 36, 1735689600000);

-- Oscar Diaz (guerrero)
INSERT INTO characters (id, character_name, player_name, class_name, short_class, theme_color, level, spell_levels_json, updated_at) VALUES ('guerrero', 'Oscar Diaz', '', 'Guerrero Mutante', 'Guerrero · Gen-X', '#3b9ae1', 1, NULL, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('guerrero:cargas', 'guerrero', 'Cargas de la Forma activa', 4, 4, 'Descanso corto', 1, NULL, 0, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('guerrero:energias', 'guerrero', 'Nuevas Energías', 1, 1, 'Descanso corto', 1, NULL, 1, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('guerrero:oleada', 'guerrero', 'Oleada de Acción (2 a nv. 17)', 0, 1, 'Descanso corto', 2, '[0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,2,2,2,2]', 2, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('guerrero:indomable', 'guerrero', 'Indomable', 0, 1, 'Descanso largo', 9, '[0,0,0,0,0,0,0,0,1,1,1,1,2,2,2,2,3,3,3,3]', 3, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('guerrero:sobrecarga', 'guerrero', 'Sobrecarga (Forma Definitiva)', 1, 1, 'Descanso largo', 20, NULL, 4, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('guerrero:abilities:001', 'guerrero', 'abilities', 'Rasgos de Clase', 'Passive/Free', '', 'Información', 'Como guerrero, ganas los siguientes rasgos de clase.', 'Como guerrero, ganas los siguientes rasgos de clase.', 1, NULL, NULL, 0, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('guerrero:abilities:002', 'guerrero', 'abilities', 'Puntos de Golpe', 'Passive/Free', '', 'Información', 'Dado de Golpe: 1d10 por nivel de guerrero.', '• **Dado de Golpe: **1d10 por nivel de guerrero.

• **Puntos de Golpe en primer nivel: **10 + tu modificador de Constitución.

• **Puntos de Golpe a niveles superiores: **1d10 (o 6) + tu modificador de Constitución por cada nivel de guerrero después del primer nivel.', 1, NULL, NULL, 1, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('guerrero:abilities:003', 'guerrero', 'abilities', 'Competencias', 'Passive/Free', '', 'Información', 'Armadura: todas las armaduras, escudos.', '• **Armadura: **todas las armaduras, escudos.

• **Armas: **armas simples, armas marciales, Formas Gen-X.

• **Herramientas: **ninguna.

• **Tiradas de Salvación: **Fuerza, Constitución.

• **Habilidades: **escoge dos entre Acrobacias, Atletismo, Averiguar Intenciones, Historia, Intimidación, Trato con Animales, Percepción y Supervivencia.', 1, NULL, NULL, 2, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('guerrero:abilities:004', 'guerrero', 'abilities', 'Estilo de Combate (Nivel 1)', 'Passive/Free', '', 'Utilidad', 'Adoptas un estilo particular de combate como especialidad.', 'Adoptas un estilo particular de combate como especialidad. Elige una de las siguientes opciones. No puedes escoger el mismo Estilo de Combate más de una vez.

**A Distancia**

Ganas +2 a las tiradas de ataque con armas a distancia.

**Defensa**

Mientras lleves puesta una armadura, ganas +1 a la CA.

**Duelista**

Cuando llevas un arma cuerpo a cuerpo en una mano y ningún arma más, ganas +2 a las tiradas de daño con esa arma.

**Lucha con Arma a Dos Manos**

Cuando obtienes un 1 o un 2 en un dado de daño con un arma a dos manos, puedes volver a tirar el dado y usar la nueva tirada, incluso si vuelve a ser un 1 o un 2.

**Protección**

Cuando una criatura que puedas ver ataca a un objetivo que no seas tú y esté a 5 pies de ti, puedes usar tu reacción para imponer desventaja en esa tirada de ataque. Debes estar usando un escudo.

**Lucha con Dos Armas**

Cuando luchas con el estilo de lucha de dos armas, puedes añadir tu modificador de característica al daño del segundo ataque.', 1, NULL, NULL, 3, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('guerrero:abilities:005', 'guerrero', 'abilities', 'Nuevas Energías (Nivel 1)', 'Bonus Action', '1/descanso corto', 'Curación', 'Tienes una capacidad de aguante limitada.', 'Tienes una capacidad de aguante limitada. En tu turno, puedes usar una acción adicional para ganar PG igual a **1d10 + tu nivel de guerrero**. Debes completar un descanso corto o prolongado antes de volver a usarlo.', 1, '[["energias",1]]', NULL, 4, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('guerrero:abilities:006', 'guerrero', 'abilities', 'Oleada de Acción (Nivel 2)', 'Passive/Free', '1/descanso corto', 'Utilidad', 'Puedes presionarte más allá de tus límites.', 'Puedes presionarte más allá de tus límites. En tu turno, puedes tomar una acción adicional además de tu acción normal y posible acción adicional. Debes completar un descanso corto o prolongado antes de volver a usarlo. A partir del nivel 17 puedes usarlo dos veces antes de descansar, pero solo una vez por turno.', 2, '[["oleada",1]]', NULL, 5, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('guerrero:abilities:007', 'guerrero', 'abilities', 'Potencial del Gen-X (Nivel 1)', 'Bonus Action', 'Acción o acción adicional', 'Daño', 'El Gen-X en tu ADN te permite manifestar armas hechas de energía sólida llamadas Formas Gen-X.', 'El Gen-X en tu ADN te permite manifestar armas hechas de energía sólida llamadas **Formas Gen-X**. Como acción o acción adicional, conjuras una Forma Gen-X directamente en tu mano, elegida de la tabla de Formas Gen-X. Esta arma no puede ser arrojada (salvo el Tridente de Plasma), ni soltada voluntaria o involuntariamente.

Mientras blandas una Forma Gen-X eres competente con ella y el daño se calcula siempre con tu modificador de **Fuerza**, independientemente del tipo de arma. Los ataques con Formas Gen-X se consideran mágicos. Los dados marcados con ∗ indican el daño al usarse a dos manos.', 1, NULL, NULL, 6, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('guerrero:abilities:008', 'guerrero', 'abilities', 'Sistema de Cargas de Forma (Nivel 1)', 'Passive/Free', '1 Carga por ataque', 'Daño', 'Cada Forma Gen-X tiene un límite de Cargas antes de que la energía que la sostiene se agote y se disipe temporalmente.', 'Cada Forma Gen-X tiene un límite de **Cargas** antes de que la energía que la sostiene se agote y se disipe temporalmente. Las Cargas representan cuántas veces puedes atacar con esa Forma antes de tener que cambiar.

• **Armas de 1 dado de daño (1d6, 1d8): **4 Cargas.

• **Armas de 1 dado grande (1d10, 1d12): **3 Cargas.

• **Armas de 2 dados (2d6): **2 Cargas.

Cada vez que realizas un ataque con una Forma Gen-X, gastas 1 Carga. Cuando una Forma se queda sin Cargas, se disolverá automáticamente al final de tu turno. No puedes volver a conjurar esa misma Forma durante el combate actual.

**Cambio de Forma: **conjurar una nueva Forma Gen-X no gasta acción si ya tienes una Forma activa que todavía tiene Cargas. Si la Forma se ha disuelto, sí requiere una acción o acción adicional. Puedes tener un máximo de una Forma Gen-X activa a la vez.

**Recuperación de Cargas: **todas las Cargas se recuperan al final del combate o tras un descanso corto.

*Nota de diseño: las Cargas no miden resistencia física sino la estabilidad de la energía en esa configuración. Cambiar de Forma no es un sacrificio táctico obligatorio, sino una herramienta para adaptarse a la situación. Usar todas las Cargas de un arma de 2d6 con 2 ataques contundentes puede ser la decisión correcta en un turno; pasar a una Forma de control en el siguiente puede serlo en el turno siguiente.*', 1, NULL, NULL, 7, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('guerrero:abilities:009', 'guerrero', 'abilities', 'Tabla de Formas Gen-X', 'Passive/Free', '', 'Información', 'Las siguientes son las Formas disponibles.', 'Las siguientes son las Formas disponibles. Las armas marcadas con ∗ en el dado de daño pueden usarse a una o dos manos (1 mano / 2 manos).

**Espada Larga**: Tipo de Daño: Cortante · Dado: 1d8 / 1d10∗ · Alcance: 5 pies · Rasgo Pasivo: Cada golpe exitoso reduce la velocidad del objetivo en 5 pies hasta tu siguiente turno. · Rol: Control
**Hacha de Guerra**: Tipo de Daño: Cortante · Dado: 1d8 / 1d10∗ · Alcance: 5 pies · Rasgo Pasivo: Al golpear, puedes forzar una TS de Fuerza o el objetivo es empujado 5 pies. · Rol: Presión
**Mazo de Guerra**: Tipo de Daño: Contundente · Dado: 1d8 / 1d10∗ · Alcance: 5 pies · Rasgo Pasivo: Ignora resistencia al daño contundente. Críticos aturden al objetivo hasta el fin de su turno. · Rol: Anti-armadura
**Martillo de Guerra**: Tipo de Daño: Contundente · Dado: 1d8 / 1d10∗ · Alcance: 5 pies · Rasgo Pasivo: Al asestar crítico, el objetivo no puede usar reacciones hasta el inicio de tu siguiente turno. · Rol: Supresión
**Lanza de Energía**: Tipo de Daño: Perforante · Dado: 1d6 / 1d8∗ · Alcance: 5/10 pies · Rasgo Pasivo: Puedes atacar a criaturas a 10 pies sin desventaja. Al impactar al mismo objetivo dos veces seguidas, ignora su bonificador de CA por armadura. · Rol: Penetración
**Glaive de Fuerza**: Tipo de Daño: Cortante · Dado: 1d10 · Alcance: 10 pies · Rasgo Pasivo: Al inicio de tu turno, puedes dañar a una criatura a 10 pies como reacción si entra en tu alcance. · Rol: Zona de control
**Mandoble Radiante**: Tipo de Daño: Cortante · Dado: 2d6 · Alcance: 5 pies · Rasgo Pasivo: Al impactar, puedes gastar tu acción adicional para hacer un segundo ataque con este arma sin bonificador de característica al daño. · Rol: Daño bruto
**Espadón Gamma**: Tipo de Daño: Cortante · Dado: 2d6 · Alcance: 5 pies · Rasgo Pasivo: Si impactas al mismo objetivo en dos ataques consecutivos en el mismo turno, el tercer ataque (si existe) es crítico automático. · Rol: Acumulación
**Mazo Sísmico**: Tipo de Daño: Contundente · Dado: 2d6 · Alcance: 5 pies · Rasgo Pasivo: Al impactar, cada criatura a 5 pies del objetivo (excepto tú) recibe 1d4 de daño contundente. · Rol: Área
**Tridente de Plasma**: Tipo de Daño: Perforante · Dado: 1d6 · Alcance: 5/20 pies · Rasgo Pasivo: Puede arrojarse hasta 20 pies. Al impactar a distancia, el objetivo debe superar una TS de Destreza o quedar tumbado. · Rol: Lanzamiento', 1, NULL, NULL, 8, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('guerrero:abilities:010', 'guerrero', 'abilities', 'Arquetipos de Daño y sus Rasgos', 'Passive/Free', '', 'Información', 'El tipo de daño de la Forma Gen-X activa determina rasgos pasivos adicionales y cómo interactúan tus críticos con el objetivo.', 'El tipo de daño de la Forma Gen-X activa determina rasgos pasivos adicionales y cómo interactúan tus críticos con el objetivo. Estos rasgos se aplican automáticamente mientras la Forma esté equipada.

**Cortante**: Rasgo Pasivo General: Ventaja en ataques contra criaturas con armadura media o ligera. · Interacción con Crítico (niveles 3/15): Crítico Mejorado/Superior: añade 1d6 de daño de hemorragia al inicio del turno del objetivo durante 1 turno.
**Contundente**: Rasgo Pasivo General: Ignora la mitad de la bonificación de CA por armadura (redondeado hacia abajo). · Interacción con Crítico (niveles 3/15): Crítico Mejorado/Superior: el objetivo pierde su reacción hasta el inicio de tu siguiente turno.
**Perforante**: Rasgo Pasivo General: Si el objetivo tiene CA alta (18+), obtienes +2 a la tirada de ataque. · Interacción con Crítico (niveles 3/15): Crítico Mejorado/Superior: el daño ignora toda resistencia y atraviesa inmunidades parciales.

*Los efectos de crítico de arquetipo son adicionales al daño de crítico normal y a los efectos de Crítico Mejorado/Superior.*', 1, NULL, NULL, 9, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('guerrero:abilities:011', 'guerrero', 'abilities', 'Crítico Mejorado (Nivel 3)', 'Passive/Free', '', 'Daño', 'Tus ataques con Formas Gen-X obtienen un crítico en tiradas de 19 o 20∗.', 'Tus ataques con Formas Gen-X obtienen un crítico en tiradas de **19 o 20∗*. Al obtener un crítico, aplica además el efecto de crítico del arquetipo de daño de tu Forma activa (ver tabla de Arquetipos de Daño).', 3, NULL, NULL, 10, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('guerrero:abilities:012', 'guerrero', 'abilities', 'Atleta Destacado (Nivel 7)', 'Passive/Free', '', 'Utilidad', 'Puedes añadir la mitad de tu bonificador de competencia (redondeando hacia arriba) a cualquier prueba de Fuerza, Destreza o Constitución que no use…', 'Puedes añadir la mitad de tu bonificador de competencia (redondeando hacia arriba) a cualquier prueba de Fuerza, Destreza o Constitución que no use ya tu bonificador de competencia.

Además, si observas o interactúas con una criatura fuera de combate durante al menos 1 minuto, el DM te dirá si **dos** de las siguientes características de esa criatura son iguales, inferiores o superiores a las tuyas: Fuerza, Destreza, Constitución, CA, PG actuales.', 7, NULL, NULL, 11, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('guerrero:abilities:013', 'guerrero', 'abilities', 'Estilo de Combate Adicional (Nivel 10)', 'Bonus Action', '', 'Utilidad', 'Escoges una segunda opción del rasgo Estilo de Combate.', 'Escoges una segunda opción del rasgo Estilo de Combate.

Además, como acción adicional en tu turno, puedes enaltecer la resolución de un compañero que pueda verte u oírte. Esa criatura gana **1d4 + tu modificador de Constitución** PG temporales.', 10, NULL, NULL, 12, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('guerrero:abilities:014', 'guerrero', 'abilities', 'Lectura de Combate (Nivel 11)', 'Passive/Free', '', 'Utilidad', 'Tu experiencia con múltiples configuraciones de energía te permite leer el campo de batalla con precisión.', 'Tu experiencia con múltiples configuraciones de energía te permite leer el campo de batalla con precisión. Al inicio de cada uno de tus turnos, si tienes una Forma Gen-X activa, obtienes uno de los siguientes beneficios automáticamente basado en el arquetipo de tu Forma:

• **Cortante: **+1d4 al daño de tu primer ataque del turno contra un objetivo que ya hayas dañado antes en este combate.

• **Contundente: **+1 a la CA hasta el inicio de tu siguiente turno si al menos una criatura hostil está a 5 pies.

• **Perforante: **+10 pies de movimiento este turno si te mueves hacia un objetivo que tenga CA 16 o superior.', 11, NULL, NULL, 13, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('guerrero:abilities:015', 'guerrero', 'abilities', 'Energía Mutante (Nivel 15)', 'Passive/Free', '', 'Daño', 'El daño de tus Formas Gen-X se convierte en daño radiante e ignora la resistencia a ese tipo.', 'El daño de tus Formas Gen-X se convierte en **daño radiante** e ignora la resistencia a ese tipo. Si el objetivo es inmune al daño radiante, recibe la mitad del daño en lugar de ninguno.

Adicionalmente, los efectos de arquetipo de tus críticos (ver tabla de Arquetipos de Daño) se amplifican:

• **Cortante: **el daño de hemorragia dura 2 turnos en lugar de 1.

• **Contundente: **el objetivo también pierde su acción adicional además de la reacción.

• **Perforante: **el daño ignora toda resistencia e inmunidad, incluidas las mágicas.', 15, NULL, NULL, 14, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('guerrero:abilities:016', 'guerrero', 'abilities', 'Crítico Superior (Nivel 15)', 'Passive/Free', '', 'Daño', 'Los ataques con tus Formas Gen-X obtienen un crítico en tiradas de 18 a 20∗.', 'Los ataques con tus Formas Gen-X obtienen un crítico en tiradas de **18 a 20∗*. Al asestar un crítico, te curas PG igual a tu bonificador de competencia. Si el objetivo muere a causa de ese golpe, duplica la curación.

Los efectos de crítico de arquetipo de Energía Mutante se aplican a todos los críticos a partir de este nivel.', 15, NULL, NULL, 15, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('guerrero:abilities:017', 'guerrero', 'abilities', 'Superviviente (Nivel 18)', 'Passive/Free', '', 'Curación', 'Al principio de cada uno de tus turnos, si tienes la mitad o menos de tus PG máximos, recuperas 5 + tu modificador de Constitución PG.', 'Al principio de cada uno de tus turnos, si tienes la mitad o menos de tus PG máximos, recuperas **5 + tu modificador de Constitución** PG. No puedes ganar este beneficio si tienes 0 PG.', 18, NULL, NULL, 16, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('guerrero:abilities:018', 'guerrero', 'abilities', 'Forma Definitiva (Nivel 20)', 'Passive/Free', 'Sobrecarga 1/descanso prolongado', 'Daño', 'Alcanzas el dominio total de tu potencial Gen-X.', 'Alcanzas el dominio total de tu potencial Gen-X. Ganas los siguientes beneficios permanentes:

• El número de Cargas de todas tus Formas Gen-X se duplica.

• Puedes tener **dos Formas Gen-X activas simultáneamente** (una en cada mano, siempre que ninguna sea a dos manos). Cada una mantiene sus propias Cargas y rasgos pasivos.

• Una vez por descanso prolongado, puedes declarar **Sobrecarga**: durante 1 minuto, todas tus Formas ignoran el límite de Cargas y sus rasgos pasivos se aplican aunque ya hayas agotado las Cargas.', 20, '[["sobrecarga",1]]', NULL, 17, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('guerrero:abilities:019', 'guerrero', 'abilities', 'Mejora de Puntuación de Característica', 'Passive/Free', '', 'Información', 'Niveles 4, 6, 8, 12, 14, 16 y 19.', 'Niveles 4, 6, 8, 12, 14, 16 y 19. Aumenta una puntuación de característica en 2 puntos, o dos en 1 punto cada una. No puedes superar 20.', 1, NULL, NULL, 18, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('guerrero:abilities:020', 'guerrero', 'abilities', 'Ataque Extra (Nivel 5)', 'Passive/Free', '', 'Daño', 'Puedes atacar dos veces al usar la acción de Atacar.', 'Puedes atacar dos veces al usar la acción de Atacar. Aumenta a tres ataques al nivel 11 y a cuatro al nivel 20.', 5, NULL, NULL, 19, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('guerrero:abilities:021', 'guerrero', 'abilities', 'Indomable (Nivel 9)', 'Passive/Free', '', 'Defensa', 'Puedes volver a tirar una tirada de salvación fallida.', 'Puedes volver a tirar una tirada de salvación fallida. Debes usar la nueva tirada. No puedes volver a usarlo hasta completar un descanso prolongado.', 9, '[["indomable",1]]', NULL, 20, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('guerrero:abilities:022', 'guerrero', 'abilities', 'Notas de Diseño — Sistema de Cargas', 'Passive/Free', '', 'Información', '¿Por qué no se repiten armas del mismo combate?', '**¿Por qué no se repiten armas del mismo combate?**

Mecánicamente, la energía de cada Forma se configura de manera única cada vez que se estabiliza. Una vez que esa configuración se agota en combate, replicarla requiere tiempo de reconfiguración que supera la duración del enfrentamiento. Esto garantiza que el guerrero siempre tiene que evaluar qué Forma usar y cuándo, sin que una sola opción domine toda la sesión.

**¿Cómo interactúa con Oleada de Acción?**

Oleada de Acción otorga una acción adicional. Los ataques de esa acción adicional también consumen Cargas normalmente. Esto significa que usar Oleada de Acción con un Espadón Gamma (2 Cargas) es una decisión de alto riesgo: agotarás esa Forma más rápido, pero el daño puede justificarlo en un turno decisivo.

**¿Cómo interactúa con Ataque Extra?**

Cada ataque individual consume 1 Carga. Con 4 ataques al nivel 20, un Mandoble Radiante (2 Cargas) se agota en medio turno. Esto presiona al jugador a considerar si quiere la potencia bruta del 2d6 o la sostenibilidad de una Forma de menor dado con más Cargas.', 1, NULL, NULL, 21, 1735689600000);

-- Sereveno Quilachoa (inhumano)
INSERT INTO characters (id, character_name, player_name, class_name, short_class, theme_color, level, spell_levels_json, updated_at) VALUES ('inhumano', 'Sereveno Quilachoa', '', 'Inhumano Cambiaformas', 'Druida · Inhumano', '#14b8a6', 1, NULL, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('inhumano:fs', 'inhumano', 'Usos de Forma Salvaje (según nivel)', 10, 10, 'Descanso largo', 1, NULL, 0, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('inhumano:movimiento', 'inhumano', 'Movimiento Perfecto (1 por combate)', 1, 1, 'Descanso corto', 13, NULL, 1, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('inhumano:instintos', 'inhumano', 'Instintos Primitivos', 1, 1, 'Descanso largo', 10, NULL, 2, 1735689600000);
INSERT INTO resources (id, character_id, name, current_val, max_base, reset_on, min_level, by_level_json, sort_order, updated_at) VALUES ('inhumano:metamorfosis', 'inhumano', 'Metamorfosis Verdadera', 1, 1, 'Descanso largo', 19, NULL, 3, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:abilities:001', 'inhumano', 'abilities', 'Rasgos de Clase', 'Passive/Free', '', 'Información', 'Como druida, ganas los siguientes rasgos de clase.', 'Como druida, ganas los siguientes rasgos de clase.', 1, NULL, NULL, 0, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:abilities:002', 'inhumano', 'abilities', 'Puntos de Golpe', 'Passive/Free', '', 'Información', 'Dado de Golpe: 1d8 por nivel de druida.', '• **Dado de Golpe: **1d8 por nivel de druida.

• **Puntos de Golpe en primer nivel: **8 + tu modificador de Constitución.

• **Puntos de Golpe a niveles superiores: **1d8 (o 5) + tu modificador de Constitución por cada nivel de druida después del primer nivel.', 1, NULL, NULL, 1, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:abilities:003', 'inhumano', 'abilities', 'Competencias', 'Passive/Free', '', 'Información', 'armadura ligera, armadura media, escudos (no de metal).', '• **Armadura: **armadura ligera, armadura media, escudos (no de metal).

• **Armas: **bastones, cimitarras, clavas, dagas, dardos, hoces, hondas, lanzas, mazas.

• **Tiradas de Salvación: **Inteligencia, Sabiduría.

• **Habilidades: **escoge dos entre Arcano, Averiguar Intenciones, Medicina, Naturaleza, Percepción, Religión, Supervivencia y Manejo de Animales.', 1, NULL, NULL, 2, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:abilities:004', 'inhumano', 'abilities', 'Lengua Druídica', 'Passive/Free', '', 'Información', 'Conoces el druídico, idioma secreto de los druidas.', 'Conoces el druídico, idioma secreto de los druidas. Tú y otros que lo conozcan advertís mensajes ocultos automáticamente. Otros necesitan una prueba de Sabiduría (Percepción) CD 15 para verlos, pero no pueden descifrarlos sin magia.', 1, NULL, NULL, 3, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:abilities:005', 'inhumano', 'abilities', 'Transmutación Salvaje (Nivel 1)', 'Action', '1 uso de Forma Salvaje', 'Utilidad', 'Puedes alterar parcialmente tu cuerpo usando tu Forma Salvaje.', 'Puedes alterar parcialmente tu cuerpo usando tu **Forma Salvaje**. Cada transmutación parcial afecta una zona específica y otorga los bonificadores de esa zona más los del animal elegido. Transmutar una zona requiere **1 acción** y consume **1 uso de Forma Salvaje**.

**Usos de Forma Salvaje por nivel:**

3 → 4 → 7 → 8 → 9 → 10 → 11 → 13 → 14 → 15 → 16 → 17 → 18 → 19 → 20 → 21 → 22 → 24 → 25 → 26

*Recuperas todos los usos tras un descanso prolongado, o la mitad de los faltantes tras uno corto.*', 1, '[["fs",1]]', NULL, 4, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:abilities:006', 'inhumano', 'abilities', 'Bonificadores por Zona', 'Passive/Free', '', 'Daño', 'La zona que transmutas determina qué estadísticas mejoran:', 'La zona que transmutas determina qué estadísticas mejoran:

**Brazos**: Bonificador: +FUE (según animal) · Efecto: Daño cuerpo a cuerpo, ataques de agarre
**Piernas**: Bonificador: +DES, movimiento extra · Efecto: Velocidad, escalada, nado o vuelo si aplica
**Piel**: Bonificador: +CON, PGT x2 · Efecto: Resistencia, puntos de golpe temporales duplicados
**Cabeza**: Bonificador: Sentidos mejorados · Efecto: Visión especial, respiración alternativa
**Cola/Apéndice**: Bonificador: Sigilo, equilibrio o acción adicional limitada · Efecto: Bonus contextual según especie', 1, NULL, NULL, 5, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:abilities:007', 'inhumano', 'abilities', 'Transformación Parcial (Nivel 1)', 'Passive/Free', '', 'Utilidad', 'Solo puedes transmutar una zona a la vez.', 'Solo puedes transmutar **una zona a la vez**. Puedes añadir una segunda parte si ambas pertenecen **a la misma especie**. Solo tienes acceso al **Grupo 1∗* de transmutaciones parciales.', 1, NULL, NULL, 6, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:abilities:008', 'inhumano', 'abilities', 'Hibridación Menor (Nivel 3)', 'Passive/Free', '', 'Curación', 'Puedes combinar dos especies distintas en transmutaciones parciales simultáneas.', 'Puedes combinar **dos especies distintas** en transmutaciones parciales simultáneas. Accedes al **Grupo 2∗* de parciales. Además, mientras alguna parte esté transmutada en anfibio, puedes lanzar **Curar Heridas** (1d8 + modificador de Sabiduría).', 3, NULL, NULL, 7, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:abilities:009', 'inhumano', 'abilities', 'Forma Salvaje Completa Inicial (Nivel 5)', 'Action', '', 'Utilidad', 'Accedes al Grupo 3∗ de parciales.', 'Accedes al **Grupo 3∗* de parciales. Puedes adoptar la **forma completa** de animales del **Grupo 1∗* de transformaciones completas. Al transformarte completamente: tus estadísticas se sustituyen por las de la bestia, conservas INT/SAB/CAR, personalidad y competencias de habilidad.', 5, NULL, NULL, 8, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:abilities:010', 'inhumano', 'abilities', 'Transmutación Fluida (Nivel 7)', 'Bonus Action', '', 'Utilidad', 'Las transmutaciones parciales pueden realizarse como acción adicional.', 'Las transmutaciones parciales pueden realizarse como **acción adicional**. Al derrotar a un enemigo por tus propios medios, recuperas **1 uso de Forma Salvaje**. La curación de anfibio se duplica en forma completa (y puede potenciarse gastando usos de FS: +1d8 por uso). Accedes al **Grupo 2∗* de completas y al **Grupo 4∗* de parciales. Tus ataques en forma completa cuentan como mágicos.', 7, NULL, NULL, 9, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:abilities:011', 'inhumano', 'abilities', 'Dominio Corporal (Nivel 9)', 'Passive/Free', '', 'Daño', 'Puedes transmutar hasta tres zonas simultáneamente, pero obtienes solo la mitad de bonificadores de cada una.', 'Puedes transmutar hasta **tres zonas simultáneamente**, pero obtienes **solo la mitad de bonificadores** de cada una. Tienes ventaja en las TS contra ataques de animales. Accedes al **Grupo 3∗* de completas y al **Grupo 5∗* de parciales.', 9, NULL, NULL, 10, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:abilities:012', 'inhumano', 'abilities', 'Autoridad Primal (Nivel 11)', 'Passive/Free', '', 'Utilidad', 'Mientras estés completamente transformado, puedes usar Orden Imperial sobre cualquier bestia.', 'Mientras estés completamente transformado, puedes usar **Orden Imperial** sobre cualquier bestia. Eres inmune a ser encantado o asustado por elementales o criaturas feéricas. Inmune a veneno y enfermedad. Accedes al **Grupo 4∗* de completas y al **Grupo 6∗* de parciales.', 11, NULL, NULL, 11, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:abilities:013', 'inhumano', 'abilities', 'Movimiento Perfecto (Nivel 13)', 'Passive/Free', '', 'Utilidad', 'Una vez por combate, con forma completa activa o piernas transmutadas, puedes realizar cualquier acción de movimiento sin gastar acción ni acción…', 'Una vez por combate, con forma completa activa o piernas transmutadas, puedes realizar cualquier acción de movimiento **sin gastar acción ni acción adicional**. Accedes al **Grupo 5∗* de completas.', 13, '[["movimiento",1]]', NULL, 12, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:abilities:014', 'inhumano', 'abilities', 'Avatar de la Naturaleza (Nivel 15)', 'Passive/Free', '', 'Control', 'En forma completa, ganas una acción adicional y una acción extra.', 'En forma completa, ganas **una acción adicional y una acción extra**. Las plantas y animales que te ataquen deben superar una TS de Sabiduría (tu CD) o elegir otro objetivo. Accedes al **Grupo 6∗* de completas.', 15, NULL, NULL, 13, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:abilities:015', 'inhumano', 'abilities', 'Quimera Suprema (Nivel 17)', 'Passive/Free', '', 'Control', 'Puedes transmutar una parte adicional incluso en forma completa (ej: un oso con cabeza de león).', 'Puedes transmutar **una parte adicional incluso en forma completa** (ej: un oso con cabeza de león). Todos tus ataques contra criaturas **asustadas** son **críticos automáticos**.', 17, NULL, NULL, 14, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:abilities:016', 'inhumano', 'abilities', 'Metamorfosis Verdadera (Nivel 19)', 'Action', '1/descanso prolongado', 'Control', 'Puedes lanzar alterar el propio aspecto a voluntad.', 'Puedes lanzar **alterar el propio aspecto** a voluntad. Una vez por descanso prolongado, puedes forzar a una criatura a adoptar su **forma verdadera** (TS de Sabiduría contra tu CD; el objetivo puede o no saber que fuiste tú).', 19, '[["metamorfosis",1]]', NULL, 15, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:abilities:017', 'inhumano', 'abilities', 'Avatar Lunar (Nivel 20)', 'Passive/Free', '', 'Utilidad', 'Puedes gastar 2, 4, 6, 8, 10 o 12 usos de Forma Salvaje para aumentar en un 50% todas las estadísticas de una transformación completa.', 'Puedes gastar **2, 4, 6, 8, 10 o 12 usos** de Forma Salvaje para aumentar en un **50% todas las estadísticas** de una transformación completa. El coste varía según el grupo de la criatura. Emanas un **aura de protección contra el miedo** de 20 pies (activa incluso inconsciente).', 20, NULL, NULL, 16, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:abilities:018', 'inhumano', 'abilities', 'Mejora de Puntuación de Característica', 'Passive/Free', '', 'Información', 'Niveles 4, 8, 12, 16 y 19.', 'Niveles 4, 8, 12, 16 y 19.', 1, NULL, NULL, 17, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:abilities:019', 'inhumano', 'abilities', 'Zancada Forestal (Nivel 6)', 'Passive/Free', '', 'Utilidad', 'El terreno difícil no mágico no requiere movimiento adicional.', 'El terreno difícil no mágico no requiere movimiento adicional. Pasas por plantas no mágicas sin daño. Ventaja en TS contra plantas mágicas que impidan el movimiento.', 6, NULL, NULL, 18, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:abilities:020', 'inhumano', 'abilities', 'Instintos Primitivos (Nivel 10)', 'Action', '1/descanso prolongado', 'Control', 'Como acción, rugues.', 'Como acción, rugues. Criaturas enemigas en 35 pies: TS de Constitución (CD por nivel de druida). Fallo: quedan asustadas; si ya estaban asustadas, quedan aterrorizadas: pierden concentración, no pueden moverse ni actuar durante 1d4 turnos. Una vez por descanso prolongado.', 10, '[["instintos",1]]', NULL, 19, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:abilities:021', 'inhumano', 'abilities', 'Sentidos Salvajes (Nivel 15)', 'Passive/Free', '', 'Utilidad', 'Detectas olfativamente cuándo un enemigo está por debajo del 20% de sus PG máximos.', 'Detectas olfativamente cuándo un enemigo está por debajo del 20% de sus PG máximos. Tienes ventaja en tiradas de ataque contra objetivos por debajo del 10%.', 15, NULL, NULL, 20, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:abilities:022', 'inhumano', 'abilities', 'Potencial Inhumano Máximo (Nivel 20)', 'Passive/Free', '20 usos de Forma Salvaje', 'Utilidad', 'Accedes a los Animales Ancestrales.', 'Accedes a los **Animales Ancestrales**. Solo se puede hacer la transformación completa. Cada uno requiere **20 usos de Forma Salvaje** y dura máximo **5 minutos en combate**.', 20, '[["fs",20]]', NULL, 21, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:abilities:023', 'inhumano', 'abilities', 'Resumen de Animales Disponibles', 'Passive/Free', '', 'Información', 'Las tablas completas con estadísticas detalladas están en el archivo Lista_de_animales_v2.xlsx.', 'Las tablas completas con estadísticas detalladas están en el archivo **Lista_de_animales_v2.xlsx**. A continuación se muestra el resumen de qué animales están disponibles en cada grupo y nivel.', 1, NULL, NULL, 22, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:abilities:024', 'inhumano', 'abilities', 'Transmutaciones Parciales', 'Passive/Free', '', 'Información', 'Cada grupo desbloquea nuevas opciones para transmutar partes del cuerpo.', '*Cada grupo desbloquea nuevas opciones para transmutar partes del cuerpo. Los bonificadores exactos de FUE/DES/CON, CA+, PG temporales y ataques están en el xlsx.*

**1∗*: Nivel: Nivel 1 · Animales disponibles: Lobo, Pantera, Oso negro, Cuervo, Serpiente venenosa gigante · Rol principal: Daño, movilidad, veneno, reconocimiento aéreo
**2∗*: Nivel: Nivel 3 · Animales disponibles: León, Oso pardo, Águila gigante, Lobo Terrible, Pulpo gigante · Rol principal: Daño pesado, vuelo, control acuático
**3∗*: Nivel: Nivel 5 · Animales disponibles: Alosaurio, Tigre dientes de sable, Serpiente constrictora gig., Rinoceronte, Orca · Rol principal: Apresa, carga, golpe masivo, acuático
**4∗*: Nivel: Nivel 7 · Animales disponibles: Ankilosaurio, Mamut, Triceratops, Elemental de tierra, Tiburón gigante · Rol principal: Defensa extrema, control de zona, daño colosal
**5∗*: Nivel: Nivel 9 · Animales disponibles: Cocodrilo gigante, Elefante, Elemental de agua, Elemental de fuego, Elemental de aire · Rol principal: Elementales completos, control total
**6∗*: Nivel: Nivel 11 · Animales disponibles: Tiranosaurio, Ballena jorobada, Dragón (base), Gorila gigante, Calamar colosal · Rol principal: Poder máximo parcial, multiataques', 1, NULL, NULL, 23, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:abilities:025', 'inhumano', 'abilities', 'Transformaciones Completas', 'Passive/Free', '', 'Información', 'El coste en usos de Forma Salvaje se indica por grupo.', '*El coste en usos de Forma Salvaje se indica por grupo. Consulta el xlsx para estadísticas completas.*

**1∗*: Nivel: Nivel 5 · Coste FS: 1 uso · Animales disponibles: Lobo, Pantera, Oso negro, Cocodrilo, Águila gigante · Rol: Formas básicas versátiles
**2∗*: Nivel: Nivel 7 · Coste FS: 2 usos · Animales disponibles: León, Oso pardo, Tiburón cazador, Alosaurio, Oso polar · Rol: Daño y movilidad mejorados
**3∗*: Nivel: Nivel 9 · Coste FS: 3 usos · Animales disponibles: Tigre dientes de sable, Serpiente constrictora gig., Ankilosaurio, Orca, Ballena asesina · Rol: Apresa y defensa
**4∗*: Nivel: Nivel 11 · Coste FS: 4 usos · Animales disponibles: Elefante, Triceratops, Elemental de tierra, Elemental de fuego, Cocodrilo gigante · Rol: Ataques elementales, asedio
**5∗*: Nivel: Nivel 13 · Coste FS: 6 usos · Animales disponibles: Elemental de agua, Elemental de aire, Mamut, Tiburón gigante, Coc. gigante (crít.) · Rol: Elementales completos
**6∗*: Nivel: Nivel 15 · Coste FS: 8 usos · Animales disponibles: Tiranosaurio, Dragón (base), Calamar colosal, Leviatán, Gorila colosal · Rol: Poder absoluto, multiataques
**Ancestral**: Nivel: Nivel 20 · Coste FS: 20 usos · Animales disponibles: Flerken, Abilisk, Outrider Alpha · Rol: 5 min máx. Requiere Potencial Inhumano Máximo

**Nota sobre Animales Ancestrales: **Flerken, Abilisk y Outrider Alpha. Solo disponibles a nivel 20, cuestan 20 usos y duran 5 minutos en combate. Ver xlsx para estadísticas completas.', 1, NULL, NULL, 24, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:001', 'inhumano', 'animals', 'pie', 'Passive/Free', '', 'Glosario · Velocidad', 'Movimiento base en pies', 'Movimiento base en pies', 1, NULL, NULL, 0, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:002', 'inhumano', 'animals', 'trepar', 'Passive/Free', '', 'Glosario · Velocidad', 'Velocidad de escalada', 'Velocidad de escalada', 1, NULL, NULL, 1, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:003', 'inhumano', 'animals', 'nadar', 'Passive/Free', '', 'Glosario · Velocidad', 'Velocidad de nado', 'Velocidad de nado', 1, NULL, NULL, 2, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:004', 'inhumano', 'animals', 'vuelo', 'Passive/Free', '', 'Glosario · Velocidad', 'Velocidad de vuelo', 'Velocidad de vuelo', 1, NULL, NULL, 3, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:005', 'inhumano', 'animals', 'cavar', 'Passive/Free', '', 'Glosario · Velocidad', 'Velocidad de excavación', 'Velocidad de excavación', 1, NULL, NULL, 4, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:006', 'inhumano', 'animals', 'VC', 'Passive/Free', '', 'Glosario · Visión', 'Visión en la oscuridad (pies)', 'Visión en la oscuridad (pies)', 1, NULL, NULL, 5, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:007', 'inhumano', 'animals', 'VS', 'Passive/Free', '', 'Glosario · Visión', 'Vista de sentidos', 'Vista de sentidos', 1, NULL, NULL, 6, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:008', 'inhumano', 'animals', 'SN', 'Passive/Free', '', 'Glosario · Visión', 'Sentido del movimiento (pies)', 'Sentido del movimiento (pies)', 1, NULL, NULL, 7, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:009', 'inhumano', 'animals', 'SC', 'Passive/Free', '', 'Glosario · Visión', 'Sentido sísmico', 'Sentido sísmico', 1, NULL, NULL, 8, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:010', 'inhumano', 'animals', 'A/W', 'Passive/Free', '', 'Glosario · Respiración', 'Aire y agua', 'Aire y agua', 1, NULL, NULL, 9, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:011', 'inhumano', 'animals', 'Indef.', 'Passive/Free', '', 'Glosario · Respiración', 'Indefinidamente bajo el agua', 'Indefinidamente bajo el agua', 1, NULL, NULL, 10, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:012', 'inhumano', 'animals', 'X min', 'Passive/Free', '', 'Glosario · Respiración', 'Puede aguantar X minutos bajo el agua', 'Puede aguantar X minutos bajo el agua', 1, NULL, NULL, 11, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:013', 'inhumano', 'animals', 'M', 'Passive/Free', '', 'Glosario · Ataques', 'Cuerpo a cuerpo', 'Cuerpo a cuerpo', 1, NULL, NULL, 12, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:014', 'inhumano', 'animals', 'R', 'Passive/Free', '', 'Glosario · Ataques', 'A distancia', 'A distancia', 1, NULL, NULL, 13, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:015', 'inhumano', 'animals', '+XH', 'Passive/Free', '', 'Glosario · Ataques', 'Bonificador a impactar', 'Bonificador a impactar', 1, NULL, NULL, 14, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:016', 'inhumano', 'animals', 'P', 'Passive/Free', '', 'Glosario · Ataques', 'Perforante', 'Perforante', 1, NULL, NULL, 15, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:017', 'inhumano', 'animals', 'C', 'Passive/Free', '', 'Glosario · Ataques', 'Cortante', 'Cortante', 1, NULL, NULL, 16, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:018', 'inhumano', 'animals', 'B', 'Passive/Free', '', 'Glosario · Ataques', 'Contundente', 'Contundente', 1, NULL, NULL, 17, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:019', 'inhumano', 'animals', 'F', 'Passive/Free', '', 'Glosario · Ataques', 'Fuego', 'Fuego', 1, NULL, NULL, 18, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:020', 'inhumano', 'animals', 'L', 'Passive/Free', '', 'Glosario · Ataques', 'Rayo', 'Rayo', 1, NULL, NULL, 19, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:021', 'inhumano', 'animals', 'PS', 'Passive/Free', '', 'Glosario · Ataques', 'Veneno', 'Veneno', 1, NULL, NULL, 20, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:022', 'inhumano', 'animals', '[Agarra]', 'Passive/Free', '', 'Glosario · Ataques', 'El ataque agarra al objetivo', 'El ataque agarra al objetivo', 1, NULL, NULL, 21, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:023', 'inhumano', 'animals', '[Apresa]', 'Passive/Free', '', 'Glosario · Ataques', 'El ataque apresa al objetivo', 'El ataque apresa al objetivo', 1, NULL, NULL, 22, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:024', 'inhumano', 'animals', 'CD X FUE', 'Passive/Free', '', 'Glosario · Ataques', 'TS de Fuerza dificultad X', 'TS de Fuerza dificultad X', 1, NULL, NULL, 23, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:025', 'inhumano', 'animals', 'CR', 'Passive/Free', '', 'Glosario · General', 'Challenge Rating (Nivel de desafío)', 'Challenge Rating (Nivel de desafío)', 1, NULL, NULL, 24, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:026', 'inhumano', 'animals', 'CA', 'Passive/Free', '', 'Glosario · General', 'Clase de Armadura', 'Clase de Armadura', 1, NULL, NULL, 25, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:027', 'inhumano', 'animals', 'PG', 'Passive/Free', '', 'Glosario · General', 'Puntos de Golpe', 'Puntos de Golpe', 1, NULL, NULL, 26, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:028', 'inhumano', 'animals', 'PGT', 'Passive/Free', '', 'Glosario · General', 'Puntos de Golpe Temporales', 'Puntos de Golpe Temporales', 1, NULL, NULL, 27, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:029', 'inhumano', 'animals', 'HD', 'Passive/Free', '', 'Glosario · General', 'Dados de Golpe', 'Dados de Golpe', 1, NULL, NULL, 28, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:030', 'inhumano', 'animals', 'FS', 'Passive/Free', '', 'Glosario · General', 'Usos de Forma Salvaje', 'Usos de Forma Salvaje', 1, NULL, NULL, 29, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:031', 'inhumano', 'animals', 'TS', 'Passive/Free', '', 'Glosario · General', 'Tirada de Salvación', 'Tirada de Salvación', 1, NULL, NULL, 30, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:032', 'inhumano', 'animals', 'FUE/DES/CON', 'Passive/Free', '', 'Glosario · General', 'Fuerza / Destreza / Constitución', 'Fuerza / Destreza / Constitución', 1, NULL, NULL, 31, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:033', 'inhumano', 'animals', 'Δ', 'Passive/Free', '', 'Glosario · General', 'Bonificador añadido a la estadística del personaje', 'Bonificador añadido a la estadística del personaje', 1, NULL, NULL, 32, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:034', 'inhumano', 'animals', 'Lobo', 'Passive/Free', '1 uso(s) de Forma Salvaje', 'Parcial · Grupo 1 — Nivel 1', 'ΔFUE +1 · ΔDES +2 · ΔCON +1 · CA+ 6 · PG Temp. 11 (2d8+2)', '**ΔFUE**: +1
**ΔDES**: +2
**ΔCON**: +1
**CA+**: 6
**PG Temp.**: 11 (2d8+2)
**Ataque principal**: Mordisco +4, 2d4+2 P [CD 11 FUE o tumbado]
**Habilidad especial**: Tácticas de manada

*Animales pequeños y medianos. Primera transmutación disponible.*', 1, '[["fs",1]]', NULL, 33, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:035', 'inhumano', 'animals', 'Pantera', 'Passive/Free', '1 uso(s) de Forma Salvaje', 'Parcial · Grupo 1 — Nivel 1', 'ΔFUE +2 · ΔDES +2 · CA+ 6 · PG Temp. 13 (3d8) · Velocidad extra +15 pie trepar', '**ΔFUE**: +2
**ΔDES**: +2
**CA+**: 6
**PG Temp.**: 13 (3d8)
**Velocidad extra**: +15 pie trepar
**Ataque principal**: Mordisco +4, 1d6+2 P / Garras +4, 1d4+2 C
**Habilidad especial**: Acecho +6

*Animales pequeños y medianos. Primera transmutación disponible.*', 1, '[["fs",1]]', NULL, 34, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:036', 'inhumano', 'animals', 'Oso negro', 'Passive/Free', '1 uso(s) de Forma Salvaje', 'Parcial · Grupo 1 — Nivel 1', 'ΔFUE +2 · ΔCON +2 · CA+ 5 · PG Temp. 19 (3d8+6) · Velocidad extra +10 pie trepar', '**ΔFUE**: +2
**ΔCON**: +2
**CA+**: 5
**PG Temp.**: 19 (3d8+6)
**Velocidad extra**: +10 pie trepar
**Ataque principal**: Mordisco +3, 1d6+2 P / Garras +3, 2d4+2 C
**Habilidad especial**: Ataque múltiple

*Animales pequeños y medianos. Primera transmutación disponible.*', 1, '[["fs",1]]', NULL, 35, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:037', 'inhumano', 'animals', 'Cuervo', 'Passive/Free', '1 uso(s) de Forma Salvaje', 'Parcial · Grupo 1 — Nivel 1', 'ΔDES +2 · CA+ 6 · PG Temp. 1 (1d4) · Velocidad extra +50 pie vuelo', '**ΔDES**: +2
**CA+**: 6
**PG Temp.**: 1 (1d4)
**Velocidad extra**: +50 pie vuelo
**Ataque principal**: Picotazo +4, 1 P
**Habilidad especial**: Mímica

*Animales pequeños y medianos. Primera transmutación disponible.*', 1, '[["fs",1]]', NULL, 36, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:038', 'inhumano', 'animals', 'Serpiente venenosa gig.', 'Passive/Free', '1 uso(s) de Forma Salvaje', 'Parcial · Grupo 1 — Nivel 1', 'ΔDES +4 · ΔCON +1 · CA+ 7 · PG Temp. 11 (2d8+2) · Velocidad extra +10 pie nadar', '**ΔDES**: +4
**ΔCON**: +1
**CA+**: 7
**PG Temp.**: 11 (2d8+2)
**Velocidad extra**: +10 pie nadar
**Visión**: 10 SN
**Ataque principal**: Mordisco +6, 10R, 1d4+4 P [CD 11 CON o 3d6 veneno]
**Habilidad especial**: Sigilo +1

*Animales pequeños y medianos. Primera transmutación disponible.*', 1, '[["fs",1]]', NULL, 37, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:039', 'inhumano', 'animals', 'León', 'Passive/Free', '1 uso(s) de Forma Salvaje', 'Parcial · Grupo 2 — Nivel 3', 'ΔFUE +3 · ΔDES +2 · ΔCON +1 · CA+ 6 · PG Temp. 26 (4d10+4)', '**ΔFUE**: +3
**ΔDES**: +2
**ΔCON**: +1
**CA+**: 6
**PG Temp.**: 26 (4d10+4)
**Ataque principal**: Mordisco +5, 1d8+3 P / Garras +5, 1d6+3 C
**Habilidad especial**: Pounce CD 13, Salto largo 25 pie

*Animales medianos y grandes. Disponibles desde Hibridación Menor.*', 3, '[["fs",1]]', NULL, 38, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:040', 'inhumano', 'animals', 'Oso pardo', 'Passive/Free', '1 uso(s) de Forma Salvaje', 'Parcial · Grupo 2 — Nivel 3', 'ΔFUE +4 · ΔCON +3 · CA+ 5 · PG Temp. 34 (4d10+12) · Velocidad extra +10 pie trepar', '**ΔFUE**: +4
**ΔCON**: +3
**CA+**: 5
**PG Temp.**: 34 (4d10+12)
**Velocidad extra**: +10 pie trepar
**Ataque principal**: Mordisco +5, 1d8+4 P / Garras +5, 2d6+4 C
**Habilidad especial**: Ataque múltiple

*Animales medianos y grandes. Disponibles desde Hibridación Menor.*', 3, '[["fs",1]]', NULL, 39, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:041', 'inhumano', 'animals', 'Águila gigante', 'Passive/Free', '1 uso(s) de Forma Salvaje', 'Parcial · Grupo 2 — Nivel 3', 'ΔFUE +3 · ΔDES +3 · ΔCON +1 · CA+ 6 · PG Temp. 26 (4d10+4) · Velocidad extra +80 pie vuelo', '**ΔFUE**: +3
**ΔDES**: +3
**ΔCON**: +1
**CA+**: 6
**PG Temp.**: 26 (4d10+4)
**Velocidad extra**: +80 pie vuelo
**Ataque principal**: Picotazo +5, 1d6+3 P / Garras +5, 2d6+2 C
**Habilidad especial**: Ataque múltiple

*Animales medianos y grandes. Disponibles desde Hibridación Menor.*', 3, '[["fs",1]]', NULL, 40, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:042', 'inhumano', 'animals', 'Lobo Terrible', 'Passive/Free', '1 uso(s) de Forma Salvaje', 'Parcial · Grupo 2 — Nivel 3', 'ΔFUE +3 · ΔDES +2 · ΔCON +2 · CA+ 7 · PG Temp. 37 (5d10+10)', '**ΔFUE**: +3
**ΔDES**: +2
**ΔCON**: +2
**CA+**: 7
**PG Temp.**: 37 (5d10+10)
**Ataque principal**: Mordisco +5, 2d6+3 P [CD 13 FUE o tumbado]
**Habilidad especial**: Acecho +4

*Animales medianos y grandes. Disponibles desde Hibridación Menor.*', 3, '[["fs",1]]', NULL, 41, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:043', 'inhumano', 'animals', 'Pulpo gigante', 'Passive/Free', '1 uso(s) de Forma Salvaje', 'Parcial · Grupo 2 — Nivel 3', 'ΔFUE +3 · ΔDES +1 · ΔCON +1 · CA+ 5 · PG Temp. 52 (8d10+8) · Velocidad extra +30 pie nadar', '**ΔFUE**: +3
**ΔDES**: +1
**ΔCON**: +1
**CA+**: 5
**PG Temp.**: 52 (8d10+8)
**Velocidad extra**: +30 pie nadar
**Visión**: 60 VC
**Respiración**: A/60 min
**Ataque principal**: Tentáculos +5, 15R, 2d6+3 B [Agarra, CD 16]
**Habilidad especial**: Nube de tinta (desc. corto)

*Animales medianos y grandes. Disponibles desde Hibridación Menor.*', 3, '[["fs",1]]', NULL, 42, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:044', 'inhumano', 'animals', 'Alosaurio', 'Passive/Free', '1 uso(s) de Forma Salvaje', 'Parcial · Grupo 3 — Nivel 5', 'ΔFUE +5 · ΔDES +1 · ΔCON +3 · CA+ 7 · PG Temp. 51 (6d10+18)', '**ΔFUE**: +5
**ΔDES**: +1
**ΔCON**: +3
**CA+**: 7
**PG Temp.**: 51 (6d10+18)
**Ataque principal**: Mordisco +6, 2d10+4 P / Garra +6, 1d8+4 C
**Habilidad especial**: Pounce CD 13

*Bestias poderosas. Disponibles desde Forma Salvaje Completa Inicial.*', 5, '[["fs",1]]', NULL, 43, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:045', 'inhumano', 'animals', 'Tigre dientes sable', 'Passive/Free', '1 uso(s) de Forma Salvaje', 'Parcial · Grupo 3 — Nivel 5', 'ΔFUE +5 · ΔCON +2 · CA+ 12 · PG Temp. 52 (7d10+14)', '**ΔFUE**: +5
**ΔCON**: +2
**CA+**: 12
**PG Temp.**: 52 (7d10+14)
**Ataque principal**: Mordisco +6, 1d10+4 P / Garras +6, 2d6+4 C
**Habilidad especial**: Pounce CD 14

*Bestias poderosas. Disponibles desde Forma Salvaje Completa Inicial.*', 5, '[["fs",1]]', NULL, 44, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:046', 'inhumano', 'animals', 'Serpiente constrictora gig.', 'Passive/Free', '1 uso(s) de Forma Salvaje', 'Parcial · Grupo 3 — Nivel 5', 'ΔFUE +5 · ΔCON +3 · CA+ 12 · PG Temp. 60 (8d10+16) · Velocidad extra +20 pie nadar', '**ΔFUE**: +5
**ΔCON**: +3
**CA+**: 12
**PG Temp.**: 60 (8d10+16)
**Velocidad extra**: +20 pie nadar
**Ataque principal**: Mordisco +8, 1d8+5 P / Constricción +8, 2d6+5 B [Apresa CD 16]
**Habilidad especial**: Apresa

*Bestias poderosas. Disponibles desde Forma Salvaje Completa Inicial.*', 5, '[["fs",1]]', NULL, 45, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:047', 'inhumano', 'animals', 'Rinoceronte', 'Passive/Free', '1 uso(s) de Forma Salvaje', 'Parcial · Grupo 3 — Nivel 5', 'ΔFUE +5 · ΔCON +3 · CA+ 11 · PG Temp. 45 (6d10+12)', '**ΔFUE**: +5
**ΔCON**: +3
**CA+**: 11
**PG Temp.**: 45 (6d10+12)
**Ataque principal**: Cornada +8, 2d8+5 P [Carga: +2d8, CD 15 FUE o tumbado]
**Habilidad especial**: Carga

*Bestias poderosas. Disponibles desde Forma Salvaje Completa Inicial.*', 5, '[["fs",1]]', NULL, 46, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:048', 'inhumano', 'animals', 'Orca (ballena piloto)', 'Passive/Free', '1 uso(s) de Forma Salvaje', 'Parcial · Grupo 3 — Nivel 5', 'ΔFUE +4 · ΔCON +4 · CA+ 12 · PG Temp. 90 (12d10+24) · Velocidad extra +60 pie nadar', '**ΔFUE**: +4
**ΔCON**: +4
**CA+**: 12
**PG Temp.**: 90 (12d10+24)
**Velocidad extra**: +60 pie nadar
**Respiración**: 30 min
**Ataque principal**: Mordisco +6, 5d6+4 P
**Habilidad especial**: Ecolocalización

*Bestias poderosas. Disponibles desde Forma Salvaje Completa Inicial.*', 5, '[["fs",1]]', NULL, 47, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:049', 'inhumano', 'animals', 'Ankilosaurio', 'Passive/Free', '1 uso(s) de Forma Salvaje', 'Parcial · Grupo 4 — Nivel 7', 'ΔFUE +7 · ΔCON +5 · CA+ 15 · PG Temp. 68 (8d12+24)', '**ΔFUE**: +7
**ΔCON**: +5
**CA+**: 15
**PG Temp.**: 68 (8d12+24)
**Ataque principal**: Cola +7, 4d6+5 B [CD 14 FUE o aturdido 1 turno]
**Habilidad especial**: Golpe de cola

*Criaturas de gran tamaño. Disponibles desde Transmutación Fluida.*', 7, '[["fs",1]]', NULL, 48, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:050', 'inhumano', 'animals', 'Mamut', 'Passive/Free', '1 uso(s) de Forma Salvaje', 'Parcial · Grupo 4 — Nivel 7', 'ΔFUE +8 · ΔCON +5 · CA+ 13 · PG Temp. 126(11d12+55)', '**ΔFUE**: +8
**ΔCON**: +5
**CA+**: 13
**PG Temp.**: 126(11d12+55)
**Ataque principal**: Colmillo +10, 4d8+7 P / Pisotón +10, 4d10+7 B [Carga trampling CD 18]
**Habilidad especial**: Carga trampling

*Criaturas de gran tamaño. Disponibles desde Transmutación Fluida.*', 7, '[["fs",1]]', NULL, 49, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:051', 'inhumano', 'animals', 'Triceratops', 'Passive/Free', '1 uso(s) de Forma Salvaje', 'Parcial · Grupo 4 — Nivel 7', 'ΔFUE +7 · ΔCON +4 · CA+ 13 · PG Temp. 114(12d12+36)', '**ΔFUE**: +7
**ΔCON**: +4
**CA+**: 13
**PG Temp.**: 114(12d12+36)
**Ataque principal**: Gore +9, 4d8+5 P [Carga: +4d8, CD 13 FUE o tumbado]
**Habilidad especial**: Carga

*Criaturas de gran tamaño. Disponibles desde Transmutación Fluida.*', 7, '[["fs",1]]', NULL, 50, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:052', 'inhumano', 'animals', 'Elemental de tierra', 'Passive/Free', '1 uso(s) de Forma Salvaje', 'Parcial · Grupo 4 — Nivel 7', 'ΔFUE +5 · ΔCON +5 · CA+ 17 · PG Temp. 126(12d10+60) · Velocidad extra +30 pie cavar', '**ΔFUE**: +5
**ΔCON**: +5
**CA+**: 17
**PG Temp.**: 126(12d10+60)
**Velocidad extra**: +30 pie cavar
**Visión**: 60 TS
**Ataque principal**: Golpe +8, 2x, 2d8+5 B
**Habilidad especial**: Deslizarse por tierra, Monstruo de Asedio

*Criaturas de gran tamaño. Disponibles desde Transmutación Fluida.*', 7, '[["fs",1]]', NULL, 51, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:053', 'inhumano', 'animals', 'Tiburón gigante', 'Passive/Free', '1 uso(s) de Forma Salvaje', 'Parcial · Grupo 4 — Nivel 7', 'ΔFUE +7 · ΔDES +1 · ΔCON +4 · CA+ 13 · PG Temp. 126(11d10+66) · Velocidad extra +50 pie nadar', '**ΔFUE**: +7
**ΔDES**: +1
**ΔCON**: +4
**CA+**: 13
**PG Temp.**: 126(11d10+66)
**Velocidad extra**: +50 pie nadar
**Ataque principal**: Mordisco +9, 3d10+6 P
**Habilidad especial**: Frenesí sanguinario

*Criaturas de gran tamaño. Disponibles desde Transmutación Fluida.*', 7, '[["fs",1]]', NULL, 52, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:054', 'inhumano', 'animals', 'Cocodrilo gigante', 'Passive/Free', '1 uso(s) de Forma Salvaje', 'Parcial · Grupo 5 — Nivel 9', 'ΔFUE +7 · ΔCON +5 · CA+ 14 · PG Temp. 114(12d12+36) · Velocidad extra +30 pie nadar', '**ΔFUE**: +7
**ΔCON**: +5
**CA+**: 14
**PG Temp.**: 114(12d12+36)
**Velocidad extra**: +30 pie nadar
**Ataque principal**: Mordisco +10, 3d10+7 P [Agarra CD 16] / Cola +10, 2d8+7 B
**Habilidad especial**: Apresa

*Bestias colosales. Disponibles desde Dominio Corporal.*', 9, '[["fs",1]]', NULL, 53, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:055', 'inhumano', 'animals', 'Elefante', 'Passive/Free', '1 uso(s) de Forma Salvaje', 'Parcial · Grupo 5 — Nivel 9', 'ΔFUE +7 · ΔCON +4 · CA+ 12 · PG Temp. 76 (8d12+24)', '**ΔFUE**: +7
**ΔCON**: +4
**CA+**: 12
**PG Temp.**: 76 (8d12+24)
**Ataque principal**: Colmillo +8, 3d6+5 P / Pisotón +8, 4d8+5 B [Carga trampling CD 12]
**Habilidad especial**: Carga trampling

*Bestias colosales. Disponibles desde Dominio Corporal.*', 9, '[["fs",1]]', NULL, 54, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:056', 'inhumano', 'animals', 'Elemental de agua', 'Passive/Free', '1 uso(s) de Forma Salvaje', 'Parcial · Grupo 5 — Nivel 9', 'ΔFUE +5 · ΔDES +2 · ΔCON +5 · CA+ 14 · PG Temp. 114(12d10+60) · Velocidad extra +90 pie nadar', '**ΔFUE**: +5
**ΔDES**: +2
**ΔCON**: +5
**CA+**: 14
**PG Temp.**: 114(12d10+60)
**Velocidad extra**: +90 pie nadar
**Respiración**: Indefinida
**Ataque principal**: Slam +7, 2x, 2d8+4 B
**Habilidad especial**: Aplastar CD 15, Forma líquida

*Bestias colosales. Disponibles desde Dominio Corporal.*', 9, '[["fs",1]]', NULL, 55, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:057', 'inhumano', 'animals', 'Elemental de fuego', 'Passive/Free', '1 uso(s) de Forma Salvaje', 'Parcial · Grupo 5 — Nivel 9', 'ΔDES +4 · CA+ 13 · PG Temp. 102(12d10+36)', '**ΔDES**: +4
**CA+**: 13
**PG Temp.**: 102(12d10+36)
**Ataque principal**: Toque +6, 2x, 2d6+3 F
**Habilidad especial**: Forma de fuego, Iluminación

*Bestias colosales. Disponibles desde Dominio Corporal.*', 9, '[["fs",1]]', NULL, 56, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:058', 'inhumano', 'animals', 'Elemental de aire', 'Passive/Free', '1 uso(s) de Forma Salvaje', 'Parcial · Grupo 5 — Nivel 9', 'ΔDES +4 · CA+ 15 · PG Temp. 90 (12d10+24) · Velocidad extra +90 pie vuelo', '**ΔDES**: +4
**CA+**: 15
**PG Temp.**: 90 (12d10+24)
**Velocidad extra**: +90 pie vuelo
**Ataque principal**: Slam +8, 2x, 2d8+5 B
**Habilidad especial**: Forma de aire, Torbellino CD 13

*Bestias colosales. Disponibles desde Dominio Corporal.*', 9, '[["fs",1]]', NULL, 57, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:059', 'inhumano', 'animals', 'Tiranosauro', 'Passive/Free', '1 uso(s) de Forma Salvaje', 'Parcial · Grupo 6 — Nivel 11', 'ΔFUE +10 · ΔCON +6 · CA+ 13 · PG Temp. 136(13d12+52)', '**ΔFUE**: +10
**ΔCON**: +6
**CA+**: 13
**PG Temp.**: 136(13d12+52)
**Ataque principal**: Mordisco +10, 4d12+6 P / Pisotón +10, 3d8+6 B
**Habilidad especial**: Pounce CD 19

*Expresión máxima de la transmutación parcial. Disponibles desde Autoridad Primal.*', 11, '[["fs",1]]', NULL, 58, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:060', 'inhumano', 'animals', 'Ballena jorobada', 'Passive/Free', '1 uso(s) de Forma Salvaje', 'Parcial · Grupo 6 — Nivel 11', 'ΔFUE +8 · ΔCON +6 · CA+ 12 · PG Temp. 190(20d12+60) · Velocidad extra +40 pie nadar', '**ΔFUE**: +8
**ΔCON**: +6
**CA+**: 12
**PG Temp.**: 190(20d12+60)
**Velocidad extra**: +40 pie nadar
**Respiración**: 60 min
**Ataque principal**: Golpe de cola +8, 5d10+8 B [Empuja 10 pie]
**Habilidad especial**: Tamaño colosal

*Expresión máxima de la transmutación parcial. Disponibles desde Autoridad Primal.*', 11, '[["fs",1]]', NULL, 59, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:061', 'inhumano', 'animals', 'Dragón (joven, sin magia)', 'Passive/Free', '1 uso(s) de Forma Salvaje', 'Parcial · Grupo 6 — Nivel 11', 'ΔFUE +6 · ΔCON +5 · CA+ 18 · PG Temp. 178(17d10+85) · Velocidad extra +80 pie vuelo', '**ΔFUE**: +6
**ΔCON**: +5
**CA+**: 18
**PG Temp.**: 178(17d10+85)
**Velocidad extra**: +80 pie vuelo
**Visión**: 60 VC
**Ataque principal**: Mordisco +9, 2d10+5 P / Garra +9, 2x, 2d6+5 C
**Habilidad especial**: Ataque múltiple (3)

*Expresión máxima de la transmutación parcial. Disponibles desde Autoridad Primal.*', 11, '[["fs",1]]', NULL, 60, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:062', 'inhumano', 'animals', 'Gorila gigante', 'Passive/Free', '1 uso(s) de Forma Salvaje', 'Parcial · Grupo 6 — Nivel 11', 'ΔFUE +7 · ΔCON +5 · CA+ 12 · PG Temp. 114(12d10+48) · Velocidad extra +25 pie trepar', '**ΔFUE**: +7
**ΔCON**: +5
**CA+**: 12
**PG Temp.**: 114(12d10+48)
**Velocidad extra**: +25 pie trepar
**Ataque principal**: Puño +9, 3x, 3d6+6 B
**Habilidad especial**: Ataque múltiple (3), Intimidación

*Expresión máxima de la transmutación parcial. Disponibles desde Autoridad Primal.*', 11, '[["fs",1]]', NULL, 61, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:063', 'inhumano', 'animals', 'Calamar colosal', 'Passive/Free', '1 uso(s) de Forma Salvaje', 'Parcial · Grupo 6 — Nivel 11', 'ΔFUE +10 · ΔDES +2 · ΔCON +5 · CA+ 17 · PG Temp. 248(16d20+80) · Velocidad extra +60 pie nadar', '**ΔFUE**: +10
**ΔDES**: +2
**ΔCON**: +5
**CA+**: 17
**PG Temp.**: 248(16d20+80)
**Velocidad extra**: +60 pie nadar
**Visión**: 60 VC
**Ataque principal**: Tentáculo +13, 3d6+9 B [Agarra/Apresa] / Pico +5, 2d8+1 P
**Habilidad especial**: Apresa múltiple, Camuflaje

*Expresión máxima de la transmutación parcial. Disponibles desde Autoridad Primal.*', 11, '[["fs",1]]', NULL, 62, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:064', 'inhumano', 'animals', 'Lobo', 'Passive/Free', '1 uso(s) de Forma Salvaje', 'Completa · Grupo 1 — Nivel 5', 'CA 12 · PG (HD) 11 (2d8+2) · Velocidad 40 pie · FUE 12 (+1) · DES 15 (+2) · CON 12 (+1) · Ataques Mordisco +4, 2d4+2 P [CD 11 FUE o tumbado]', '**CA**: 12
**PG (HD)**: 11 (2d8+2)
**Velocidad**: 40 pie
**FUE**: 12 (+1)
**DES**: 15 (+2)
**CON**: 12 (+1)
**Ataques**: Mordisco +4, 2d4+2 P [CD 11 FUE o tumbado]
**Habilidades especiales**: Tácticas de manada, Acecho +4
**Costo FS**: 1 uso

*Coste: 1 uso — Primeras transformaciones completas. Estadísticas básicas de bestia.*', 5, '[["fs",1]]', NULL, 63, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:065', 'inhumano', 'animals', 'Pantera', 'Passive/Free', '1 uso(s) de Forma Salvaje', 'Completa · Grupo 1 — Nivel 5', 'CA 12 · PG (HD) 13 (3d8) · Velocidad 40 pie / 30 trepar · FUE 14 (+2) · DES 15 (+2) · CON 10 (+0) · Ataques Mordisco +4, 1d6+2 P / Garras +4, 1d4+2 C', '**CA**: 12
**PG (HD)**: 13 (3d8)
**Velocidad**: 40 pie / 30 trepar
**FUE**: 14 (+2)
**DES**: 15 (+2)
**CON**: 10 (+0)
**Ataques**: Mordisco +4, 1d6+2 P / Garras +4, 1d4+2 C
**Habilidades especiales**: Acecho +6, Pounce CD 12
**Costo FS**: 1 uso

*Coste: 1 uso — Primeras transformaciones completas. Estadísticas básicas de bestia.*', 5, '[["fs",1]]', NULL, 64, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:066', 'inhumano', 'animals', 'Oso negro', 'Passive/Free', '1 uso(s) de Forma Salvaje', 'Completa · Grupo 1 — Nivel 5', 'CA 11 · PG (HD) 19 (3d8+6) · Velocidad 40 pie / 30 trepar · FUE 15 (+2) · DES 10 (+0) · CON 14 (+2) · Ataques Mordisco +3, 1d6+2 P / Garras +3, 2d4+2 C', '**CA**: 11
**PG (HD)**: 19 (3d8+6)
**Velocidad**: 40 pie / 30 trepar
**FUE**: 15 (+2)
**DES**: 10 (+0)
**CON**: 14 (+2)
**Ataques**: Mordisco +3, 1d6+2 P / Garras +3, 2d4+2 C
**Habilidades especiales**: Ataque múltiple
**Costo FS**: 1 uso

*Coste: 1 uso — Primeras transformaciones completas. Estadísticas básicas de bestia.*', 5, '[["fs",1]]', NULL, 65, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:067', 'inhumano', 'animals', 'Cocodrilo', 'Passive/Free', '1 uso(s) de Forma Salvaje', 'Completa · Grupo 1 — Nivel 5', 'CA 12 · PG (HD) 19 (3d10+3) · Velocidad 20 pie / 30 nadar · FUE 15 (+2) · DES 10 (+0) · CON 13 (+1) · Ataques Mordisco +4, 1d10+2 P [Agarra CD 12]', '**CA**: 12
**PG (HD)**: 19 (3d10+3)
**Velocidad**: 20 pie / 30 nadar
**FUE**: 15 (+2)
**DES**: 10 (+0)
**CON**: 13 (+1)
**Ataques**: Mordisco +4, 1d10+2 P [Agarra CD 12]
**Habilidades especiales**: Apresa
**Costo FS**: 1 uso

*Coste: 1 uso — Primeras transformaciones completas. Estadísticas básicas de bestia.*', 5, '[["fs",1]]', NULL, 66, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:068', 'inhumano', 'animals', 'Águila gigante', 'Passive/Free', '1 uso(s) de Forma Salvaje', 'Completa · Grupo 1 — Nivel 5', 'CA 13 · PG (HD) 26 (4d10+4) · Velocidad 10 pie / 80 vuelo · FUE 16 (+3) · DES 17 (+3) · CON 13 (+1) · Ataques Picotazo +5, 1d6+3 P / Garras +5, 2d6+2 C', '**CA**: 13
**PG (HD)**: 26 (4d10+4)
**Velocidad**: 10 pie / 80 vuelo
**FUE**: 16 (+3)
**DES**: 17 (+3)
**CON**: 13 (+1)
**Ataques**: Picotazo +5, 1d6+3 P / Garras +5, 2d6+2 C
**Habilidades especiales**: Flyby, Ataque múltiple
**Costo FS**: 1 uso

*Coste: 1 uso — Primeras transformaciones completas. Estadísticas básicas de bestia.*', 5, '[["fs",1]]', NULL, 67, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:069', 'inhumano', 'animals', 'León', 'Passive/Free', '2 uso(s) de Forma Salvaje', 'Completa · Grupo 2 — Nivel 7', 'CA 12 · PG (HD) 26 (4d10+4) · Velocidad 50 pie · FUE 17 (+3) · DES 15 (+2) · CON 13 (+1) · Ataques Mordisco +5, 1d8+3 P / Garras +5, 1d6+3 C', '**CA**: 12
**PG (HD)**: 26 (4d10+4)
**Velocidad**: 50 pie
**FUE**: 17 (+3)
**DES**: 15 (+2)
**CON**: 13 (+1)
**Ataques**: Mordisco +5, 1d8+3 P / Garras +5, 1d6+3 C
**Habilidades especiales**: Pounce CD 13, Salto 25 pie, Ataque múltiple
**Costo FS**: 2 usos

*Coste: 2 usos — Bestias de CR 1-2. Mayor poder ofensivo y defensivo.*', 7, '[["fs",2]]', NULL, 68, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:070', 'inhumano', 'animals', 'Oso pardo', 'Passive/Free', '2 uso(s) de Forma Salvaje', 'Completa · Grupo 2 — Nivel 7', 'CA 11 · PG (HD) 34 (4d10+12) · Velocidad 40 pie / 30 trepar · FUE 19 (+4) · DES 10 (+0) · CON 16 (+3) · Ataques Mordisco +5, 1d8+4 P / Garras +5, 2d6+4 C', '**CA**: 11
**PG (HD)**: 34 (4d10+12)
**Velocidad**: 40 pie / 30 trepar
**FUE**: 19 (+4)
**DES**: 10 (+0)
**CON**: 16 (+3)
**Ataques**: Mordisco +5, 1d8+4 P / Garras +5, 2d6+4 C
**Habilidades especiales**: Ataque múltiple
**Costo FS**: 2 usos

*Coste: 2 usos — Bestias de CR 1-2. Mayor poder ofensivo y defensivo.*', 7, '[["fs",2]]', NULL, 69, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:071', 'inhumano', 'animals', 'Tiburón cazador', 'Passive/Free', '2 uso(s) de Forma Salvaje', 'Completa · Grupo 2 — Nivel 7', 'CA 12 · PG (HD) 45 (6d10+12) · Velocidad 40 nadar · FUE 18 (+4) · DES 13 (+1) · CON 15 (+2) · Ataques Mordisco +6, 2d8+4 P', '**CA**: 12
**PG (HD)**: 45 (6d10+12)
**Velocidad**: 40 nadar
**FUE**: 18 (+4)
**DES**: 13 (+1)
**CON**: 15 (+2)
**Ataques**: Mordisco +6, 2d8+4 P
**Habilidades especiales**: Frenesí sanguinario, Respiración acuática
**Costo FS**: 2 usos

*Coste: 2 usos — Bestias de CR 1-2. Mayor poder ofensivo y defensivo.*', 7, '[["fs",2]]', NULL, 70, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:072', 'inhumano', 'animals', 'Alosaurio', 'Passive/Free', '2 uso(s) de Forma Salvaje', 'Completa · Grupo 2 — Nivel 7', 'CA 13 · PG (HD) 51 (6d10+18) · Velocidad 60 pie · FUE 19 (+4) · DES 13 (+1) · CON 17 (+3) · Ataques Mordisco +6, 2d10+4 P / Garra +6, 1d8+4 C', '**CA**: 13
**PG (HD)**: 51 (6d10+18)
**Velocidad**: 60 pie
**FUE**: 19 (+4)
**DES**: 13 (+1)
**CON**: 17 (+3)
**Ataques**: Mordisco +6, 2d10+4 P / Garra +6, 1d8+4 C
**Habilidades especiales**: Pounce CD 13, Ataque múltiple
**Costo FS**: 2 usos

*Coste: 2 usos — Bestias de CR 1-2. Mayor poder ofensivo y defensivo.*', 7, '[["fs",2]]', NULL, 71, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:073', 'inhumano', 'animals', 'Oso polar', 'Passive/Free', '2 uso(s) de Forma Salvaje', 'Completa · Grupo 2 — Nivel 7', 'CA 12 · PG (HD) 42 (5d10+15) · Velocidad 40 pie / 30 nadar · FUE 20 (+5) · DES 10 (+0) · CON 16 (+3) · Ataques Mordisco +7, 1d8+5 P / Garras +7, 2d6+5 C', '**CA**: 12
**PG (HD)**: 42 (5d10+15)
**Velocidad**: 40 pie / 30 nadar
**FUE**: 20 (+5)
**DES**: 10 (+0)
**CON**: 16 (+3)
**Ataques**: Mordisco +7, 1d8+5 P / Garras +7, 2d6+5 C
**Habilidades especiales**: Ataque múltiple, Aguante
**Costo FS**: 2 usos

*Coste: 2 usos — Bestias de CR 1-2. Mayor poder ofensivo y defensivo.*', 7, '[["fs",2]]', NULL, 72, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:074', 'inhumano', 'animals', 'Tigre dientes de sable', 'Passive/Free', '3 uso(s) de Forma Salvaje', 'Completa · Grupo 3 — Nivel 9', 'CA 12 · PG (HD) 52(7d10+14) · Velocidad 40 pie · FUE 18 (+4) · DES 14 (+2) · CON 15 (+2) · Ataques Mordisco +6, 1d10+4 P / Garras +6, 2d6+4 C', '**CA**: 12
**PG (HD)**: 52(7d10+14)
**Velocidad**: 40 pie
**FUE**: 18 (+4)
**DES**: 14 (+2)
**CON**: 15 (+2)
**Ataques**: Mordisco +6, 1d10+4 P / Garras +6, 2d6+4 C
**Habilidades especiales**: Pounce CD 14, Ataque múltiple
**Costo FS**: 3 usos

*Coste: 3 usos — Criaturas de CR 2-3. Control y daño sostenido.*', 9, '[["fs",3]]', NULL, 73, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:075', 'inhumano', 'animals', 'Serpiente const. gigante', 'Passive/Free', '3 uso(s) de Forma Salvaje', 'Completa · Grupo 3 — Nivel 9', 'CA 12 · PG (HD) 60(8d10+16) · Velocidad 30 pie / 30 nadar · FUE 21 (+5) · DES 11 (+0) · CON 17 (+3) · Ataques Mordisco +8, 1d8+5 P / Constricción +8, 2d6+5 B [Apresa CD 1', '**CA**: 12
**PG (HD)**: 60(8d10+16)
**Velocidad**: 30 pie / 30 nadar
**FUE**: 21 (+5)
**DES**: 11 (+0)
**CON**: 17 (+3)
**Ataques**: Mordisco +8, 1d8+5 P / Constricción +8, 2d6+5 B [Apresa CD 16]
**Habilidades especiales**: Apresa
**Costo FS**: 3 usos

*Coste: 3 usos — Criaturas de CR 2-3. Control y daño sostenido.*', 9, '[["fs",3]]', NULL, 74, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:076', 'inhumano', 'animals', 'Ankilosaurio', 'Passive/Free', '3 uso(s) de Forma Salvaje', 'Completa · Grupo 3 — Nivel 9', 'CA 15 · PG (HD) 68 (8d12+24) · Velocidad 30 pie · FUE 19 (+4) · DES 11 (+0) · CON 15 (+2) · Ataques Cola +7, 4d6+4 B [CD 14 FUE o aturdido]', '**CA**: 15
**PG (HD)**: 68 (8d12+24)
**Velocidad**: 30 pie
**FUE**: 19 (+4)
**DES**: 11 (+0)
**CON**: 15 (+2)
**Ataques**: Cola +7, 4d6+4 B [CD 14 FUE o aturdido]
**Habilidades especiales**: Cola acorazada
**Costo FS**: 3 usos

*Coste: 3 usos — Criaturas de CR 2-3. Control y daño sostenido.*', 9, '[["fs",3]]', NULL, 75, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:077', 'inhumano', 'animals', 'Orca', 'Passive/Free', '3 uso(s) de Forma Salvaje', 'Completa · Grupo 3 — Nivel 9', 'CA 12 · PG (HD) 90(12d10+24) · Velocidad 60 nadar · FUE 19 (+4) · DES 10 (+0) · CON 18 (+4) · Ataques Mordisco +7, 5d6+4 P', '**CA**: 12
**PG (HD)**: 90(12d10+24)
**Velocidad**: 60 nadar
**FUE**: 19 (+4)
**DES**: 10 (+0)
**CON**: 18 (+4)
**Ataques**: Mordisco +7, 5d6+4 P
**Habilidades especiales**: Ecolocalización, Respiración acuática
**Costo FS**: 3 usos

*Coste: 3 usos — Criaturas de CR 2-3. Control y daño sostenido.*', 9, '[["fs",3]]', NULL, 76, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:078', 'inhumano', 'animals', 'Ballena asesina', 'Passive/Free', '3 uso(s) de Forma Salvaje', 'Completa · Grupo 3 — Nivel 9', 'CA 12 · PG (HD) 90(12d10+24) · Velocidad 60 nadar · FUE 19 (+4) · DES 10 (+0) · CON 18 (+4) · Ataques Mordisco +7, 5d6+4 P', '**CA**: 12
**PG (HD)**: 90(12d10+24)
**Velocidad**: 60 nadar
**FUE**: 19 (+4)
**DES**: 10 (+0)
**CON**: 18 (+4)
**Ataques**: Mordisco +7, 5d6+4 P
**Habilidades especiales**: Ecolocalización
**Costo FS**: 3 usos

*Coste: 3 usos — Criaturas de CR 2-3. Control y daño sostenido.*', 9, '[["fs",3]]', NULL, 77, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:079', 'inhumano', 'animals', 'Elefante', 'Passive/Free', '4 uso(s) de Forma Salvaje', 'Completa · Grupo 4 — Nivel 11', 'CA 12 · PG (HD) 76 (8d12+24) · Velocidad 40 pie · FUE 22 (+6) · DES 9  (–1) · CON 17 (+3) · Ataques Colmillo +8, 3d6+6 P / Pisotón +8, 4d8+6 B', '**CA**: 12
**PG (HD)**: 76 (8d12+24)
**Velocidad**: 40 pie
**FUE**: 22 (+6)
**DES**: 9  (–1)
**CON**: 17 (+3)
**Ataques**: Colmillo +8, 3d6+6 P / Pisotón +8, 4d8+6 B
**Habilidades especiales**: Carga trampling CD 12
**Costo FS**: 4 usos

*Coste: 4 usos — Criaturas de CR 3-5. Primer acceso a elementales completos.*', 11, '[["fs",4]]', NULL, 78, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:080', 'inhumano', 'animals', 'Triceratops', 'Passive/Free', '4 uso(s) de Forma Salvaje', 'Completa · Grupo 4 — Nivel 11', 'CA 13 · PG (HD) 114(12d12+36) · Velocidad 50 pie · FUE 22 (+6) · DES 9  (–1) · CON 17 (+3) · Ataques Gore +9, 4d8+6 P [Carga: +4d8 CD 13 FUE]', '**CA**: 13
**PG (HD)**: 114(12d12+36)
**Velocidad**: 50 pie
**FUE**: 22 (+6)
**DES**: 9  (–1)
**CON**: 17 (+3)
**Ataques**: Gore +9, 4d8+6 P [Carga: +4d8 CD 13 FUE]
**Habilidades especiales**: Carga
**Costo FS**: 4 usos

*Coste: 4 usos — Criaturas de CR 3-5. Primer acceso a elementales completos.*', 11, '[["fs",4]]', NULL, 79, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:081', 'inhumano', 'animals', 'Elemental de tierra', 'Passive/Free', '4 uso(s) de Forma Salvaje', 'Completa · Grupo 4 — Nivel 11', 'CA 17 · PG (HD) 126(12d10+60) · Velocidad 30 pie / 30 cavar · FUE 20 (+5) · DES 8  (–1) · CON 20 (+5) · Ataques Slam +8 x2, 2d8+5 B', '**CA**: 17
**PG (HD)**: 126(12d10+60)
**Velocidad**: 30 pie / 30 cavar
**FUE**: 20 (+5)
**DES**: 8  (–1)
**CON**: 20 (+5)
**Ataques**: Slam +8 x2, 2d8+5 B
**Habilidades especiales**: Deslizarse por tierra, Asedio
**Costo FS**: 4 usos

*Coste: 4 usos — Criaturas de CR 3-5. Primer acceso a elementales completos.*', 11, '[["fs",4]]', NULL, 80, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:082', 'inhumano', 'animals', 'Elemental de fuego', 'Passive/Free', '4 uso(s) de Forma Salvaje', 'Completa · Grupo 4 — Nivel 11', 'CA 13 · PG (HD) 102(12d10+36) · Velocidad 50 pie · FUE 10 (+0) · DES 17 (+3) · CON 16 (+3) · Ataques Toque +6 x2, 2d6+3 F', '**CA**: 13
**PG (HD)**: 102(12d10+36)
**Velocidad**: 50 pie
**FUE**: 10 (+0)
**DES**: 17 (+3)
**CON**: 16 (+3)
**Ataques**: Toque +6 x2, 2d6+3 F
**Habilidades especiales**: Forma de fuego, daño de contacto 1d10
**Costo FS**: 4 usos

*Coste: 4 usos — Criaturas de CR 3-5. Primer acceso a elementales completos.*', 11, '[["fs",4]]', NULL, 81, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:083', 'inhumano', 'animals', 'Cocodrilo gigante', 'Passive/Free', '4 uso(s) de Forma Salvaje', 'Completa · Grupo 4 — Nivel 11', 'CA 14 · PG (HD) 114(12d12+36) · Velocidad 30 pie / 50 nadar · FUE 21 (+5) · DES 9  (–1) · CON 17 (+3) · Ataques Mordisco +8, 3d10+5 P [Agarra] / Cola +8, 2d8+5 B', '**CA**: 14
**PG (HD)**: 114(12d12+36)
**Velocidad**: 30 pie / 50 nadar
**FUE**: 21 (+5)
**DES**: 9  (–1)
**CON**: 17 (+3)
**Ataques**: Mordisco +8, 3d10+5 P [Agarra] / Cola +8, 2d8+5 B
**Habilidades especiales**: Apresa
**Costo FS**: 4 usos

*Coste: 4 usos — Criaturas de CR 3-5. Primer acceso a elementales completos.*', 11, '[["fs",4]]', NULL, 82, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:084', 'inhumano', 'animals', 'Elemental de agua', 'Passive/Free', '6 uso(s) de Forma Salvaje', 'Completa · Grupo 5 — Nivel 13', 'CA 14 · PG (HD) 114(12d10+60) · Velocidad 30 pie / 90 nadar · FUE 18 (+4) · DES 14 (+2) · CON 18 (+4) · Ataques Slam +7 x2, 2d8+4 B', '**CA**: 14
**PG (HD)**: 114(12d10+60)
**Velocidad**: 30 pie / 90 nadar
**FUE**: 18 (+4)
**DES**: 14 (+2)
**CON**: 18 (+4)
**Ataques**: Slam +7 x2, 2d8+4 B
**Habilidades especiales**: Forma líquida, Aplastar CD 15
**Costo FS**: 6 usos

*Coste: 6 usos — Criaturas de CR 5-6. Poder excepcional.*', 13, '[["fs",6]]', NULL, 83, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:085', 'inhumano', 'animals', 'Elemental de aire', 'Passive/Free', '6 uso(s) de Forma Salvaje', 'Completa · Grupo 5 — Nivel 13', 'CA 15 · PG (HD) 90(12d10+24) · Velocidad 0 pie / 90 vuelo · FUE 14 (+2) · DES 20 (+5) · CON 14 (+2) · Ataques Slam +8 x2, 2d8+5 B', '**CA**: 15
**PG (HD)**: 90(12d10+24)
**Velocidad**: 0 pie / 90 vuelo
**FUE**: 14 (+2)
**DES**: 20 (+5)
**CON**: 14 (+2)
**Ataques**: Slam +8 x2, 2d8+5 B
**Habilidades especiales**: Forma de aire, Torbellino CD 13
**Costo FS**: 6 usos

*Coste: 6 usos — Criaturas de CR 5-6. Poder excepcional.*', 13, '[["fs",6]]', NULL, 84, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:086', 'inhumano', 'animals', 'Mamut', 'Passive/Free', '6 uso(s) de Forma Salvaje', 'Completa · Grupo 5 — Nivel 13', 'CA 13 · PG (HD) 126(11d12+55) · Velocidad 40 pie · FUE 24 (+7) · DES 9  (–1) · CON 21 (+5) · Ataques Colmillo +11, 4d8+7 P / Pisotón +11, 4d10+7 B', '**CA**: 13
**PG (HD)**: 126(11d12+55)
**Velocidad**: 40 pie
**FUE**: 24 (+7)
**DES**: 9  (–1)
**CON**: 21 (+5)
**Ataques**: Colmillo +11, 4d8+7 P / Pisotón +11, 4d10+7 B
**Habilidades especiales**: Carga trampling CD 18
**Costo FS**: 6 usos

*Coste: 6 usos — Criaturas de CR 5-6. Poder excepcional.*', 13, '[["fs",6]]', NULL, 85, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:087', 'inhumano', 'animals', 'Tiburón gigante', 'Passive/Free', '6 uso(s) de Forma Salvaje', 'Completa · Grupo 5 — Nivel 13', 'CA 13 · PG (HD) 126(11d10+66) · Velocidad 50 nadar · FUE 23 (+6) · DES 11 (+0) · CON 21 (+5) · Ataques Mordisco +9, 3d10+6 P', '**CA**: 13
**PG (HD)**: 126(11d10+66)
**Velocidad**: 50 nadar
**FUE**: 23 (+6)
**DES**: 11 (+0)
**CON**: 21 (+5)
**Ataques**: Mordisco +9, 3d10+6 P
**Habilidades especiales**: Frenesí sanguinario, Respiración acuática
**Costo FS**: 6 usos

*Coste: 6 usos — Criaturas de CR 5-6. Poder excepcional.*', 13, '[["fs",6]]', NULL, 86, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:088', 'inhumano', 'animals', 'Cocodrilo gigante (crít.)', 'Passive/Free', '6 uso(s) de Forma Salvaje', 'Completa · Grupo 5 — Nivel 13', 'CA 14 · PG (HD) 114(12d12+36) · Velocidad 30/50 nadar · FUE 21 (+5) · DES 9  (–1) · CON 17 (+3) · Ataques Mordisco +8, 3d10+5 [Apresa] / Cola +8, 2d8+5 B', '**CA**: 14
**PG (HD)**: 114(12d12+36)
**Velocidad**: 30/50 nadar
**FUE**: 21 (+5)
**DES**: 9  (–1)
**CON**: 17 (+3)
**Ataques**: Mordisco +8, 3d10+5 [Apresa] / Cola +8, 2d8+5 B
**Habilidades especiales**: Apresa reforzada
**Costo FS**: 6 usos

*Coste: 6 usos — Criaturas de CR 5-6. Poder excepcional.*', 13, '[["fs",6]]', NULL, 87, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:089', 'inhumano', 'animals', 'Tiranosauro', 'Passive/Free', '8 uso(s) de Forma Salvaje', 'Completa · Grupo 6 — Nivel 15', 'CA 13 · PG (HD) 136(13d12+52) · Velocidad 50 pie · FUE 25 (+7) · DES 10 (+0) · CON 19 (+4) · Ataques Mordisco +10, 4d12+7 P / Pisotón +10, 3d8+7 B', '**CA**: 13
**PG (HD)**: 136(13d12+52)
**Velocidad**: 50 pie
**FUE**: 25 (+7)
**DES**: 10 (+0)
**CON**: 19 (+4)
**Ataques**: Mordisco +10, 4d12+7 P / Pisotón +10, 3d8+7 B
**Habilidades especiales**: Pounce CD 19, Ataque múltiple
**Costo FS**: 8 usos

*Coste: 8 usos — Expresión máxima de la forma completa. Solo para Avatar de la Naturaleza.*', 15, '[["fs",8]]', NULL, 88, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:090', 'inhumano', 'animals', 'Dragón (base)', 'Passive/Free', '8 uso(s) de Forma Salvaje', 'Completa · Grupo 6 — Nivel 15', 'CA 18 · PG (HD) 178(17d10+85) · Velocidad 40 pie / 80 vuelo · FUE 21 (+5) · DES 10 (+0) · CON 21 (+5) · Ataques Mordisco +9, 2d10+5 P / Garra +9 x2, 2d6+5 C', '**CA**: 18
**PG (HD)**: 178(17d10+85)
**Velocidad**: 40 pie / 80 vuelo
**FUE**: 21 (+5)
**DES**: 10 (+0)
**CON**: 21 (+5)
**Ataques**: Mordisco +9, 2d10+5 P / Garra +9 x2, 2d6+5 C
**Habilidades especiales**: Ataque múltiple (3), Vuelo
**Costo FS**: 8 usos

*Coste: 8 usos — Expresión máxima de la forma completa. Solo para Avatar de la Naturaleza.*', 15, '[["fs",8]]', NULL, 89, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:091', 'inhumano', 'animals', 'Calamar colosal', 'Passive/Free', '8 uso(s) de Forma Salvaje', 'Completa · Grupo 6 — Nivel 15', 'CA 17 · PG (HD) 248(16d20+80) · Velocidad 10 pie / 60 nadar · FUE 26 (+8) · DES 15 (+2) · CON 20 (+5) · Ataques Tentáculo +13, 3d6+8 B [Apresa] / Pico +5, 2d8+1 P', '**CA**: 17
**PG (HD)**: 248(16d20+80)
**Velocidad**: 10 pie / 60 nadar
**FUE**: 26 (+8)
**DES**: 15 (+2)
**CON**: 20 (+5)
**Ataques**: Tentáculo +13, 3d6+8 B [Apresa] / Pico +5, 2d8+1 P
**Habilidades especiales**: Apresa múltiple, Camuflaje
**Costo FS**: 8 usos

*Coste: 8 usos — Expresión máxima de la forma completa. Solo para Avatar de la Naturaleza.*', 15, '[["fs",8]]', NULL, 90, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:092', 'inhumano', 'animals', 'Leviatán (serpiente marina)', 'Passive/Free', '8 uso(s) de Forma Salvaje', 'Completa · Grupo 6 — Nivel 15', 'CA 13 · PG (HD) 195(15d20+45) · Velocidad 30/60 nadar · FUE 25 (+7) · DES 10 (+0) · CON 17 (+3) · Ataques Mordisco +11, 4d10+7 P / Cola +11, 4d8+7 B', '**CA**: 13
**PG (HD)**: 195(15d20+45)
**Velocidad**: 30/60 nadar
**FUE**: 25 (+7)
**DES**: 10 (+0)
**CON**: 17 (+3)
**Ataques**: Mordisco +11, 4d10+7 P / Cola +11, 4d8+7 B
**Habilidades especiales**: Apresa, Respiración acuática
**Costo FS**: 8 usos

*Coste: 8 usos — Expresión máxima de la forma completa. Solo para Avatar de la Naturaleza.*', 15, '[["fs",8]]', NULL, 91, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:093', 'inhumano', 'animals', 'Gorila colosal', 'Passive/Free', '8 uso(s) de Forma Salvaje', 'Completa · Grupo 6 — Nivel 15', 'CA 12 · PG (HD) 114(12d10+48) · Velocidad 30 pie / 25 trepar · FUE 22 (+6) · DES 10 (+0) · CON 18 (+4) · Ataques Puño +9 x3, 3d6+6 B', '**CA**: 12
**PG (HD)**: 114(12d10+48)
**Velocidad**: 30 pie / 25 trepar
**FUE**: 22 (+6)
**DES**: 10 (+0)
**CON**: 18 (+4)
**Ataques**: Puño +9 x3, 3d6+6 B
**Habilidades especiales**: Ataque múltiple (3)
**Costo FS**: 8 usos

*Coste: 8 usos — Expresión máxima de la forma completa. Solo para Avatar de la Naturaleza.*', 15, '[["fs",8]]', NULL, 92, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:094', 'inhumano', 'animals', 'Flerken', 'Passive/Free', '20 uso(s) de Forma Salvaje', 'Ancestral', 'CR 21 · CA 20 · PG (HD) 110 (13d10+39) · Velocidad 40 pie / 40 trepar · FUE 22 (+6) · DES 24 (+7) · CON 20 (+5)', '**CR**: 21
**CA**: 20
**PG (HD)**: 110 (13d10+39)
**Velocidad**: 40 pie / 40 trepar
**FUE**: 22 (+6)
**DES**: 24 (+7)
**CON**: 20 (+5)
**Ataques**: Mordisco tentacular x2 +11, 2d12+9 B / Maw Dimensional (Recarga 6, tipo destierre-agarre)
**Habilidades especiales**: Estómago dimensional (traga hasta 2 criaturas), Multi-tentáculo (agarra hasta 3)
**Costo FS**: 20

*Solo disponibles desde nivel 20 (Potencial Inhumano Máximo). Cada transformación cuesta 20 usos de Forma Salvaje y dura máximo 5 minutos en combate. Solo se puede realizar la transformación completa.*', 20, '[["fs",20]]', NULL, 93, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:095', 'inhumano', 'animals', 'Abilisk', 'Passive/Free', '20 uso(s) de Forma Salvaje', 'Ancestral', 'CR 21 · CA 22 · PG (HD) 380 (26d20+104) · Velocidad 40 pie / 40 trepar · FUE 26 (+8) · DES 14 (+2) · CON 24 (+7)', '**CR**: 21
**CA**: 22
**PG (HD)**: 380 (26d20+104)
**Velocidad**: 40 pie / 40 trepar
**FUE**: 26 (+8)
**DES**: 14 (+2)
**CON**: 24 (+7)
**Ataques**: Slam de tentáculo x3 +15, 10R, 2d10+8 B / Maw devorador (Recarga 5-6, 4d12+8 P)
**Habilidades especiales**: Drenaje de vida (en agarre), Metabolismo alienígena (ventaja vs veneno/enf.)
**Costo FS**: 20

*Solo disponibles desde nivel 20 (Potencial Inhumano Máximo). Cada transformación cuesta 20 usos de Forma Salvaje y dura máximo 5 minutos en combate. Solo se puede realizar la transformación completa.*', 20, '[["fs",20]]', NULL, 94, 1735689600000);
INSERT INTO entries (id, character_id, section, name, timing, cost, tag, summary, details, min_level, spend_json, meta_json, sort_order, updated_at) VALUES ('inhumano:animals:096', 'inhumano', 'animals', 'Outrider Alpha', 'Passive/Free', '20 uso(s) de Forma Salvaje', 'Ancestral', 'CR 19 · CA 20 · PG (HD) 270 (22d16+88) · Velocidad 60 pie / 60 trepar · FUE 22 (+6) · DES 24 (+7) · CON 18 (+4)', '**CR**: 19
**CA**: 20
**PG (HD)**: 270 (22d16+88)
**Velocidad**: 60 pie / 60 trepar
**FUE**: 22 (+6)
**DES**: 24 (+7)
**CON**: 18 (+4)
**Ataques**: Garras x3 +14, 5R, 2d8+7 C / Pounce (Derribo CD 17)
**Habilidades especiales**: Frenesí de manada, Avance implacable
**Costo FS**: 20

*Solo disponibles desde nivel 20 (Potencial Inhumano Máximo). Cada transformación cuesta 20 usos de Forma Salvaje y dura máximo 5 minutos en combate. Solo se puede realizar la transformación completa.*', 20, '[["fs",20]]', NULL, 95, 1735689600000);

