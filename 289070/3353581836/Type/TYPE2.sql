-- NAV2
-- Author: james_pham
-- DateCreated: 29-Nov-24 11:44:24 PM
--------------------------------------------------------------
-- Disable Horse
UPDATE BarbarianTribes
SET ScoutTag = 'CLASS_RECON',
	MeleeTag = 'CLASS_MELEE',
	RangedTag = 'CLASS_RANGED',
	SiegeTag = 'CLASS_SIEGE',
	SupportTag = 'CLASS_BATTERING_RAM',
	IsCoastal = 0
WHERE TribeType = 'TRIBE_CAVALRY';

UPDATE BarbarianTribeForces
SET TribeType = 'TRIBE_MELEE'
WHERE TribeType = 'TRIBE_CAVALRY';

UPDATE BarbarianAttackForces
SET MeleeTag = 'CLASS_MELEE'
WHERE MeleeTag = 'CLASS_LIGHT_CAVALRY';

UPDATE BarbarianAttackForces
SET RangeTag = 'CLASS_RANGED'
WHERE RangeTag = 'CLASS_MOBILE_RANGED';

UPDATE BarbarianAttackForces
SET SiegeTag = 'CLASS_SIEGE'
WHERE SiegeTag = 'CLASS_HEAVY_CAVALRY';

UPDATE BarbarianAttackForces
SET SupportTag = 'CLASS_BATTERING_RAM',
	NumSupportUnits = 1
WHERE AttackForceType IN ('CavalryAttack', 'HighDifficultyCavalryAttack');

-- Barbarian Clan Mode
UPDATE BarbarianTribes
SET ScoutTag = 'CLASS_RECON',
	MeleeTag = 'CLASS_MELEE',
	RangedTag = 'CLASS_RANGED',
	SiegeTag = 'CLASS_SIEGE',
	SupportTag = 'CLASS_LIGHT_CAVALRY',
	IsCoastal = 0
WHERE TribeType = 'TRIBE_CLAN_CAVALRY_OPEN';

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
WHERE TribeType = 'TRIBE_CLAN_CAVALRY_OPEN';

UPDATE BarbarianTribeForces
SET TribeType = 'TRIBE_CLAN_MELEE_FOREST'
WHERE TribeType = 'TRIBE_CLAN_CAVALRY_JUNGLE';

UPDATE BarbarianTribeForces
SET TribeType = 'TRIBE_CLAN_MELEE_HILLS'
WHERE TribeType = 'TRIBE_CLAN_CAVALRY_CHARIOT';