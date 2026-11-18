-- Move Arathi Highlands graveyard 99 to the official Classic Spirit Healer (entry 6491, guid 20040537).
-- Source of XYZ: live creature 20040537, same tuple in sql/custom/world/2026_09_27_00_world_forever_baseline_01.sql.
-- Previous loc (-1307.66, -3192.15) matched later-client WorldSafeLocs and sat ~591 yards from the SH.
-- Facing 150.29 deg = SH orientation 2.62308 rad.

UPDATE `world_safe_locs`
SET `LocX` = -1466.13,
    `LocY` = -2623.03,
    `LocZ` = 48.3792,
    `Facing` = 150.29,
    `Comment` = 'Arathi Highlands, Spirit Healer'
WHERE `ID` = 99;
