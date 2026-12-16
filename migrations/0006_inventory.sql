-- Shared player-managed inventory with a per-character space limit.
ALTER TABLE characters ADD COLUMN inventory_capacity INTEGER NOT NULL DEFAULT 20;
