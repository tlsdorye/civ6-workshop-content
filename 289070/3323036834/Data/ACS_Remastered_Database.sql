-- ACS_Remastered_Database
-- Author: Ophidy
-- DateCreated: 8/31/2024 7:58:48 PM
--------------------------------------------------------------
INSERT INTO Types
(Type,													Kind)
VALUES
('MODTYPE_ACSR_CAPITAL_GRANT_UNIT_BY_CLASS',			'KIND_MODIFIER');

INSERT INTO DynamicModifiers
(ModifierType,											CollectionType,						EffectType)
VALUES
('MODTYPE_ACSR_CAPITAL_GRANT_UNIT_BY_CLASS',			'COLLECTION_PLAYER_CAPITAL_CITY',	'EFFECT_GRANT_UNIT_BY_CLASS');

INSERT INTO GlobalParameters
(Name,											Value)
VALUES
('PARAMETER_ACSR_LIBERAT_FREE_MELEE',			3),
('PARAMETER_ACS_FAVOR_MULTIPLIER',				10),
('PARAMETER_ACSR_BASE_COST',					100),
('PARAMETER_ACSR_POP_FACTOR',					10),
('PARAMETER_ACSR_DISTRICT_FACTOR',				4),
('PARAMETER_ACSR_ENVOY_DIFF_FACTOR_MAX',		2),
('PARAMETER_ACSR_DISTANCE_FACTOR',				24);

INSERT INTO Modifiers (ModifierId, ModifierType) VALUES
('MODFEAT_ACSR_IDENTITY_PER_TURN', 'MODIFIER_SINGLE_CITY_ADJUST_IDENTITY_PER_TURN');

INSERT INTO ModifierArguments (ModifierId, Name, Value) VALUES
('MODFEAT_ACSR_IDENTITY_PER_TURN', 'Amount', 20);

INSERT INTO RequirementSets (RequirementSetId, RequirementSetType) VALUES
('REQSET_ACSR_IS_ANNEXED_CITY',	'REQUIREMENTSET_TEST_ALL');

INSERT INTO RequirementSetRequirements (RequirementSetId, RequirementId) VALUES
('REQSET_ACSR_IS_ANNEXED_CITY',	'REQ_ACSR_IS_ANNEXED_CITY');

INSERT INTO Requirements (RequirementId, RequirementType) VALUES
('REQ_ACSR_IS_ANNEXED_CITY', 'REQUIREMENT_PLOT_PROPERTY_MATCHES');

INSERT INTO RequirementArguments (RequirementId, Name, Value) VALUES
('REQ_ACSR_IS_ANNEXED_CITY', 'PropertyName', '	IS_ANNEXED'),
('REQ_ACSR_IS_ANNEXED_CITY', 'PropertyMinimum', 1);

INSERT INTO Modifiers (ModifierId, ModifierType, RunOnce, Permanent) VALUES
('MODFEAT_ACSR_RELEASE_BONUS',	'MODTYPE_ACSR_CAPITAL_GRANT_UNIT_BY_CLASS', 1, 1);

INSERT INTO ModifierArguments (ModifierId, Name, Value) VALUES
('MODFEAT_ACSR_RELEASE_BONUS', 'UnitPromotionClassType', 'PROMOTION_CLASS_MELEE');

INSERT INTO Modifiers
(ModifierId,										ModifierType,								SubjectRequirementSetId,                    RunOnce)
SELECT
'MODFEAT_ACSR_ABSORB_UNITS_'||CivilizationType,		'MODIFIER_PLAYER_UNITS_ADJUST_OWNER',		'REQSET_ACSR_PLAYER_IS_'||CivilizationType,	1
FROM Civilizations WHERE StartingCivilizationLevelType = 'CIVILIZATION_LEVEL_CITY_STATE';

INSERT INTO ModifierArguments
(ModifierId,										Name,				Value)
SELECT
'MODFEAT_ACSR_ABSORB_UNITS_'||CivilizationType,	'NewOwner',			'Player'
FROM Civilizations WHERE StartingCivilizationLevelType = 'CIVILIZATION_LEVEL_CITY_STATE';

INSERT INTO RequirementSets
(RequirementSetId,									RequirementSetType)
SELECT
'REQSET_ACSR_PLAYER_IS_'||CivilizationType,			'REQUIREMENTSET_TEST_ALL'
FROM Civilizations WHERE StartingCivilizationLevelType = 'CIVILIZATION_LEVEL_CITY_STATE';

INSERT INTO RequirementSetRequirements
(RequirementSetId,									RequirementId)
SELECT
'REQSET_ACSR_PLAYER_IS_'||CivilizationType,			'REQ_ACSR_PLAYER_IS_'||CivilizationType
FROM Civilizations WHERE StartingCivilizationLevelType = 'CIVILIZATION_LEVEL_CITY_STATE';

INSERT INTO Requirements
(RequirementId,										RequirementType)
SELECT
'REQ_ACSR_PLAYER_IS_'||CivilizationType,			'REQUIREMENT_PLAYER_TYPE_MATCHES'
FROM Civilizations WHERE StartingCivilizationLevelType = 'CIVILIZATION_LEVEL_CITY_STATE';

