-- Fase G / paso 59: selección de conjuros preparados o conocidos.
-- NULL en los límites significa usar la progresión automática de la clase.
ALTER TABLE characters ADD COLUMN prepared_spells_max INTEGER;
ALTER TABLE characters ADD COLUMN prepared_cantrips_max INTEGER;
ALTER TABLE characters ADD COLUMN prepared_spells_json TEXT NOT NULL DEFAULT '[]';
ALTER TABLE characters ADD COLUMN prepared_arcanum_max INTEGER;
