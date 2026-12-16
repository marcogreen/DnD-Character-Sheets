-- Fase F: salvaciones de muerte y competencia en habilidades.
ALTER TABLE characters ADD COLUMN death_successes INTEGER NOT NULL DEFAULT 0;
ALTER TABLE characters ADD COLUMN death_failures INTEGER NOT NULL DEFAULT 0;
-- Objeto { "athletics": 1, "stealth": 2 }  (1 = competente, 2 = pericia)
ALTER TABLE characters ADD COLUMN skills_prof_json TEXT NOT NULL DEFAULT '{}';