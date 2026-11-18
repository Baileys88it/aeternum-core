-- Mining trainers teach Expert Miner (3568) and Artisan Miner (10249), not the use-abilities 3564/10248.
-- Source: Classic trainer spells (wowhead/classic 3568, 10249). Expert 5000c, skill 125, level 20; Artisan 50000c, skill 200, level 35.
-- 3564/10248 are the node-open skill-step spells learned by those trainer spells, not trainer entries.

INSERT INTO `trainer_spell`
  (`TrainerId`, `SpellId`, `MoneyCost`, `ReqSkillLine`, `ReqSkillRank`,
   `ReqAbility1`, `ReqAbility2`, `ReqAbility3`, `ReqLevel`, `VerifiedBuild`)
SELECT DISTINCT
  t.`TrainerId`, 3568, 5000, 186, 125, 0, 0, 0, 20, 0
FROM `trainer_spell` t
WHERE t.`SpellId` IN (2575, 2576, 3564, 10248)
ON DUPLICATE KEY UPDATE
  `MoneyCost` = 5000,
  `ReqSkillLine` = 186,
  `ReqSkillRank` = 125,
  `ReqAbility1` = 0,
  `ReqAbility2` = 0,
  `ReqAbility3` = 0,
  `ReqLevel` = 20,
  `VerifiedBuild` = 0;

DELETE FROM `trainer_spell` WHERE `SpellId` = 3564;

INSERT INTO `trainer_spell`
  (`TrainerId`, `SpellId`, `MoneyCost`, `ReqSkillLine`, `ReqSkillRank`,
   `ReqAbility1`, `ReqAbility2`, `ReqAbility3`, `ReqLevel`, `VerifiedBuild`)
SELECT DISTINCT
  t.`TrainerId`, 10249, 50000, 186, 200, 0, 0, 0, 35, 0
FROM `trainer_spell` t
WHERE t.`SpellId` IN (2575, 2576, 3568, 10248, 10249)
ON DUPLICATE KEY UPDATE
  `MoneyCost` = 50000,
  `ReqSkillLine` = 186,
  `ReqSkillRank` = 200,
  `ReqAbility1` = 0,
  `ReqAbility2` = 0,
  `ReqAbility3` = 0,
  `ReqLevel` = 35,
  `VerifiedBuild` = 0;

DELETE FROM `trainer_spell` WHERE `SpellId` = 10248;