INSERT INTO RequirementArguments
(RequirementId,										Name,				Value)
SELECT
'REQ_ACSR_PLAYER_IS_'||CivilizationType,			'CivilizationType',	CivilizationType
FROM Civilizations WHERE StartingCivilizationLevelType = 'CIVILIZATION_LEVEL_CITY_STATE';

CREATE TRIGGER ACSR_AbsorbUnitsTrigger
AFTER INSERT ON Civilizations
WHEN NEW.StartingCivilizationLevelType = 'CIVILIZATION_LEVEL_CITY_STATE'
BEGIN
	INSERT OR IGNORE INTO Modifiers
	(ModifierId,											ModifierType,								SubjectRequirementSetId,							RunOnce)
	VALUES
	('MODFEAT_ACSR_ABSORB_UNITS_'||NEW.CivilizationType,	'MODIFIER_PLAYER_UNITS_ADJUST_OWNER',		'REQSET_ACSR_PLAYER_IS_'||NEW.CivilizationType,		1);

	INSERT OR IGNORE INTO ModifierArguments
	(ModifierId,											Name,				Value)
	VALUES
	('MODFEAT_ACSR_ABSORB_UNITS_'||NEW.CivilizationType,	'NewOwner',			'Player');

	INSERT OR IGNORE INTO RequirementSets
	(RequirementSetId,									RequirementSetType)
	VALUES
	('REQSET_ACSR_PLAYER_IS_'||NEW.CivilizationType,	'REQUIREMENTSET_TEST_ALL');

	INSERT OR IGNORE INTO RequirementSetRequirements
	(RequirementSetId,									RequirementId)
	VALUES
	('REQSET_ACSR_PLAYER_IS_'||NEW.CivilizationType,	'REQ_ACSR_PLAYER_IS_'||NEW.CivilizationType);

	INSERT OR IGNORE INTO Requirements
	(RequirementId,										RequirementType)
	VALUES
	('REQ_ACSR_PLAYER_IS_'||NEW.CivilizationType,		'REQUIREMENT_PLAYER_TYPE_MATCHES');

	INSERT OR IGNORE INTO RequirementArguments
	(RequirementId,										Name,				Value)
	VALUES
	('REQ_ACSR_PLAYER_IS_'||NEW.CivilizationType,		'CivilizationType',	NEW.CivilizationType);
END;

CREATE TRIGGER ACSR_RafflseAdjustGreatPersonIndividualActionModifiers
AFTER INSERT ON GreatPersonIndividualActionModifiers
WHEN NEW.ModifierId = 'GREATPERSON_CITY_STATE_ABSORB_EXPANSIONS'
BEGIN
	DELETE FROM GreatPersonIndividualActionModifiers WHERE ModifierId = NEW.ModifierId;
END;

CREATE TRIGGER ACSR_RafflseAdjustModifierArguments
AFTER INSERT ON ModifierArguments
WHEN NEW.ModifierId = 'GREATPERSON_CITY_STATE_ABSORB_EXPANSIONS'
BEGIN
	DELETE FROM ModifierArguments WHERE ModifierId = NEW.ModifierId;
END;

CREATE TRIGGER ACSR_RafflseAdjustModifierStrings
AFTER INSERT ON ModifierStrings
WHEN NEW.ModifierId = 'GREATPERSON_CITY_STATE_ABSORB_EXPANSIONS'
BEGIN
	DELETE FROM ModifierStrings WHERE ModifierId = NEW.ModifierId;
END;

CREATE TRIGGER ACSR_RafflseAdjustModifiers
AFTER INSERT ON Modifiers
WHEN NEW.ModifierId = 'GREATPERSON_CITY_STATE_ABSORB_EXPANSIONS'
BEGIN
	DELETE FROM Modifiers WHERE ModifierId = NEW.ModifierId;
END;

INSERT INTO Modifiers
(ModifierId,									ModifierType)
VALUES
('MODFEAT_ACSR_FREE_ANNEX',						'MODIFIER_PLAYER_GRANT_YIELD');

INSERT INTO ModifierArguments
(ModifierId,									Name,						Value)
VALUES
('MODFEAT_ACSR_FREE_ANNEX',						'YieldType',				'YIELD_GOLD'),
('MODFEAT_ACSR_FREE_ANNEX',						'Amount',					'0');

INSERT INTO ModifierStrings
(ModifierId,									Context,					Text)
VALUES
('MODFEAT_ACSR_FREE_ANNEX',						'Summary',					'LOC_ACSR_RAFFLES_ACTION');

CREATE TRIGGER ACSR_RafflseAdjustGreatPersonIndividuals
AFTER INSERT ON GreatPersonIndividuals
WHEN NEW.GreatPersonIndividualType = 'GREAT_PERSON_INDIVIDUAL_STAMFORD_RAFFLES'
BEGIN
	UPDATE GreatPersonIndividuals SET ActionRequiresCityStateTerritory = 1, ActionRequiresSuzerainTerritory = 0 WHERE GreatPersonIndividualType = NEW.GreatPersonIndividualType;
	
	INSERT INTO GreatPersonIndividualActionModifiers
	(GreatPersonIndividualType,						ModifierId,					AttachmentTargetType)
	VALUES
	('GREAT_PERSON_INDIVIDUAL_STAMFORD_RAFFLES',	'MODFEAT_ACSR_FREE_ANNEX',	'GREAT_PERSON_ACTION_ATTACHMENT_TARGET_UNIT_GREATPERSON');
END;