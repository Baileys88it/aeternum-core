-- Public filename 2026_11_25_04: applied on live as 2026_11_25_01_world_forever_feral_charge_cat_script.sql
-- Feral Charge (Cat) 414924: bind the CheckCast (rooted) script. The leap itself is core effect 175
-- (SPELL_EFFECT_JUMP_DEST_3). Safe to run again. (Karrz1 2026_11_14_14 + 3b17969395)
DELETE FROM spell_script_names WHERE ScriptName = 'spell_dru_classic_feral_charge_cat';
INSERT INTO spell_script_names (spell_id, ScriptName) VALUES (414924, 'spell_dru_classic_feral_charge_cat');
