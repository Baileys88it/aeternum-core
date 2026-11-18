-- Stonetalon / Barrens border: restore attackable flags and hatchling faction.
-- Deepmoss Webspinner 4006: drop UNIT_FLAG_IMMUNE_TO_PC (256). 4005 and 4007 already have unit_flags 0.
-- Deepmoss Hatchling 4263: faction 22 like the other Deepmoss, not 35 (friendly). Summoned; display 100 left unchanged (no sourced display id).
-- Grimtotem Ruffian 11910: drop 0x02000300 (UNINTERACTIBLE|IMMUNE_TO_PC|IMMUNE_TO_NPC). 11911 already has unit_flags 0.
-- Barrens Guard 8016: same flag clear. Horde Guard 3501 already has unit_flags 0 and faction 85.

UPDATE `creature_template`
SET `unit_flags` = 0
WHERE `entry` = 4006 AND `unit_flags` = 256;

UPDATE `creature_template`
SET `faction` = 22
WHERE `entry` = 4263 AND `faction` = 35;

UPDATE `creature_template`
SET `unit_flags` = 0
WHERE `entry` = 11910 AND `unit_flags` = 33555200;

UPDATE `creature_template`
SET `unit_flags` = 0
WHERE `entry` = 8016 AND `unit_flags` = 33555200;
