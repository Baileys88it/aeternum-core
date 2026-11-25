-- Public filename 2026_11_25_03: applied on live as 2026_11_25_00_world_classic_touch_of_the_grave_casters.sql
-- Touch of the Grave never drained for Undead casters, and on this database the melee copy was also unbound.
-- The 1.60 client gives warriors, paladins and rogues 1260189 (20%) and priests, mages and warlocks 1260201 (30%).
-- Bind both to classic_spell_undead_touch_of_the_grave, which casts the drain 1260198 (Karrz1 a90cbb2098).
DELETE FROM spell_script_names WHERE ScriptName = 'classic_spell_undead_touch_of_the_grave' AND spell_id IN (1260189, 1260201);
INSERT INTO spell_script_names (spell_id, ScriptName) VALUES
(1260189, 'classic_spell_undead_touch_of_the_grave'),
(1260201, 'classic_spell_undead_touch_of_the_grave');
