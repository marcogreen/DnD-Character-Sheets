ALTER TABLE characters ADD COLUMN inhumano_state_json TEXT;
UPDATE resources SET max_base=26,by_level_json='[3,4,7,8,9,10,11,13,14,15,16,17,18,19,20,21,22,24,25,26]',current_val=MIN(current_val,3) WHERE id='inhumano:fs';
