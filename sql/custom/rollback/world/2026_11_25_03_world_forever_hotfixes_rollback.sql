-- Rollback for 2026-11-25 Forever hotfixes SQL (Feral Charge, Touch of the Grave, skinning, Clearcasting, Retribution/Thorns, Shield Specialization).
-- After this, also re-import the pre-apply dump of spell_proc 16870 if you need the previous Clearcasting row.

DELETE FROM spell_learn_spell WHERE entry=1238122 AND SpellID IN (414925,1238124);
DELETE FROM spell_script_names WHERE ScriptName IN ('classic_spell_undead_touch_of_the_grave','spell_dru_classic_feral_charge_cat');
DELETE FROM spell_proc WHERE SpellId IN (16870,12298,20150);
DELETE FROM classic_spell_value WHERE (spell_id, effect_index) IN
((7294,0),(10298,0),(10299,0),(10300,0),(10301,0),(467,0),(782,0),(1075,0),(8914,0),(9756,0),(9910,0));
UPDATE creature_template_difficulty SET SkinLootID=0 WHERE Entry IN (69,299,704,705,708,1509,2031,2032,2961,2966) AND DifficultyID=0;
DELETE FROM skinning_loot_template WHERE Entry IN (69,299,704,705,708,1509,2031,2032,2961,2966);