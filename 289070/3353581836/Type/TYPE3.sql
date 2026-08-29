-- NAV3
-- Author: james_pham
-- DateCreated: 29-Nov-24 11:46:24 PM
--------------------------------------------------------------
-- Melee Only
UPDATE BarbarianTribes
SET ScoutTag = 'CLASS_RECON',
	MeleeTag = 'CLASS_MELEE',
	RangedTag = 'CLASS_RANGED',
	SiegeTag = 'CLASS_SIEGE',
	SupportTag = 'CLASS_BATTERING_RAM',
	IsCoastal = 0
WHERE TribeType = 'TRIBE_CAVALRY'
	OR TribeType = 'TRIBE_NAVAL';
	
UPDATE BarbarianTribes
SET RequiredResource = NULL,
	ResourceRange = 0;

UPDATE BarbarianTribeForces
SET TribeType = 'TRIBE_MELEE'
WHERE TribeType = 'TRIBE_CAVALRY'
	OR TribeType = 'TRIBE_NAVAL';

UPDATE BarbarianAttackForces
SET MeleeTag = 'CLASS_MELEE';

UPDATE BarbarianAttackForces
SET RangeTag = 'CLASS_RANGED'
WHERE RangeTag = 'CLASS_MOBILE_RANGED'
	OR RangeTag = 'CLASS_NAVAL_RANGED';

UPDATE BarbarianAttackForces
SET SiegeTag = 'CLASS_SIEGE'
WHERE SiegeTag = 'CLASS_HEAVY_CAVALRY'
	OR SiegeTag = 'CLASS_NAVAL_RANGED';

UPDATE BarbarianAttackForces
SET SupportTag = 'CLASS_BATTERING_RAM',
	NumSupportUnits = 1
WHERE AttackForceType IN ('CavalryAttack', 'HighDifficultyCavalryAttack', 'NavalAttack', 'HighDifficultyNavalAttack');

UPDATE GlobalParameters SET Value = 0 WHERE Name = 'BARBARIAN_CAMP_COASTAL_SPAWN_ROLL';

-- Barbarian Clan Mode
UPDATE BarbarianTribes
SET ScoutTag = 'CLASS_RECON',
	MeleeTag = 'CLASS_MELEE',
	RangedTag = 'CLASS_RANGED',
	SiegeTag = 'CLASS_SIEGE',
	SupportTag = 'CLASS_LIGHT_CAVALRY',
	IsCoastal = 0
WHERE TribeType = 'TRIBE_CLAN_CAVALRY_OPEN'
	OR TribeType = 'TRIBE_CLAN_NAVAL';

UPDATE BarbarianTribes
SET ScoutTag = 'CLASS_RECON',
	MeleeTag = 'CLASS_MELEE',
	RangedTag = 'CLASS_RANGED',
	SiegeTag = 'CLASS_SIEGE',
	DefenderTag = 'CLASS_RANGED',
	SupportTag = 'CLASS_BATTERING_RAM',
	IsCoastal = 0
WHERE TribeType = 'TRIBE_CLAN_CAVALRY_JUNGLE';

UPDATE BarbarianTribes
SET ScoutTag = 'CLASS_RECON',
	MeleeTag = 'CLASS_MELEE',
	RangedTag = 'CLASS_ANTI_CAVALRY',
	SiegeTag = 'CLASS_SIEGE',
	DefenderTag = 'CLASS_MELEE',
	SupportTag = 'CLASS_RANGED',
	IsCoastal = 0
WHERE TribeType = 'TRIBE_CLAN_CAVALRY_CHARIOT';

UPDATE BarbarianTribeForces
SET TribeType = 'TRIBE_CLAN_MELEE_OPEN'
WHERE TribeType = 'TRIBE_CLAN_CAVALRY_OPEN'
	OR TribeType = 'TRIBE_CLAN_NAVAL';

UPDATE BarbarianTribeForces
SET TribeType = 'TRIBE_CLAN_MELEE_FOREST'
WHERE TribeType = 'TRIBE_CLAN_CAVALRY_JUNGLE';

UPDATE BarbarianTribeForces
SET TribeType = 'TRIBE_CLAN_MELEE_HILLS'
WHERE TribeType = 'TRIBE_CLAN_CAVALRY_CHARIOT';