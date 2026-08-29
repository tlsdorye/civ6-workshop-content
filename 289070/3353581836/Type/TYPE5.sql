-- NAV5
-- Author: james_pham
-- DateCreated: 29-Nov-24 11:48:13 PM
--------------------------------------------------------------
-- Naval Only (doesn't work since inland barb camp cannot spawn naval units)
UPDATE BarbarianTribes
SET ScoutTag = 'CLASS_NAVAL_MELEE',
	MeleeTag = 'CLASS_NAVAL_MELEE',
	RangedTag = 'CLASS_NAVAL_RANGED',
	SiegeTag = 'CLASS_NAVAL_RANGED',
	SupportTag = NULL,
	IsCoastal = 1;

UPDATE BarbarianTribes
SET RequiredResource = NULL,
	ResourceRange = 0;

UPDATE BarbarianTribeForces
SET TribeType = 'TRIBE_NAVAL';

--UPDATE BarbarianTribeForces
--SET TribeType = 'TRIBE_CLAN_MELEE_OPEN'
--WHERE TribeType = 'TRIBE_CLAN_NAVAL';

UPDATE BarbarianAttackForces
SET MeleeTag = 'CLASS_NAVAL_MELEE';

UPDATE BarbarianAttackForces
SET RangeTag = 'CLASS_NAVAL_RANGED'
WHERE RangeTag = 'CLASS_RANGED'
	OR RangeTag = 'CLASS_MOBILE_RANGED';

UPDATE BarbarianAttackForces
SET SiegeTag = 'CLASS_NAVAL_RANGED'
WHERE SiegeTag = 'CLASS_SIEGE'
	OR SiegeTag = 'CLASS_HEAVY_CAVALRY';

UPDATE BarbarianAttackForces
SET SupportTag = NULL
WHERE SupportTag = 'CLASS_BATTERING_RAM';

UPDATE BarbarianAttackForces
SET SupportTag = NULL;

UPDATE BarbarianAttackForces
SET NumSupportUnits = 0
WHERE AttackForceType IN ('StandardAttack', 'HighDifficultyStandardAttack');

UPDATE GlobalParameters SET Value = 100 WHERE Name = 'BARBARIAN_CAMP_COASTAL_SPAWN_ROLL';