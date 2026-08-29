-- NAV4
-- Author: james_pham
-- DateCreated: 29-Nov-24 11:48:06 PM
--------------------------------------------------------------
-- More Horse
UPDATE BarbarianTribes
SET ScoutTag = 'CLASS_RECON',
	MeleeTag = 'CLASS_LIGHT_CAVALRY',
	RangedTag = 'CLASS_MOBILE_RANGED',
	SiegeTag = 'CLASS_HEAVY_CAVALRY',
	SupportTag = NULL,
	IsCoastal = 0
WHERE TribeType = 'TRIBE_MELEE'
	OR TribeType = 'TRIBE_NAVAL';

UPDATE BarbarianTribes
SET RequiredResource = NULL,
	ResourceRange = 0;

UPDATE BarbarianTribeForces
SET TribeType = 'TRIBE_CAVALRY'
WHERE TribeType = 'TRIBE_MELEE'
	OR TribeType = 'TRIBE_NAVAL';

UPDATE BarbarianAttackForces
SET MeleeTag = 'CLASS_LIGHT_CAVALRY';

UPDATE BarbarianAttackForces
SET RangeTag = 'CLASS_MOBILE_RANGED'
WHERE RangeTag = 'CLASS_RANGED'
	OR RangeTag = 'CLASS_NAVAL_RANGED';

UPDATE BarbarianAttackForces
SET SiegeTag = 'CLASS_HEAVY_CAVALRY'
WHERE SiegeTag = 'CLASS_SIEGE'
	OR SiegeTag = 'CLASS_NAVAL_RANGED';

UPDATE BarbarianAttackForces
SET SupportTag = NULL
WHERE SupportTag = 'CLASS_BATTERING_RAM';

UPDATE BarbarianAttackForces
SET SupportTag = NULL;

UPDATE BarbarianAttackForces
SET NumSupportUnits = 0
WHERE AttackForceType IN ('StandardAttack', 'HighDifficultyStandardAttack');

UPDATE GlobalParameters SET Value = 0 WHERE Name = 'BARBARIAN_CAMP_COASTAL_SPAWN_ROLL';

-- Barbarian Clan Mode
UPDATE BarbarianTribes
SET ScoutTag = 'CLASS_RECON',
	MeleeTag = 'CLASS_LIGHT_CAVALRY',
	RangedTag = 'CLASS_MOBILE_RANGED',
	SiegeTag = 'CLASS_HEAVY_CAVALRY',
	SupportTag = 'CLASS_BATTERING_RAM',
	IsCoastal = 0
WHERE TribeType = 'TRIBE_CLAN_MELEE_OPEN'
	OR TribeType = 'TRIBE_CLAN_NAVAL';

UPDATE BarbarianTribes
SET ScoutTag = 'CLASS_RECON',
	MeleeTag = 'CLASS_LIGHT_CAVALRY',
	RangedTag = 'CLASS_RANGED',
	SiegeTag = 'CLASS_HEAVY_CAVALRY',
	DefenderTag = 'CLASS_MELEE',
	SupportTag = 'CLASS_BATTERING_RAM',
	IsCoastal = 0
WHERE TribeType = 'TRIBE_CLAN_MELEE_FOREST';

UPDATE BarbarianTribes
SET ScoutTag = 'CLASS_RECON',
	MeleeTag = 'CLASS_LIGHT_CAVALRY',
	RangedTag = 'CLASS_HEAVY_CHARIOT',
	SiegeTag = 'CLASS_HEAVY_CHARIOT',
	DefenderTag = 'CLASS_RANGED',
	SupportTag = 'CLASS_BATTERING_RAM',
	IsCoastal = 0
WHERE TribeType = 'TRIBE_CLAN_MELEE_HILLS';

UPDATE BarbarianTribeForces
SET TribeType = 'TRIBE_CLAN_CAVALRY_OPEN'
WHERE TribeType = 'TRIBE_CLAN_MELEE_OPEN'
	OR TribeType = 'TRIBE_CLAN_NAVAL';

UPDATE BarbarianTribeForces
SET TribeType = 'TRIBE_CLAN_CAVALRY_JUNGLE'
WHERE TribeType = 'TRIBE_CLAN_MELEE_FOREST';

UPDATE BarbarianTribeForces
SET TribeType = 'TRIBE_CLAN_CAVALRY_CHARIOT'
WHERE TribeType = 'TRIBE_CLAN_MELEE_HILLS';