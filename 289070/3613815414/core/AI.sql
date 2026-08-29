
--------------------------------------------------------------------------------------------------------------------------
-- 1. 왕, 황제, 불멸자, 신 난이도에서 전사가 각각 1, 1, 2, 2기만 추가 됨 (원래 2, 3, 4, 5)
-- 2. AI가 도시를 필 때 마다 건설자 및 상인이 1기씩 제공
---------------------------------------------------------------------------------------------------------------------------

DELETE FROM MajorStartingUnits
WHERE Unit = 'UNIT_WARRIOR' and AiOnly = 1;

UPDATE MajorStartingUnits
SET DifficultyDelta = 30
WHERE Unit = 'UNIT_BUILDER' and AiOnly = 1;

INSERT INTO MajorStartingUnits
			(Era, Unit, Aionly, MinDifficulty, DifficultyDelta, OnDistrictCreated)
VALUES('ERA_ANCIENT','UNIT_WARRIOR',1,'DIFFICULTY_IMMORTAL',0.5,1);

INSERT INTO MajorStartingUnits
			(Era, Unit, Aionly, MinDifficulty, DifficultyDelta, OnDistrictCreated)
VALUES('ERA_ANCIENT','UNIT_TRADER',1,'DIFFICULTY_SETTLER',30,1);


--------------------------------------------------------------------------------------------------------------------------
-- AI 기본성향 조정 (우측은 원래 값 // 중간에 거쳤던 값)
--------------------------------------------------------------------------------------------------------------------------

UPDATE PseudoYields SET DefaultValue = 15.0 WHERE PseudoYieldType = 'PSEUDOYIELD_IMPROVEMENT'; -- 시설 3.0
UPDATE PseudoYields SET DefaultValue = 0.5 WHERE PseudoYieldType = 'PSEUDOYIELD_INFLUENCE'; -- 영향력 0.5
UPDATE PseudoYields SET DefaultValue = 3.0 WHERE PseudoYieldType = 'PSEUDOYIELD_UNIT_ARCHAEOLOGIST'; -- 고고학자 4.0
UPDATE PseudoYields SET DefaultValue = 0.7 WHERE PseudoYieldType = 'PSEUDOYIELD_UNIT_COMBAT'; -- 1.0
UPDATE PseudoYields SET DefaultValue = 0.9 WHERE PseudoYieldType = 'PSEUDOYIELD_UNIT_NAVAL_COMBAT'; -- 1.0
UPDATE PseudoYields SET DefaultValue = 7.0 WHERE PseudoYieldType = 'PSEUDOYIELD_UNIT_AIR_COMBAT'; -- 4.0
UPDATE PseudoYields SET DefaultValue = 1.0 WHERE PseudoYieldType = 'PSEUDOYIELD_UNIT_EXPLORER'; -- 1.0
UPDATE PseudoYields SET DefaultValue = 1.7 WHERE PseudoYieldType = 'PSEUDOYIELD_UNIT_SETTLER'; -- 1.6
UPDATE PseudoYields SET DefaultValue = 0.6 WHERE PseudoYieldType = 'PSEUDOYIELD_UNIT_RELIGIOUS'; -- 1.0
UPDATE PseudoYields SET DefaultValue = 50.0 WHERE PseudoYieldType = 'PSEUDOYIELD_UNIT_TRADE'; -- 1.0
UPDATE PseudoYields SET DefaultValue = 20.0 WHERE PseudoYieldType = 'PSEUDOYIELD_UNIT_SPY'; -- 20.0
UPDATE PseudoYields SET DefaultValue = 15.0 WHERE PseudoYieldType = 'PSEUDOYIELD_DISTRICT'; -- 8.0
UPDATE PseudoYields SET DefaultValue = 0.2 WHERE PseudoYieldType = 'PSEUDOYIELD_WONDER'; -- 2.0
UPDATE PseudoYields SET DefaultValue = 0.2 WHERE PseudoYieldType = 'PSEUDOYIELD_DIPLOMATIC_BONUS'; -- 0.25
UPDATE PseudoYields SET DefaultValue = 25.0 WHERE PseudoYieldType = 'PSEUDOYIELD_NUCLEAR_WEAPON'; -- 25.0
UPDATE PseudoYields SET DefaultValue = 1.0 WHERE PseudoYieldType = 'PSEUDOYIELD_RESOURCE_LUXURY'; -- 1.5
UPDATE PseudoYields SET DefaultValue = 100.0 WHERE PseudoYieldType = 'PSEUDOYIELD_SPACE_RACE'; -- 100.0
UPDATE PseudoYields SET DefaultValue = 6 WHERE PseudoYieldType = 'PSEUDOYIELD_CIVIC'; -- 5
UPDATE PseudoYields SET DefaultValue = 6 WHERE PseudoYieldType = 'PSEUDOYIELD_TECHNOLOGY'; -- 5
UPDATE PseudoYields SET DefaultValue = 0.5 WHERE PseudoYieldType = 'PSEUDOYIELD_TOURISM'; -- 1
UPDATE PseudoYields SET DefaultValue = 2 WHERE PseudoYieldType = 'PSEUDOYIELD_HAPPINESS'; -- 1

UPDATE PseudoYields SET DefaultValue = 5 WHERE PseudoYieldType = 'PSEUDOYIELD_GREATWORK_SCULPTURE'; -- 10
UPDATE PseudoYields SET DefaultValue = 5 WHERE PseudoYieldType = 'PSEUDOYIELD_GREATWORK_PORTRAIT'; -- 10
UPDATE PseudoYields SET DefaultValue = 5 WHERE PseudoYieldType = 'PSEUDOYIELD_GREATWORK_LANDSCAPE'; -- 10
UPDATE PseudoYields SET DefaultValue = 5 WHERE PseudoYieldType = 'PSEUDOYIELD_GREATWORK_RELIGIOUS'; -- 10
UPDATE PseudoYields SET DefaultValue = 5 WHERE PseudoYieldType = 'PSEUDOYIELD_GREATWORK_ARTIFACT'; -- 10
UPDATE PseudoYields SET DefaultValue = 5 WHERE PseudoYieldType = 'PSEUDOYIELD_GREATWORK_WRITING'; -- 10
UPDATE PseudoYields SET DefaultValue = 5 WHERE PseudoYieldType = 'PSEUDOYIELD_GREATWORK_MUSIC'; -- 10
UPDATE PseudoYields SET DefaultValue = 5 WHERE PseudoYieldType = 'PSEUDOYIELD_GREATWORK_RELIC'; -- 10


-- Number is a multiplier to the sum of the sqrt of each city population. Value increases the priority of the builds accordingly
-- NUMBER는 각 도시 인구의 평균값에 대한 곱이다. VALUE는 그에 따라 빌드의 우선 순위를 높입니다.

UPDATE PseudoYields SET DefaultValue = 0.7 WHERE PseudoYieldType = 'PSEUDOYIELD_STANDING_ARMY_NUMBER'; -- 1 (주둔군 숫자는 인구에 비례)
UPDATE PseudoYields SET DefaultValue = 0.1 WHERE PseudoYieldType = 'PSEUDOYIELD_STANDING_ARMY_VALUE'; -- 0.1 (우선순위)

-- The following are used to determine which cities to attack, and how high to rate that attack in comparison to all other production or uses
-- 다음은 공격할 도시를 결정하는 데 사용되며 다른 모든 생산 또는 사용과 비교하여 해당 공격을 얼마나 높게 평가할 것인지 결정하는 데 사용됩니다.

UPDATE PseudoYields SET DefaultValue = 450 WHERE PseudoYieldType = 'PSEUDOYIELD_CITY_BASE'; -- 450
UPDATE PseudoYields SET DefaultValue = 1000 WHERE PseudoYieldType = 'PSEUDOYIELD_CITY_DEFENSES'; -- 200
UPDATE PseudoYields SET DefaultValue = 300 WHERE PseudoYieldType = 'PSEUDOYIELD_CITY_DEFENDING_UNITS'; -- 80
UPDATE PseudoYields SET DefaultValue = 200 WHERE PseudoYieldType = 'PSEUDOYIELD_CITY_ORIGINAL_CAPITAL'; -- 200
UPDATE PseudoYields SET DefaultValue = 50 WHERE PseudoYieldType = 'PSEUDOYIELD_CITY_POPULATION'; -- 50


--------------------------------------------------------------------------------------------------------------------------
-- AI 시대에 따른 성향 조정 (우측은 원래 값)
-- 1. 중세~르네상스 문화 중시함. 이 시기에는 과학보단 문화쪽 보너스가 많다.
-- 2. 중세~르네상스 상업중심지, 항만을 반드시 건설함. 이 시기에 다음 성장을 위해선 교역로가 필수다.
-- 3. 산업시대에 산업구역을 잘 건설함. 이 시기에 산업구역의 효율이 가장 좋다. 전력보너스도 있으니까.
--------------------------------------------------------------------------------------------------------------------------

DELETE FROM AiFavoredItems	WHERE ListType = 'ClassicalPseudoYields';
DELETE FROM AiFavoredItems	WHERE ListType = 'ClassicalYields';
DELETE FROM AiFavoredItems	WHERE ListType = 'MedievalPseudoYields';
DELETE FROM AiFavoredItems	WHERE ListType = 'MedievalYields';
DELETE FROM AiFavoredItems	WHERE ListType = 'RenaissancePseudoYields';
DELETE FROM AiFavoredItems	WHERE ListType = 'RenaissanceYields';
DELETE FROM AiFavoredItems	WHERE ListType = 'IndustrialPseudoYields';
DELETE FROM AiFavoredItems	WHERE ListType = 'IndustrialYields';
DELETE FROM AiFavoredItems	WHERE ListType = 'ModernYields';


INSERT INTO Strategy_Priorities
			(StrategyType, ListType)
VALUES
('STRATEGY_MEDIEVAL_CHANGES',		'MedievalDistricts'),
('STRATEGY_RENAISSANCE_CHANGES',	'RenaissanceDistricts'),
('STRATEGY_INDUSTRIAL_CHANGES',		'IndustrialDistricts'),
('STRATEGY_MODERN_CHANGES',			'ModernDistricts');



INSERT INTO AiListTypes
			(ListType)
VALUES
('MedievalDistricts'),
('RenaissanceDistricts'),
('IndustrialDistricts'),
('ModernDistricts');


INSERT INTO AiLists
			(ListType, System)
VALUES
('MedievalDistricts',		'Districts'),
('RenaissanceDistricts',	'Districts'),
('IndustrialDistricts', 	'Districts'),
('ModernDistricts',			'Districts');


INSERT INTO AiFavoredItems
			(ListType, Item, Favored)
VALUES
('ClassicalDistricts', 'DISTRICT_COMMERCIAL_HUB', 1),
('ClassicalDistricts', 'DISTRICT_HARBOR', 1),
('ClassicalDistricts', 'DISTRICT_AQUEDUCT', 1),
('ClassicalDistricts', 'DISTRICT_DAM', 1),
('ClassicalDistricts', 'DISTRICT_GOVERNMENT', 1),

('MedievalDistricts', 'DISTRICT_COMMERCIAL_HUB', 1),
('MedievalDistricts', 'DISTRICT_HARBOR', 1),
('MedievalDistricts', 'DISTRICT_AQUEDUCT', 1),
('MedievalDistricts', 'DISTRICT_DAM', 1),
('MedievalDistricts', 'DISTRICT_GOVERNMENT', 1),

('RenaissanceDistricts', 'DISTRICT_CAMPUS', 1),
('RenaissanceDistricts', 'DISTRICT_HARBOR', 1),
('RenaissanceDistricts', 'DISTRICT_INDUSTRIAL_ZONE', 1),
('RenaissanceDistricts', 'DISTRICT_AQUEDUCT', 1),
('RenaissanceDistricts', 'DISTRICT_DAM', 1),
('RenaissanceDistricts', 'DISTRICT_GOVERNMENT', 1),

('IndustrialDistricts', 'DISTRICT_CAMPUS', 1),
('IndustrialDistricts', 'DISTRICT_INDUSTRIAL_ZONE', 1),
('IndustrialDistricts', 'DISTRICT_DAM', 1),

('ModernDistricts', 'DISTRICT_CAMPUS', 1),
('ModernDistricts', 'DISTRICT_INDUSTRIAL_ZONE', 1),
('ModernDistricts', 'DISTRICT_AERODROME', 1);


INSERT INTO AiFavoredItems
			(ListType, Item, Value)
VALUES
('ClassicalPseudoYields', 'PSEUDOYIELD_GPP_PROPHET', -10),
('ClassicalYields', 'YIELD_FAITH', 15),
('ClassicalYields', 'YIELD_FOOD', 20),
('ClassicalYields', 'YIELD_PRODUCTION', 15),
('ClassicalYields', 'YIELD_CULTURE', 10),

('MedievalPseudoYields', 'PSEUDOYIELD_GPP_PROPHET', -40),
('MedievalYields', 'YIELD_FOOD', 20),
('MedievalYields', 'YIELD_PRODUCTION', 15),
('MedievalYields', 'YIELD_CULTURE', 10),

('RenaissancePseudoYields', 'PSEUDOYIELD_GPP_PROPHET', -100),
('RenaissanceYields', 'YIELD_FAITH', -40),
('RenaissanceYields', 'YIELD_FOOD', 20),
('RenaissanceYields', 'YIELD_PRODUCTION', 15),
('RenaissanceYields', 'YIELD_CULTURE', 10),

('IndustrialPseudoYields', 'PSEUDOYIELD_GPP_PROPHET', -100),
('IndustrialYields', 'YIELD_FAITH', -40),
('IndustrialYields', 'YIELD_PRODUCTION', 20),
('IndustrialYields', 'YIELD_CULTURE', -20),
('IndustrialYields', 'YIELD_SCIENCE', 40),

('ModernPseudoYields', 'PSEUDOYIELD_GPP_PROPHET', -100),
('ModernYields', 'YIELD_FAITH', -40),
('ModernYields', 'YIELD_PRODUCTION', 20),
('ModernYields', 'YIELD_CULTURE', -40),
('ModernYields', 'YIELD_SCIENCE', 40);


UPDATE AiFavoredItems SET Value = 20 WHERE ListType = 'CultureVictoryPseudoYields';




--------------------------------------------------------------------------------------------------------------------------
-- AI가 유닛 생산에 사용하는 전략자원이 30% 감소
--------------------------------------------------------------------------------------------------------------------------

INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'AI_ARMY_STRATEGIC_RESOURCE_COST_DISCOUNT');

INSERT INTO	Modifiers	
			(ModifierId,											ModifierType,														SubjectRequirementSetId)
VALUES		('AI_ARMY_STRATEGIC_RESOURCE_COST_DISCOUNT',			'MODIFIER_PLAYER_CITIES_ATTACH_MODIFIER',							'PLAYER_IS_AI'),
			('AI_ARMY_STRATEGIC_RESOURCE_COST_DISCOUNT_MODIFIER',	'MODIFIER_CITY_ADJUST_STRATEGIC_RESOURCE_REQUIREMENT_MODIFIER',		null);

INSERT INTO ModifierArguments
			(ModifierId, Name, Value)
VALUES		('AI_ARMY_STRATEGIC_RESOURCE_COST_DISCOUNT', 'ModifierId', 'AI_ARMY_STRATEGIC_RESOURCE_COST_DISCOUNT_MODIFIER'),
			('AI_ARMY_STRATEGIC_RESOURCE_COST_DISCOUNT_MODIFIER', 'Amount', 30);

--------------------------------------------------------------------------------------------------------------------------
-- AI가 유닛 진급에 사용하는 전략자원이 30% 감소
--------------------------------------------------------------------------------------------------------------------------

INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'AI_ARMY_UPGRADE_RESOURCE_DISCOUNT');

INSERT INTO	Modifiers	
			(ModifierId,							ModifierType,													SubjectRequirementSetId)
VALUES		('AI_ARMY_UPGRADE_RESOURCE_DISCOUNT',	'MODIFIER_PLAYER_ADJUST_UNIT_UPGRADE_RESOURCE_COST_MODIFIER',	'PLAYER_IS_AI');

INSERT INTO ModifierArguments
			(ModifierId, Name, Value)
VALUES		('AI_ARMY_UPGRADE_RESOURCE_DISCOUNT', 'Amount', 30);



--------------------------------------------------------------------------------------------------------------------------
-- AI는 개발한 전략자원에서 2~4씩 더 획득, 과학기술에 따라 전략자원 추가획득 (석탄, 알루미늄, 석유, 우라늄은 +6까지 추가획득)
--------------------------------------------------------------------------------------------------------------------------

INSERT INTO TraitModifiers 
		(TraitType, ModifierId)
VALUES
		('TRAIT_LEADER_MAJOR_CIV', 'AI_BONUS_STRATEGICS_HORSE'),
		('TRAIT_LEADER_MAJOR_CIV', 'AI_BONUS_STRATEGICS_IRON'),
		('TRAIT_LEADER_MAJOR_CIV', 'AI_BONUS_STRATEGICS_NITER'),
		('TRAIT_LEADER_MAJOR_CIV', 'AI_BONUS_STRATEGICS_COAL'),
		('TRAIT_LEADER_MAJOR_CIV', 'AI_BONUS_STRATEGICS_OIL'),
		('TRAIT_LEADER_MAJOR_CIV', 'AI_BONUS_STRATEGICS_URANIUM'),
		('TRAIT_LEADER_MAJOR_CIV', 'AI_BONUS_STRATEGICS_ALUMINUM');

INSERT INTO Modifiers
		(ModifierId, ModifierType, SubjectRequirementSetId)
VALUES
		('AI_BONUS_STRATEGICS_HORSE', 'MODIFIER_PLAYER_CITIES_ADJUST_EXTRA_ACCUMULATION_SPECIFIC_RESOURCE','REQUIRES_AI_BONUS_STRATEGICS_HORSE'),
		('AI_BONUS_STRATEGICS_IRON', 'MODIFIER_PLAYER_CITIES_ADJUST_EXTRA_ACCUMULATION_SPECIFIC_RESOURCE','REQUIRES_AI_BONUS_STRATEGICS_IRON'),
		('AI_BONUS_STRATEGICS_NITER', 'MODIFIER_PLAYER_CITIES_ADJUST_EXTRA_ACCUMULATION_SPECIFIC_RESOURCE','REQUIRES_AI_BONUS_STRATEGICS_NITER'),
		('AI_BONUS_STRATEGICS_COAL', 'MODIFIER_PLAYER_CITIES_ADJUST_EXTRA_ACCUMULATION_SPECIFIC_RESOURCE','REQUIRES_AI_BONUS_STRATEGICS_COAL'),
		('AI_BONUS_STRATEGICS_OIL', 'MODIFIER_PLAYER_CITIES_ADJUST_EXTRA_ACCUMULATION_SPECIFIC_RESOURCE','REQUIRES_AI_BONUS_STRATEGICS_OIL'),
		('AI_BONUS_STRATEGICS_URANIUM', 'MODIFIER_PLAYER_CITIES_ADJUST_EXTRA_ACCUMULATION_SPECIFIC_RESOURCE','REQUIRES_AI_BONUS_STRATEGICS_URANIUM'),
		('AI_BONUS_STRATEGICS_ALUMINUM', 'MODIFIER_PLAYER_CITIES_ADJUST_EXTRA_ACCUMULATION_SPECIFIC_RESOURCE','REQUIRES_AI_BONUS_STRATEGICS_ALUMINUM');

INSERT INTO ModifierArguments
		(ModifierId, Name, Value)
VALUES
		('AI_BONUS_STRATEGICS_HORSE', 'ResourceType', 'RESOURCE_HORSES'),
		('AI_BONUS_STRATEGICS_HORSE', 'Amount', 2),
		('AI_BONUS_STRATEGICS_IRON', 'ResourceType', 'RESOURCE_IRON'),
		('AI_BONUS_STRATEGICS_IRON', 'Amount', 2),
		('AI_BONUS_STRATEGICS_NITER', 'ResourceType', 'RESOURCE_NITER'),
		('AI_BONUS_STRATEGICS_NITER', 'Amount', 2),
		('AI_BONUS_STRATEGICS_COAL', 'ResourceType', 'RESOURCE_COAL'),
		('AI_BONUS_STRATEGICS_COAL', 'Amount', 2),
		('AI_BONUS_STRATEGICS_OIL', 'ResourceType', 'RESOURCE_OIL'),
		('AI_BONUS_STRATEGICS_OIL', 'Amount', 2),
		('AI_BONUS_STRATEGICS_URANIUM', 'ResourceType', 'RESOURCE_URANIUM'),
		('AI_BONUS_STRATEGICS_URANIUM', 'Amount', 2),
		('AI_BONUS_STRATEGICS_ALUMINUM', 'ResourceType', 'RESOURCE_ALUMINUM'),
		('AI_BONUS_STRATEGICS_ALUMINUM', 'Amount', 2);
		

INSERT INTO RequirementSets 
		(RequirementSetId, RequirementSetType)
VALUES
		('REQUIRES_AI_BONUS_STRATEGICS_HORSE', 'REQUIREMENTSET_TEST_ALL'),
		('REQUIRES_AI_BONUS_STRATEGICS_IRON', 'REQUIREMENTSET_TEST_ALL'),
		('REQUIRES_AI_BONUS_STRATEGICS_NITER', 'REQUIREMENTSET_TEST_ALL'),
		('REQUIRES_AI_BONUS_STRATEGICS_COAL', 'REQUIREMENTSET_TEST_ALL'),
		('REQUIRES_AI_BONUS_STRATEGICS_OIL', 'REQUIREMENTSET_TEST_ALL'),
		('REQUIRES_AI_BONUS_STRATEGICS_URANIUM', 'REQUIREMENTSET_TEST_ALL'),
		('REQUIRES_AI_BONUS_STRATEGICS_ALUMINUM', 'REQUIREMENTSET_TEST_ALL');

INSERT INTO RequirementSetRequirements 
		(RequirementSetId, RequirementId)
VALUES
		('REQUIRES_AI_BONUS_STRATEGICS_HORSE', 'REQUIRES_PLAYER_IS_AI'),
		('REQUIRES_AI_BONUS_STRATEGICS_IRON', 'REQUIRES_PLAYER_IS_AI'),
		('REQUIRES_AI_BONUS_STRATEGICS_NITER', 'REQUIRES_PLAYER_IS_AI'),
		('REQUIRES_AI_BONUS_STRATEGICS_COAL', 'REQUIRES_PLAYER_IS_AI'),
		('REQUIRES_AI_BONUS_STRATEGICS_OIL', 'REQUIRES_PLAYER_IS_AI'),
		('REQUIRES_AI_BONUS_STRATEGICS_URANIUM', 'REQUIRES_PLAYER_IS_AI'),
		('REQUIRES_AI_BONUS_STRATEGICS_ALUMINUM', 'REQUIRES_PLAYER_IS_AI');
		
		
--

INSERT INTO TraitModifiers 
		(TraitType, ModifierId)
VALUES
		('TRAIT_LEADER_MAJOR_CIV', 'AI_BONUS_STRATEGICS_HORSE_2'),
		('TRAIT_LEADER_MAJOR_CIV', 'AI_BONUS_STRATEGICS_IRON_2'),
		('TRAIT_LEADER_MAJOR_CIV', 'AI_BONUS_STRATEGICS_NITER_2'),
		('TRAIT_LEADER_MAJOR_CIV', 'AI_BONUS_STRATEGICS_COAL_2'),
		('TRAIT_LEADER_MAJOR_CIV', 'AI_BONUS_STRATEGICS_OIL_2'),
		('TRAIT_LEADER_MAJOR_CIV', 'AI_BONUS_STRATEGICS_URANIUM_2'),
		('TRAIT_LEADER_MAJOR_CIV', 'AI_BONUS_STRATEGICS_ALUMINUM_2');

INSERT INTO Modifiers
		(ModifierId, ModifierType, SubjectRequirementSetId)
VALUES
		('AI_BONUS_STRATEGICS_HORSE_2', 'MODIFIER_PLAYER_CITIES_ADJUST_EXTRA_ACCUMULATION_SPECIFIC_RESOURCE','REQUIRES_AI_BONUS_STRATEGICS_HORSE_2'),
		('AI_BONUS_STRATEGICS_IRON_2', 'MODIFIER_PLAYER_CITIES_ADJUST_EXTRA_ACCUMULATION_SPECIFIC_RESOURCE','REQUIRES_AI_BONUS_STRATEGICS_IRON_2'),
		('AI_BONUS_STRATEGICS_NITER_2', 'MODIFIER_PLAYER_CITIES_ADJUST_EXTRA_ACCUMULATION_SPECIFIC_RESOURCE','REQUIRES_AI_BONUS_STRATEGICS_NITER_2'),
		('AI_BONUS_STRATEGICS_COAL_2', 'MODIFIER_PLAYER_CITIES_ADJUST_EXTRA_ACCUMULATION_SPECIFIC_RESOURCE','REQUIRES_AI_BONUS_STRATEGICS_COAL_2'),
		('AI_BONUS_STRATEGICS_OIL_2', 'MODIFIER_PLAYER_CITIES_ADJUST_EXTRA_ACCUMULATION_SPECIFIC_RESOURCE','REQUIRES_AI_BONUS_STRATEGICS_OIL_2'),
		('AI_BONUS_STRATEGICS_URANIUM_2', 'MODIFIER_PLAYER_CITIES_ADJUST_EXTRA_ACCUMULATION_SPECIFIC_RESOURCE','REQUIRES_AI_BONUS_STRATEGICS_URANIUM_2'),
		('AI_BONUS_STRATEGICS_ALUMINUM_2', 'MODIFIER_PLAYER_CITIES_ADJUST_EXTRA_ACCUMULATION_SPECIFIC_RESOURCE','REQUIRES_AI_BONUS_STRATEGICS_ALUMINUM_2');

INSERT INTO ModifierArguments
		(ModifierId, Name, Value)
VALUES
		('AI_BONUS_STRATEGICS_HORSE_2', 'ResourceType', 'RESOURCE_HORSES'),
		('AI_BONUS_STRATEGICS_HORSE_2', 'Amount', 1),
		('AI_BONUS_STRATEGICS_IRON_2', 'ResourceType', 'RESOURCE_IRON'),
		('AI_BONUS_STRATEGICS_IRON_2', 'Amount', 1),
		('AI_BONUS_STRATEGICS_NITER_2', 'ResourceType', 'RESOURCE_NITER'),
		('AI_BONUS_STRATEGICS_NITER_2', 'Amount', 1),
		('AI_BONUS_STRATEGICS_COAL_2', 'ResourceType', 'RESOURCE_COAL'),
		('AI_BONUS_STRATEGICS_COAL_2', 'Amount', 2),
		('AI_BONUS_STRATEGICS_OIL_2', 'ResourceType', 'RESOURCE_OIL'),
		('AI_BONUS_STRATEGICS_OIL_2', 'Amount', 2),
		('AI_BONUS_STRATEGICS_URANIUM_2', 'ResourceType', 'RESOURCE_URANIUM'),
		('AI_BONUS_STRATEGICS_URANIUM_2', 'Amount', 2),
		('AI_BONUS_STRATEGICS_ALUMINUM_2', 'ResourceType', 'RESOURCE_ALUMINUM'),
		('AI_BONUS_STRATEGICS_ALUMINUM_2', 'Amount', 2);
		

INSERT INTO RequirementSets 
		(RequirementSetId, RequirementSetType)
VALUES
		('REQUIRES_AI_BONUS_STRATEGICS_HORSE_2', 'REQUIREMENTSET_TEST_ALL'),
		('REQUIRES_AI_BONUS_STRATEGICS_IRON_2', 'REQUIREMENTSET_TEST_ALL'),
		('REQUIRES_AI_BONUS_STRATEGICS_NITER_2', 'REQUIREMENTSET_TEST_ALL'),
		('REQUIRES_AI_BONUS_STRATEGICS_COAL_2', 'REQUIREMENTSET_TEST_ALL'),
		('REQUIRES_AI_BONUS_STRATEGICS_OIL_2', 'REQUIREMENTSET_TEST_ALL'),
		('REQUIRES_AI_BONUS_STRATEGICS_URANIUM_2', 'REQUIREMENTSET_TEST_ALL'),
		('REQUIRES_AI_BONUS_STRATEGICS_ALUMINUM_2', 'REQUIREMENTSET_TEST_ALL');

INSERT INTO RequirementSetRequirements 
		(RequirementSetId, RequirementId)
VALUES
		('REQUIRES_AI_BONUS_STRATEGICS_HORSE_2', 	'REQUIRES_PLAYER_IS_AI'),
		('REQUIRES_AI_BONUS_STRATEGICS_HORSE_2', 	'AI_HAS_TECH_MILITARY_ENGINEERING'),
		('REQUIRES_AI_BONUS_STRATEGICS_IRON_2', 	'REQUIRES_PLAYER_IS_AI'),
		('REQUIRES_AI_BONUS_STRATEGICS_IRON_2', 	'AI_HAS_TECH_MILITARY_ENGINEERING'),
		('REQUIRES_AI_BONUS_STRATEGICS_NITER_2', 	'REQUIRES_PLAYER_IS_AI'),
		('REQUIRES_AI_BONUS_STRATEGICS_NITER_2', 	'AI_HAS_TECH_INDUSTRIALIZATION'),
		('REQUIRES_AI_BONUS_STRATEGICS_COAL_2', 	'REQUIRES_PLAYER_IS_AI'),
		('REQUIRES_AI_BONUS_STRATEGICS_COAL_2', 	'AI_HAS_TECH_CHEMISTRY'),
		('REQUIRES_AI_BONUS_STRATEGICS_OIL_2', 		'REQUIRES_PLAYER_IS_AI'),
		('REQUIRES_AI_BONUS_STRATEGICS_OIL_2', 		'AI_HAS_TECH_CHEMISTRY'),
		('REQUIRES_AI_BONUS_STRATEGICS_URANIUM_2', 	'REQUIRES_PLAYER_IS_AI'),
		('REQUIRES_AI_BONUS_STRATEGICS_URANIUM_2', 	'AI_HAS_TECH_NUCLEAR_FUSION'),
		('REQUIRES_AI_BONUS_STRATEGICS_ALUMINUM_2', 'REQUIRES_PLAYER_IS_AI'),
		('REQUIRES_AI_BONUS_STRATEGICS_ALUMINUM_2', 'AI_HAS_TECH_CHEMISTRY');
		
	
INSERT INTO Requirements
		(RequirementId, RequirementType)
VALUES
		('AI_HAS_TECH_MILITARY_ENGINEERING', 	'REQUIREMENT_PLAYER_HAS_TECHNOLOGY'),
		('AI_HAS_TECH_INDUSTRIALIZATION', 		'REQUIREMENT_PLAYER_HAS_TECHNOLOGY'),
		('AI_HAS_TECH_CHEMISTRY',				'REQUIREMENT_PLAYER_HAS_TECHNOLOGY'),
		('AI_HAS_TECH_NUCLEAR_FUSION',			'REQUIREMENT_PLAYER_HAS_TECHNOLOGY');

INSERT OR IGNORE INTO RequirementArguments
		(RequirementId,								Name,		 Value)
VALUES
		('AI_HAS_TECH_MILITARY_ENGINEERING',	'TechnologyType', 'TECH_MILITARY_ENGINEERING'),
		('AI_HAS_TECH_INDUSTRIALIZATION',		'TechnologyType', 'TECH_INDUSTRIALIZATION'),
		('AI_HAS_TECH_CHEMISTRY',				'TechnologyType', 'TECH_CHEMISTRY'),
		('AI_HAS_TECH_NUCLEAR_FUSION',			'TechnologyType', 'TECH_NUCLEAR_FUSION');

--


INSERT INTO TraitModifiers 
		(TraitType, ModifierId)
VALUES
		('TRAIT_LEADER_MAJOR_CIV', 'AI_BONUS_STRATEGICS_HORSE_3'),
		('TRAIT_LEADER_MAJOR_CIV', 'AI_BONUS_STRATEGICS_IRON_3'),
		('TRAIT_LEADER_MAJOR_CIV', 'AI_BONUS_STRATEGICS_NITER_3'),
		('TRAIT_LEADER_MAJOR_CIV', 'AI_BONUS_STRATEGICS_COAL_3'),
		('TRAIT_LEADER_MAJOR_CIV', 'AI_BONUS_STRATEGICS_OIL_3'),
		('TRAIT_LEADER_MAJOR_CIV', 'AI_BONUS_STRATEGICS_ALUMINUM_3');

INSERT INTO Modifiers
		(ModifierId, ModifierType, SubjectRequirementSetId)
VALUES
		('AI_BONUS_STRATEGICS_HORSE_3', 'MODIFIER_PLAYER_CITIES_ADJUST_EXTRA_ACCUMULATION_SPECIFIC_RESOURCE','REQUIRES_AI_BONUS_STRATEGICS_HORSE_3'),
		('AI_BONUS_STRATEGICS_IRON_3', 'MODIFIER_PLAYER_CITIES_ADJUST_EXTRA_ACCUMULATION_SPECIFIC_RESOURCE','REQUIRES_AI_BONUS_STRATEGICS_IRON_3'),
		('AI_BONUS_STRATEGICS_NITER_3', 'MODIFIER_PLAYER_CITIES_ADJUST_EXTRA_ACCUMULATION_SPECIFIC_RESOURCE','REQUIRES_AI_BONUS_STRATEGICS_NITER_3'),
		('AI_BONUS_STRATEGICS_COAL_3', 'MODIFIER_PLAYER_CITIES_ADJUST_EXTRA_ACCUMULATION_SPECIFIC_RESOURCE','REQUIRES_AI_BONUS_STRATEGICS_COAL_3'),
		('AI_BONUS_STRATEGICS_OIL_3', 'MODIFIER_PLAYER_CITIES_ADJUST_EXTRA_ACCUMULATION_SPECIFIC_RESOURCE','REQUIRES_AI_BONUS_STRATEGICS_OIL_3'),
		('AI_BONUS_STRATEGICS_ALUMINUM_3', 'MODIFIER_PLAYER_CITIES_ADJUST_EXTRA_ACCUMULATION_SPECIFIC_RESOURCE','REQUIRES_AI_BONUS_STRATEGICS_ALUMINUM_3');

INSERT INTO ModifierArguments
		(ModifierId, Name, Value)
VALUES
		('AI_BONUS_STRATEGICS_HORSE_3', 'ResourceType', 'RESOURCE_HORSES'),
		('AI_BONUS_STRATEGICS_HORSE_3', 'Amount', 1),
		('AI_BONUS_STRATEGICS_IRON_3', 'ResourceType', 'RESOURCE_IRON'),
		('AI_BONUS_STRATEGICS_IRON_3', 'Amount', 1),
		('AI_BONUS_STRATEGICS_NITER_3', 'ResourceType', 'RESOURCE_NITER'),
		('AI_BONUS_STRATEGICS_NITER_3', 'Amount', 1),
		('AI_BONUS_STRATEGICS_COAL_3', 'ResourceType', 'RESOURCE_COAL'),
		('AI_BONUS_STRATEGICS_COAL_3', 'Amount', 2),
		('AI_BONUS_STRATEGICS_OIL_3', 'ResourceType', 'RESOURCE_OIL'),
		('AI_BONUS_STRATEGICS_OIL_3', 'Amount', 2),
		('AI_BONUS_STRATEGICS_ALUMINUM_3', 'ResourceType', 'RESOURCE_ALUMINUM'),
		('AI_BONUS_STRATEGICS_ALUMINUM_3', 'Amount', 2);
		

INSERT INTO RequirementSets 
		(RequirementSetId, RequirementSetType)
VALUES
		('REQUIRES_AI_BONUS_STRATEGICS_HORSE_3', 'REQUIREMENTSET_TEST_ALL'),
		('REQUIRES_AI_BONUS_STRATEGICS_IRON_3', 'REQUIREMENTSET_TEST_ALL'),
		('REQUIRES_AI_BONUS_STRATEGICS_NITER_3', 'REQUIREMENTSET_TEST_ALL'),
		('REQUIRES_AI_BONUS_STRATEGICS_COAL_3', 'REQUIREMENTSET_TEST_ALL'),
		('REQUIRES_AI_BONUS_STRATEGICS_OIL_3', 'REQUIREMENTSET_TEST_ALL'),
		('REQUIRES_AI_BONUS_STRATEGICS_ALUMINUM_3', 'REQUIREMENTSET_TEST_ALL');

INSERT INTO RequirementSetRequirements 
		(RequirementSetId, RequirementId)
VALUES
		('REQUIRES_AI_BONUS_STRATEGICS_HORSE_3', 	'REQUIRES_PLAYER_IS_AI'),
		('REQUIRES_AI_BONUS_STRATEGICS_HORSE_3', 	'AI_HAS_TECH_INDUSTRIALIZATION'),
		('REQUIRES_AI_BONUS_STRATEGICS_IRON_3', 	'REQUIRES_PLAYER_IS_AI'),
		('REQUIRES_AI_BONUS_STRATEGICS_IRON_3', 	'AI_HAS_TECH_INDUSTRIALIZATION'),
		('REQUIRES_AI_BONUS_STRATEGICS_NITER_3', 	'REQUIRES_PLAYER_IS_AI'),
		('REQUIRES_AI_BONUS_STRATEGICS_NITER_3', 	'AI_HAS_TECH_CHEMISTRY'),
		('REQUIRES_AI_BONUS_STRATEGICS_COAL_3', 	'REQUIRES_PLAYER_IS_AI'),
		('REQUIRES_AI_BONUS_STRATEGICS_COAL_3', 	'AI_HAS_TECH_COMBINED_ARMS'),
		('REQUIRES_AI_BONUS_STRATEGICS_OIL_3', 		'REQUIRES_PLAYER_IS_AI'),
		('REQUIRES_AI_BONUS_STRATEGICS_OIL_3', 		'AI_HAS_TECH_COMBINED_ARMS'),
		('REQUIRES_AI_BONUS_STRATEGICS_ALUMINUM_3', 'REQUIRES_PLAYER_IS_AI'),
		('REQUIRES_AI_BONUS_STRATEGICS_ALUMINUM_3', 'AI_HAS_TECH_COMBINED_ARMS');
		
	
INSERT INTO Requirements
		(RequirementId, RequirementType)
VALUES
		('AI_HAS_TECH_COMBINED_ARMS',	'REQUIREMENT_PLAYER_HAS_TECHNOLOGY');

INSERT OR IGNORE INTO RequirementArguments
		(RequirementId,					Name,		 Value)
VALUES
		('AI_HAS_TECH_COMBINED_ARMS',	'TechnologyType', 'TECH_COMBINED_ARMS');


		
		
	
	
--------------------------------------------------------------------------------------------------------------------------
-- AI는 화폐로 관개를 획득. 조선으로 천문항법을 획득.
--------------------------------------------------------------------------------------------------------------------------

INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'AI_GET_TECH_IRRIGATION'),
			('TRAIT_LEADER_MAJOR_CIV',	'AI_GET_TECH_CELESTIAL_NAVIGATION');

INSERT INTO	Modifiers	
			(ModifierId,							ModifierType, 								SubjectRequirementSetId)
VALUES		('AI_GET_TECH_IRRIGATION',				'MODIFIER_PLAYER_GRANT_SPECIFIC_TECHNOLOGY', 'AI_GET_TECH_WRITING'),
			('AI_GET_TECH_CELESTIAL_NAVIGATION',	'MODIFIER_PLAYER_GRANT_SPECIFIC_TECHNOLOGY', 'AI_GET_TECH_CURRENCY');

INSERT INTO	ModifierArguments	
			(ModifierId,							Name,				Value)
VALUES		('AI_GET_TECH_IRRIGATION',				'TechType',			'TECH_IRRIGATION'),
			('AI_GET_TECH_CELESTIAL_NAVIGATION',	'TechType',			'TECH_CELESTIAL_NAVIGATION');


INSERT INTO RequirementSets 
		(RequirementSetId, RequirementSetType)
VALUES
		('AI_GET_TECH_WRITING', 'REQUIREMENTSET_TEST_ALL'),
		('AI_GET_TECH_CURRENCY', 'REQUIREMENTSET_TEST_ALL');

INSERT INTO RequirementSetRequirements 
		(RequirementSetId, RequirementId)
VALUES
		('AI_GET_TECH_WRITING', 'REQUIRES_AI_GET_TECH_WRITING'),
		('AI_GET_TECH_WRITING', 'REQUIRES_PLAYER_IS_AI'),
		
		('AI_GET_TECH_CURRENCY', 'REQUIRES_AI_GET_TECH_CURRENCY'),
		('AI_GET_TECH_CURRENCY', 'REQUIRES_PLAYER_IS_AI');
		
INSERT INTO Requirements
		(RequirementId, RequirementType)
VALUES
		('REQUIRES_AI_GET_TECH_WRITING'	, 'REQUIREMENT_PLAYER_HAS_TECHNOLOGY'),
		('REQUIRES_AI_GET_TECH_CURRENCY', 'REQUIREMENT_PLAYER_HAS_TECHNOLOGY');

INSERT OR IGNORE INTO RequirementArguments
		(RequirementId,	Name, Value)
VALUES
		('REQUIRES_AI_GET_TECH_WRITING',	'TechnologyType',	'TECH_CURRENCY'),
		('REQUIRES_AI_GET_TECH_CURRENCY',	'TechnologyType',	'TECH_SHIPBUILDING');



--------------------------------------------------------------------------------------------------------------------------
-- AI는 일부유닛을 생산하지 못 함 (공성추, 공성탑, 의무병, 열기구, 병참호송대, 드론, 전투기, 철갑함), 업그레이드는 가능함.
--------------------------------------------------------------------------------------------------------------------------

INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'AI_NO_UNIT_SIEGE_TOWER'),
			('TRAIT_LEADER_MAJOR_CIV',	'AI_NO_UNIT_MEDIC'),
			('TRAIT_LEADER_MAJOR_CIV',	'AI_NO_UNIT_OBSERVATION_BALLOON'),
			('TRAIT_LEADER_MAJOR_CIV',	'AI_NO_UNIT_DRONE'),
			('TRAIT_LEADER_MAJOR_CIV',	'AI_NO_UNIT_SUPPLY_CONVOY'),
			('TRAIT_LEADER_MAJOR_CIV',	'AI_NO_UNIT_FIGHTER'),
			('TRAIT_LEADER_MAJOR_CIV',	'AI_NO_UNIT_IRONCLAD');
			

INSERT INTO	Modifiers	
			(ModifierId,						ModifierType,							SubjectRequirementSetId)
VALUES		('AI_NO_UNIT_SIEGE_TOWER',			'MODIFIER_PLAYER_UNIT_BUILD_DISABLED', 'PLAYER_IS_AI'),
			('AI_NO_UNIT_MEDIC',				'MODIFIER_PLAYER_UNIT_BUILD_DISABLED', 'PLAYER_IS_AI'),
			('AI_NO_UNIT_OBSERVATION_BALLOON',	'MODIFIER_PLAYER_UNIT_BUILD_DISABLED', 'PLAYER_IS_AI'),
			('AI_NO_UNIT_DRONE',				'MODIFIER_PLAYER_UNIT_BUILD_DISABLED', 'PLAYER_IS_AI'),
			('AI_NO_UNIT_SUPPLY_CONVOY',		'MODIFIER_PLAYER_UNIT_BUILD_DISABLED', 'PLAYER_IS_AI'),
			('AI_NO_UNIT_FIGHTER',				'MODIFIER_PLAYER_UNIT_BUILD_DISABLED', 'PLAYER_IS_AI'),
			('AI_NO_UNIT_IRONCLAD',				'MODIFIER_PLAYER_UNIT_BUILD_DISABLED', 'PLAYER_IS_AI');

INSERT INTO	ModifierArguments	
			(ModifierId,						Name,			Value)
VALUES		('AI_NO_UNIT_SIEGE_TOWER',			'UnitType',		'UNIT_SIEGE_TOWER'),
			('AI_NO_UNIT_MEDIC',				'UnitType',		'UNIT_MEDIC'),
			('AI_NO_UNIT_OBSERVATION_BALLOON',	'UnitType',		'UNIT_OBSERVATION_BALLOON'),
			('AI_NO_UNIT_DRONE',				'UnitType',		'UNIT_DRONE'),
			('AI_NO_UNIT_SUPPLY_CONVOY',		'UnitType',		'UNIT_SUPPLY_CONVOY'),
			('AI_NO_UNIT_FIGHTER',				'UnitType',		'UNIT_FIGHTER'),
			('AI_NO_UNIT_IRONCLAD',				'UnitType',		'UNIT_IRONCLAD');



--------------------------------------------------------------------------------------------------------------------------
-- AI는 공병을 인공위성 연구이후 생산불가능
--------------------------------------------------------------------------------------------------------------------------

INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'AI_NO_UNIT_MILITARY_ENGINEER');

INSERT INTO	Modifiers	
			(ModifierId,						ModifierType,							SubjectRequirementSetId)
VALUES		('AI_NO_UNIT_MILITARY_ENGINEER',	'MODIFIER_PLAYER_UNIT_BUILD_DISABLED', 'AI_HAS_TECH_SATELLITES');

INSERT INTO	ModifierArguments	
			(ModifierId,						Name,			Value)
VALUES		
			('AI_NO_UNIT_MILITARY_ENGINEER',	'UnitType',		'UNIT_MILITARY_ENGINEER');

INSERT INTO RequirementSets 
		(RequirementSetId, RequirementSetType)
VALUES
		('AI_HAS_TECH_SATELLITES', 'REQUIREMENTSET_TEST_ALL');

INSERT INTO RequirementSetRequirements 
		(RequirementSetId, RequirementId)
VALUES
		('AI_HAS_TECH_SATELLITES', 'REQUIRES_AI_GET_TECH_SATELLITES'),
		('AI_HAS_TECH_SATELLITES', 'REQUIRES_PLAYER_IS_AI');
		
INSERT INTO Requirements
		(RequirementId, RequirementType)
VALUES
		('REQUIRES_AI_GET_TECH_SATELLITES', 'REQUIREMENT_PLAYER_HAS_TECHNOLOGY');

INSERT OR IGNORE INTO RequirementArguments
		(RequirementId,	Name, Value)
VALUES
		('REQUIRES_AI_GET_TECH_SATELLITES','TechnologyType', 'TECH_SATELLITES');





--------------------------------------------------------------------------------------------------------------------------
-- AI는 언덕에 농장을 건설하지 못함
--------------------------------------------------------------------------------------------------------------------------

DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_FARM' and TerrainType = 'TERRAIN_PLAINS_HILLS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_FARM' and TerrainType = 'TERRAIN_GRASS_HILLS');

INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_PLAINS_HILLS_IMPROVEMENT_FARM'),
			('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_GRASS_HILLS_IMPROVEMENT_FARM');

INSERT INTO	Modifiers	
			(ModifierId,								ModifierType,												SubjectRequirementSetId)
VALUES		('TERRAIN_PLAINS_HILLS_IMPROVEMENT_FARM',	'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI_HAS_CIVIL_ENGINEERING'),
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_FARM',	'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI_HAS_CIVIL_ENGINEERING');

INSERT INTO	ModifierArguments
			(ModifierId,								Name,				Value)
VALUES		('TERRAIN_PLAINS_HILLS_IMPROVEMENT_FARM',	'TerrainType',		'TERRAIN_PLAINS_HILLS'),
			('TERRAIN_PLAINS_HILLS_IMPROVEMENT_FARM',	'ImprovementType',	'IMPROVEMENT_FARM'),
			
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_FARM',	'TerrainType',		'TERRAIN_GRASS_HILLS'),
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_FARM',	'ImprovementType',	'IMPROVEMENT_FARM');


INSERT INTO RequirementSets 
		(RequirementSetId, RequirementSetType)
VALUES
		('PLAYER_IS_NOT_AI_HAS_CIVIL_ENGINEERING', 'REQUIREMENTSET_TEST_ALL');
		
INSERT INTO RequirementSetRequirements 
		(RequirementSetId, RequirementId)
VALUES
		('PLAYER_IS_NOT_AI_HAS_CIVIL_ENGINEERING', 'NEED_CIVIL_ENGINEERING'),
		('PLAYER_IS_NOT_AI_HAS_CIVIL_ENGINEERING', 'REQUIRES_PLAYER_IS_NOT_AI');
		
INSERT INTO Requirements
		(RequirementId, RequirementType)
VALUES
		('NEED_CIVIL_ENGINEERING',		'REQUIREMENT_PLAYER_HAS_CIVIC'),
		('REQUIRES_PLAYER_IS_NOT_AI', 	'REQUIREMENT_PLAYER_IS_HUMAN');

INSERT OR IGNORE INTO RequirementArguments
		(RequirementId,	Name, Value)
VALUES
		('NEED_CIVIL_ENGINEERING',	'CivicType', 'CIVIC_CIVIL_ENGINEERING');



--------------------------------------------------------------------------------------------------------------------------
-- AI는 태양열, 풍력 발전소를 사막과 툰드라에만 건설함
--------------------------------------------------------------------------------------------------------------------------

DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_SOLAR_FARM' and TerrainType = 'TERRAIN_PLAINS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_SOLAR_FARM' and TerrainType = 'TERRAIN_GRASS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_WIND_FARM' and TerrainType = 'TERRAIN_PLAINS_HILLS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_WIND_FARM' and TerrainType = 'TERRAIN_GRASS_HILLS');


INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_PLAINS_IMPROVEMENT_SOLAR_FARM'),
			('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_GRASS_IMPROVEMENT_SOLAR_FARM'),
			
			('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_PLAINS_HILLS_IMPROVEMENT_WIND_FARM'),
			('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_GRASS_HILLS_IMPROVEMENT_WIND_FARM');


INSERT INTO	Modifiers	
			(ModifierId,								ModifierType,												SubjectRequirementSetId)
VALUES		('TERRAIN_PLAINS_IMPROVEMENT_SOLAR_FARM',	'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TERRAIN_GRASS_IMPROVEMENT_SOLAR_FARM',	'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			
			('TERRAIN_PLAINS_HILLS_IMPROVEMENT_WIND_FARM',	'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_WIND_FARM',	'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI');

INSERT INTO	ModifierArguments	
			(ModifierId,								Name,			Value)
VALUES		('TERRAIN_PLAINS_IMPROVEMENT_SOLAR_FARM',	'TerrainType',		'TERRAIN_PLAINS'),
			('TERRAIN_PLAINS_IMPROVEMENT_SOLAR_FARM',	'ImprovementType',	'IMPROVEMENT_SOLAR_FARM'),
			('TERRAIN_GRASS_IMPROVEMENT_SOLAR_FARM',	'TerrainType',		'TERRAIN_GRASS'),
			('TERRAIN_GRASS_IMPROVEMENT_SOLAR_FARM',	'ImprovementType',	'IMPROVEMENT_SOLAR_FARM'),
			
			('TERRAIN_PLAINS_HILLS_IMPROVEMENT_WIND_FARM',	'TerrainType',		'TERRAIN_PLAINS_HILLS'),
			('TERRAIN_PLAINS_HILLS_IMPROVEMENT_WIND_FARM',	'ImprovementType',	'IMPROVEMENT_WIND_FARM'),
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_WIND_FARM',	'TerrainType',		'TERRAIN_GRASS_HILLS'),
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_WIND_FARM',	'ImprovementType',	'IMPROVEMENT_WIND_FARM');
			
			
INSERT INTO RequirementSets 
		(RequirementSetId, RequirementSetType)
VALUES
		('PLAYER_IS_NOT_AI', 'REQUIREMENTSET_TEST_ALL');
		
INSERT INTO RequirementSetRequirements 
		(RequirementSetId, RequirementId)
VALUES
		('PLAYER_IS_NOT_AI', 'REQUIRES_PLAYER_IS_NOT_AI');
		

--------------------------------------------------------------------------------------------------------------------------
-- AI가 지구라트를 초원과 평원에 건설하지 않음
--------------------------------------------------------------------------------------------------------------------------

DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_ZIGGURAT' and TerrainType = 'TERRAIN_PLAINS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_ZIGGURAT' and TerrainType = 'TERRAIN_GRASS');

INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_PLAINS_IMPROVEMENT_ZIGGURAT'),
			('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_GRASS_IMPROVEMENT_ZIGGURAT');

INSERT INTO	Modifiers	
			(ModifierId,								ModifierType,											SubjectRequirementSetId)
VALUES		('TERRAIN_PLAINS_IMPROVEMENT_ZIGGURAT',	'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TERRAIN_GRASS_IMPROVEMENT_ZIGGURAT',	'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI');

INSERT INTO	ModifierArguments
			(ModifierId,								Name,			Value)
VALUES		('TERRAIN_PLAINS_IMPROVEMENT_ZIGGURAT',	'TerrainType',		'TERRAIN_PLAINS'),
			('TERRAIN_PLAINS_IMPROVEMENT_ZIGGURAT',	'ImprovementType',	'IMPROVEMENT_ZIGGURAT'),
			
			('TERRAIN_GRASS_IMPROVEMENT_ZIGGURAT',	'TerrainType',		'TERRAIN_GRASS'),
			('TERRAIN_GRASS_IMPROVEMENT_ZIGGURAT',	'ImprovementType',	'IMPROVEMENT_ZIGGURAT');





--------------------------------------------------------------------------------------------------------------------------
-- AI는 야만인 상대로 전투력+5 획득
--------------------------------------------------------------------------------------------------------------------------

INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'AI_GET_BARBARIANCOMBAT');

INSERT INTO	Modifiers	
			(ModifierId,				ModifierType,									 SubjectRequirementSetId)
VALUES		('AI_GET_BARBARIANCOMBAT',	'MODIFIER_PLAYER_UNITS_ADJUST_BARBARIAN_COMBAT', 'PLAYER_IS_AI');

INSERT INTO	ModifierArguments	
			(ModifierId,				Name,			Value)
VALUES		
			('AI_GET_BARBARIANCOMBAT',	'Amount',		5);


--------------------------------------------------------------------------------------------------------------------------
-- AI는 항만과 상업중심지를 동시에 지은 도시에 특수지구 슬롯+1
--------------------------------------------------------------------------------------------------------------------------

INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'AI_COMMERCIAL_HUB_HARBOR_EXTRA_DISTRICT_EACH_CITY');

INSERT INTO	Modifiers	
			(ModifierId,											ModifierType,								SubjectRequirementSetId)
VALUES		('AI_COMMERCIAL_HUB_HARBOR_EXTRA_DISTRICT_EACH_CITY',	'MODIFIER_PLAYER_CITIES_EXTRA_DISTRICT',	'AI_HAS_COMMERCIAL_HUB_HARBOR');

INSERT INTO	ModifierArguments	
			(ModifierId,				Name,			Value)
VALUES		
			('AI_COMMERCIAL_HUB_HARBOR_EXTRA_DISTRICT_EACH_CITY',	'Amount',		1);


INSERT INTO RequirementSets 
		(RequirementSetId, RequirementSetType)
VALUES
		('AI_HAS_COMMERCIAL_HUB_HARBOR', 'REQUIREMENTSET_TEST_ALL');
		
INSERT INTO RequirementSetRequirements 
		(RequirementSetId, RequirementId)
VALUES
		('AI_HAS_COMMERCIAL_HUB_HARBOR', 'REQUIRES_PLAYER_IS_AI'),
		('AI_HAS_COMMERCIAL_HUB_HARBOR', 'REQUIRES_CITY_HAS_HARBOR'),
		('AI_HAS_COMMERCIAL_HUB_HARBOR', 'REQUIRES_CITY_HAS_COMMERCIAL_HUB');

		
		
--------------------------------------------------------------------------------------------------------------------------
-- 토목공학 연구이후 AI는 건설자 비용이 30% 감소, 생산가속+30%
--------------------------------------------------------------------------------------------------------------------------

INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'AI_PUBLICWORKS_BUILDERPRODUCTION');

INSERT INTO	Modifiers	
			(ModifierId,							ModifierType,									SubjectRequirementSetId)
VALUES		('AI_PUBLICWORKS_BUILDERPRODUCTION',	'MODIFIER_PLAYER_UNITS_ADJUST_UNIT_PRODUCTION',	'AI_WITH_CIVIL_ENGINEERING');

INSERT INTO	ModifierArguments	
			(ModifierId,				Name,			Value)
VALUES		
			('AI_PUBLICWORKS_BUILDERPRODUCTION',	'UnitType',		'UNIT_BUILDER'),
			('AI_PUBLICWORKS_BUILDERPRODUCTION',	'Amount',		30);


INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'AI_BUILDER_DISCOUNT');

INSERT INTO	Modifiers	
			(ModifierId,			ModifierType,										SubjectRequirementSetId)
VALUES		('AI_BUILDER_DISCOUNT',	'MODIFIER_PLAYER_CITIES_ADJUST_UNIT_PURCHASE_COST',	'AI_WITH_CIVIL_ENGINEERING');

INSERT INTO	ModifierArguments	
			(ModifierId,				Name,			Value)
VALUES		
			('AI_BUILDER_DISCOUNT',		'UnitType',		'UNIT_BUILDER'),
			('AI_BUILDER_DISCOUNT',		'Amount',		30);


INSERT INTO RequirementSets 
		(RequirementSetId, RequirementSetType)
VALUES
		('AI_WITH_CIVIL_ENGINEERING', 'REQUIREMENTSET_TEST_ALL');
		
INSERT INTO RequirementSetRequirements 
		(RequirementSetId, RequirementId)
VALUES
		('AI_WITH_CIVIL_ENGINEERING', 'NEED_CIVIL_ENGINEERING'),
		('AI_WITH_CIVIL_ENGINEERING', 'REQUIRES_PLAYER_IS_AI');



--------------------------------------------------------------------------------------------------------------------------
-- 미래기술 연구 후 GDR를 생산함.
--------------------------------------------------------------------------------------------------------------------------

INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'AI_LATE_UNIT_GDR');

INSERT INTO	Modifiers	
			(ModifierId,			ModifierType,							SubjectRequirementSetId)
VALUES		('AI_LATE_UNIT_GDR',	'MODIFIER_PLAYER_UNIT_BUILD_DISABLED', 	'AI_HAS_TECH_NANO_NUCLEAR');

INSERT INTO	ModifierArguments	
			(ModifierId,			Name,			Value)
VALUES		
			('AI_LATE_UNIT_GDR',	'UnitType',		'UNIT_GIANT_DEATH_ROBOT');



INSERT INTO RequirementSets 
		(RequirementSetId, RequirementSetType)
VALUES
		('AI_HAS_TECH_NANO_NUCLEAR', 'REQUIREMENTSET_TEST_ALL');

INSERT INTO RequirementSetRequirements 
		(RequirementSetId, RequirementId)
VALUES
		('AI_HAS_TECH_NANO_NUCLEAR', 'REQUIRES_AI_GET_TECH_NANOTECHNOLOGY'),
		('AI_HAS_TECH_NANO_NUCLEAR', 'REQUIRES_PLAYER_IS_AI');
		
INSERT INTO Requirements
		(RequirementId, RequirementType, Inverse)
VALUES
		('REQUIRES_AI_GET_TECH_NANOTECHNOLOGY', 'REQUIREMENT_PLAYER_HAS_TECHNOLOGY', 1);

INSERT INTO RequirementArguments
		(RequirementId,	Name, Value)
VALUES
		('REQUIRES_AI_GET_TECH_NANOTECHNOLOGY','TechnologyType', 'TECH_FUTURE_TECH');





--------------------------------------------------------------------------------------------------------------------------
-- AI의 군사유지비 절감, 시대에 따라 추가절감
--------------------------------------------------------------------------------------------------------------------------

INSERT INTO TraitModifiers 
		(TraitType, ModifierId)
VALUES	('TRAIT_LEADER_MAJOR_CIV', 'AI_BONUS_UNIT_MAINTENANCE_DISCOUNT'),
		('TRAIT_LEADER_MAJOR_CIV', 'AI_BONUS_UNIT_MAINTENANCE_DISCOUNT_2'),
		('TRAIT_LEADER_MAJOR_CIV', 'AI_BONUS_UNIT_MAINTENANCE_DISCOUNT_3');

INSERT INTO Modifiers
		(ModifierId, ModifierType, SubjectRequirementSetId)
VALUES	('AI_BONUS_UNIT_MAINTENANCE_DISCOUNT',	 'MODIFIER_PLAYER_ADJUST_UNIT_MAINTENANCE_DISCOUNT','PLAYER_IS_AI'),
		('AI_BONUS_UNIT_MAINTENANCE_DISCOUNT_2', 'MODIFIER_PLAYER_ADJUST_UNIT_MAINTENANCE_DISCOUNT','AI_NEED_CIVIC_GUILDS_FOR_DISCOUNT'),
		('AI_BONUS_UNIT_MAINTENANCE_DISCOUNT_3', 'MODIFIER_PLAYER_ADJUST_UNIT_MAINTENANCE_DISCOUNT','AI_NEED_CIVIC_COLD_WAR_FOR_DISCOUNT');

INSERT INTO ModifierArguments
		(ModifierId, Name, Value)
VALUES	('AI_BONUS_UNIT_MAINTENANCE_DISCOUNT', 'Amount', 1),
		('AI_BONUS_UNIT_MAINTENANCE_DISCOUNT_2', 'Amount', 1),
		('AI_BONUS_UNIT_MAINTENANCE_DISCOUNT_3', 'Amount', 2);

INSERT INTO RequirementSets 
		(RequirementSetId, RequirementSetType)
VALUES	('AI_NEED_CIVIC_GUILDS_FOR_DISCOUNT',		'REQUIREMENTSET_TEST_ALL'),
		('AI_NEED_CIVIC_COLD_WAR_FOR_DISCOUNT', 	'REQUIREMENTSET_TEST_ALL');

INSERT INTO RequirementSetRequirements 
		(RequirementSetId, RequirementId)
VALUES	('AI_NEED_CIVIC_GUILDS_FOR_DISCOUNT',		'REQUIRES_AI_NEED_CIVIC_GUILDS'),
		('AI_NEED_CIVIC_GUILDS_FOR_DISCOUNT',		'REQUIRES_PLAYER_IS_AI'),
		('AI_NEED_CIVIC_COLD_WAR_FOR_DISCOUNT',		'REQUIRES_AI_NEED_AI_NEED_CIVIC_COLD_WAR'),
		('AI_NEED_CIVIC_COLD_WAR_FOR_DISCOUNT',		'REQUIRES_PLAYER_IS_AI');



--------------------------------------------------------------------------------------------------------------------------
-- AI는 댐, 송수로, 우주공항 건설+30% 가속
--------------------------------------------------------------------------------------------------------------------------

INSERT INTO TraitModifiers 
		(TraitType, ModifierId)
VALUES	('TRAIT_LEADER_MAJOR_CIV', 'AI_DAM_PRODUCTION_PRODUCTION'),
		('TRAIT_LEADER_MAJOR_CIV', 'AI_AQUEDUCT_PRODUCTION_PRODUCTION'),
		('TRAIT_LEADER_MAJOR_CIV', 'AI_SPACEPORT_PRODUCTION_PRODUCTION');

INSERT INTO Modifiers
		(ModifierId, ModifierType, SubjectRequirementSetId)
VALUES	('AI_DAM_PRODUCTION_PRODUCTION',	 'MODIFIER_PLAYER_CITIES_ADJUST_DISTRICT_PRODUCTION','PLAYER_IS_AI'),
		('AI_AQUEDUCT_PRODUCTION_PRODUCTION', 'MODIFIER_PLAYER_CITIES_ADJUST_DISTRICT_PRODUCTION','PLAYER_IS_AI'),
		('AI_SPACEPORT_PRODUCTION_PRODUCTION', 'MODIFIER_PLAYER_CITIES_ADJUST_DISTRICT_PRODUCTION','PLAYER_IS_AI');

INSERT INTO ModifierArguments
		(ModifierId, Name, Value)
VALUES	('AI_DAM_PRODUCTION_PRODUCTION', 'DistrictType', 'DISTRICT_DAM'),
		('AI_DAM_PRODUCTION_PRODUCTION', 'Amount', 30),
		
		('AI_AQUEDUCT_PRODUCTION_PRODUCTION', 'DistrictType', 'DISTRICT_AQUEDUCT'),
		('AI_AQUEDUCT_PRODUCTION_PRODUCTION', 'Amount', 30),
		
		('AI_SPACEPORT_PRODUCTION_PRODUCTION', 'DistrictType', 'DISTRICT_SPACEPORT'),
		('AI_SPACEPORT_PRODUCTION_PRODUCTION', 'Amount', 30);


--------------------------------------------------------------------------------------------------------------------------
-- 노벨상에 덜 적극적임
--------------------------------------------------------------------------------------------------------------------------

UPDATE CongressAiChanges SET Value = 0 WHERE PseudoYieldType = 'PSEUDOYIELD_GPP_GENERAL';
UPDATE CongressAiChanges SET Value = 0 WHERE PseudoYieldType = 'PSEUDOYIELD_GPP_ADMIRAL';
UPDATE CongressAiChanges SET Value = 0 WHERE PseudoYieldType = 'PSEUDOYIELD_GPP_ENGINEER';
UPDATE CongressAiChanges SET Value = 0 WHERE PseudoYieldType = 'PSEUDOYIELD_GPP_MERCHANT';
UPDATE CongressAiChanges SET Value = 0 WHERE PseudoYieldType = 'PSEUDOYIELD_GPP_SCIENTIST';
UPDATE CongressAiChanges SET Value = 0 WHERE PseudoYieldType = 'PSEUDOYIELD_GPP_WRITER';
UPDATE CongressAiChanges SET Value = 0 WHERE PseudoYieldType = 'PSEUDOYIELD_GPP_ARTIST';
UPDATE CongressAiChanges SET Value = 0 WHERE PseudoYieldType = 'PSEUDOYIELD_GPP_MUSICIAN';




--------------------------------------------------------------------------------------------------------------------------
-- 도시국가 시설을 툰드라, 사막에만 건설
--------------------------------------------------------------------------------------------------------------------------

DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_COLOSSAL_HEAD' and TerrainType = 'TERRAIN_PLAINS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_COLOSSAL_HEAD' and TerrainType = 'TERRAIN_PLAINS_HILLS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_COLOSSAL_HEAD' and TerrainType = 'TERRAIN_GRASS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_COLOSSAL_HEAD' and TerrainType = 'TERRAIN_GRASS_HILLS');

INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_PLAINS_IMPROVEMENT_COLOSSAL_HEAD'),
			('TRAIT_LEADER_MAJOR_CIV',	'TTERRAIN_PLAINS_HILLS_IMPROVEMENT_COLOSSAL_HEAD'),
			('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_GRASS_IMPROVEMENT_COLOSSAL_HEAD'),
			('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_GRASS_HILLS_IMPROVEMENT_COLOSSAL_HEAD');

INSERT INTO	Modifiers	
			(ModifierId,										ModifierType,												SubjectRequirementSetId)
VALUES		('TERRAIN_PLAINS_IMPROVEMENT_COLOSSAL_HEAD',		'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TTERRAIN_PLAINS_HILLS_IMPROVEMENT_COLOSSAL_HEAD',	'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TERRAIN_GRASS_IMPROVEMENT_COLOSSAL_HEAD',			'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_COLOSSAL_HEAD',	'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI');

INSERT INTO	ModifierArguments
			(ModifierId,										Name,				Value)
VALUES		('TERRAIN_PLAINS_IMPROVEMENT_COLOSSAL_HEAD',		'TerrainType',		'TERRAIN_PLAINS'),
			('TERRAIN_PLAINS_IMPROVEMENT_COLOSSAL_HEAD',		'ImprovementType',	'IMPROVEMENT_COLOSSAL_HEAD'),
			('TTERRAIN_PLAINS_HILLS_IMPROVEMENT_COLOSSAL_HEAD',	'TerrainType',		'TERRAIN_PLAINS_HILLS'),
			('TTERRAIN_PLAINS_HILLS_IMPROVEMENT_COLOSSAL_HEAD',	'ImprovementType',	'IMPROVEMENT_COLOSSAL_HEAD'),
			('TERRAIN_GRASS_IMPROVEMENT_COLOSSAL_HEAD',			'TerrainType',		'TERRAIN_GRASS'),
			('TERRAIN_GRASS_IMPROVEMENT_COLOSSAL_HEAD',			'ImprovementType',	'IMPROVEMENT_COLOSSAL_HEAD'),
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_COLOSSAL_HEAD',	'TerrainType',		'TERRAIN_GRASS_HILLS'),
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_COLOSSAL_HEAD',	'ImprovementType',	'IMPROVEMENT_COLOSSAL_HEAD');


DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_MONASTERY' and TerrainType = 'TERRAIN_PLAINS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_MONASTERY' and TerrainType = 'TERRAIN_PLAINS_HILLS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_MONASTERY' and TerrainType = 'TERRAIN_GRASS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_MONASTERY' and TerrainType = 'TERRAIN_GRASS_HILLS');

INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_PLAINS_IMPROVEMENT_MONASTERY'),
			('TRAIT_LEADER_MAJOR_CIV',	'TTERRAIN_PLAINS_HILLS_IMPROVEMENT_MONASTERY'),
			('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_GRASS_IMPROVEMENT_MONASTERY'),
			('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_GRASS_HILLS_IMPROVEMENT_MONASTERY');

INSERT INTO	Modifiers	
			(ModifierId,										ModifierType,												SubjectRequirementSetId)
VALUES		('TERRAIN_PLAINS_IMPROVEMENT_MONASTERY',		'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TTERRAIN_PLAINS_HILLS_IMPROVEMENT_MONASTERY',	'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TERRAIN_GRASS_IMPROVEMENT_MONASTERY',			'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_MONASTERY',	'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI');

INSERT INTO	ModifierArguments
			(ModifierId,										Name,				Value)
VALUES		('TERRAIN_PLAINS_IMPROVEMENT_MONASTERY',		'TerrainType',		'TERRAIN_PLAINS'),
			('TERRAIN_PLAINS_IMPROVEMENT_MONASTERY',		'ImprovementType',	'IMPROVEMENT_MONASTERY'),
			('TTERRAIN_PLAINS_HILLS_IMPROVEMENT_MONASTERY',	'TerrainType',		'TERRAIN_PLAINS_HILLS'),
			('TTERRAIN_PLAINS_HILLS_IMPROVEMENT_MONASTERY',	'ImprovementType',	'IMPROVEMENT_MONASTERY'),
			('TERRAIN_GRASS_IMPROVEMENT_MONASTERY',			'TerrainType',		'TERRAIN_GRASS'),
			('TERRAIN_GRASS_IMPROVEMENT_MONASTERY',			'ImprovementType',	'IMPROVEMENT_MONASTERY'),
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_MONASTERY',	'TerrainType',		'TERRAIN_GRASS_HILLS'),
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_MONASTERY',	'ImprovementType',	'IMPROVEMENT_MONASTERY');


DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_ALCAZAR' and TerrainType = 'TERRAIN_PLAINS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_ALCAZAR' and TerrainType = 'TERRAIN_PLAINS_HILLS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_ALCAZAR' and TerrainType = 'TERRAIN_GRASS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_ALCAZAR' and TerrainType = 'TERRAIN_GRASS_HILLS');

INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_PLAINS_IMPROVEMENT_ALCAZAR'),
			('TRAIT_LEADER_MAJOR_CIV',	'TTERRAIN_PLAINS_HILLS_IMPROVEMENT_ALCAZAR'),
			('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_GRASS_IMPROVEMENT_ALCAZAR'),
			('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_GRASS_HILLS_IMPROVEMENT_ALCAZAR');

INSERT INTO	Modifiers	
			(ModifierId,										ModifierType,												SubjectRequirementSetId)
VALUES		('TERRAIN_PLAINS_IMPROVEMENT_ALCAZAR',			'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TTERRAIN_PLAINS_HILLS_IMPROVEMENT_ALCAZAR',	'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TERRAIN_GRASS_IMPROVEMENT_ALCAZAR',			'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_ALCAZAR',		'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI');

INSERT INTO	ModifierArguments
			(ModifierId,										Name,				Value)
VALUES		('TERRAIN_PLAINS_IMPROVEMENT_ALCAZAR',			'TerrainType',		'TERRAIN_PLAINS'),
			('TERRAIN_PLAINS_IMPROVEMENT_ALCAZAR',			'ImprovementType',	'IMPROVEMENT_ALCAZAR'),
			('TTERRAIN_PLAINS_HILLS_IMPROVEMENT_ALCAZAR',	'TerrainType',		'TERRAIN_PLAINS_HILLS'),
			('TTERRAIN_PLAINS_HILLS_IMPROVEMENT_ALCAZAR',	'ImprovementType',	'IMPROVEMENT_ALCAZAR'),
			('TERRAIN_GRASS_IMPROVEMENT_ALCAZAR',			'TerrainType',		'TERRAIN_GRASS'),
			('TERRAIN_GRASS_IMPROVEMENT_ALCAZAR',			'ImprovementType',	'IMPROVEMENT_ALCAZAR'),
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_ALCAZAR',		'TerrainType',		'TERRAIN_GRASS_HILLS'),
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_ALCAZAR',		'ImprovementType',	'IMPROVEMENT_ALCAZAR');


DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_MOAI' and TerrainType = 'TERRAIN_PLAINS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_MOAI' and TerrainType = 'TERRAIN_PLAINS_HILLS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_MOAI' and TerrainType = 'TERRAIN_GRASS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_MOAI' and TerrainType = 'TERRAIN_GRASS_HILLS');

INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_PLAINS_IMPROVEMENT_MOAI'),
			('TRAIT_LEADER_MAJOR_CIV',	'TTERRAIN_PLAINS_HILLS_IMPROVEMENT_MOAI'),
			('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_GRASS_IMPROVEMENT_MOAI'),
			('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_GRASS_HILLS_IMPROVEMENT_MOAI');

INSERT INTO	Modifiers	
			(ModifierId,								ModifierType,												SubjectRequirementSetId)
VALUES		('TERRAIN_PLAINS_IMPROVEMENT_MOAI',			'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TTERRAIN_PLAINS_HILLS_IMPROVEMENT_MOAI',	'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TERRAIN_GRASS_IMPROVEMENT_MOAI',			'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_MOAI',	'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI');

INSERT INTO	ModifierArguments
			(ModifierId,								Name,				Value)
VALUES		('TERRAIN_PLAINS_IMPROVEMENT_MOAI',			'TerrainType',		'TERRAIN_PLAINS'),
			('TERRAIN_PLAINS_IMPROVEMENT_MOAI',			'ImprovementType',	'IMPROVEMENT_MOAI'),
			('TTERRAIN_PLAINS_HILLS_IMPROVEMENT_MOAI',	'TerrainType',		'TERRAIN_PLAINS_HILLS'),
			('TTERRAIN_PLAINS_HILLS_IMPROVEMENT_MOAI',	'ImprovementType',	'IMPROVEMENT_MOAI'),
			('TERRAIN_GRASS_IMPROVEMENT_MOAI',			'TerrainType',		'TERRAIN_GRASS'),
			('TERRAIN_GRASS_IMPROVEMENT_MOAI',			'ImprovementType',	'IMPROVEMENT_MOAI'),
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_MOAI',	'TerrainType',		'TERRAIN_GRASS_HILLS'),
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_MOAI',	'ImprovementType',	'IMPROVEMENT_MOAI');


DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_MOUND' and TerrainType = 'TERRAIN_PLAINS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_MOUND' and TerrainType = 'TERRAIN_PLAINS_HILLS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_MOUND' and TerrainType = 'TERRAIN_GRASS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_MOUND' and TerrainType = 'TERRAIN_GRASS_HILLS');

INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_PLAINS_IMPROVEMENT_MOUND'),
			('TRAIT_LEADER_MAJOR_CIV',	'TTERRAIN_PLAINS_HILLS_IMPROVEMENT_MOUND'),
			('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_GRASS_IMPROVEMENT_MOUND'),
			('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_GRASS_HILLS_IMPROVEMENT_MOUND');

INSERT INTO	Modifiers	
			(ModifierId,								ModifierType,												SubjectRequirementSetId)
VALUES		('TERRAIN_PLAINS_IMPROVEMENT_MOUND',		'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TTERRAIN_PLAINS_HILLS_IMPROVEMENT_MOUND',	'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TERRAIN_GRASS_IMPROVEMENT_MOUND',			'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_MOUND',	'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI');

INSERT INTO	ModifierArguments
			(ModifierId,								Name,				Value)
VALUES		('TERRAIN_PLAINS_IMPROVEMENT_MOUND',		'TerrainType',		'TERRAIN_PLAINS'),
			('TERRAIN_PLAINS_IMPROVEMENT_MOUND',		'ImprovementType',	'IMPROVEMENT_MOUND'),
			('TTERRAIN_PLAINS_HILLS_IMPROVEMENT_MOUND',	'TerrainType',		'TERRAIN_PLAINS_HILLS'),
			('TTERRAIN_PLAINS_HILLS_IMPROVEMENT_MOUND',	'ImprovementType',	'IMPROVEMENT_MOUND'),
			('TERRAIN_GRASS_IMPROVEMENT_MOUND',			'TerrainType',		'TERRAIN_GRASS'),
			('TERRAIN_GRASS_IMPROVEMENT_MOUND',			'ImprovementType',	'IMPROVEMENT_MOUND'),
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_MOUND',	'TerrainType',		'TERRAIN_GRASS_HILLS'),
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_MOUND',	'ImprovementType',	'IMPROVEMENT_MOUND');


DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_BATEY' and TerrainType = 'TERRAIN_PLAINS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_BATEY' and TerrainType = 'TERRAIN_PLAINS_HILLS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_BATEY' and TerrainType = 'TERRAIN_GRASS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_BATEY' and TerrainType = 'TERRAIN_GRASS_HILLS');

INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_PLAINS_IMPROVEMENT_BATEY'),
			('TRAIT_LEADER_MAJOR_CIV',	'TTERRAIN_PLAINS_HILLS_IMPROVEMENT_BATEY'),
			('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_GRASS_IMPROVEMENT_BATEY'),
			('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_GRASS_HILLS_IMPROVEMENT_BATEY');

INSERT INTO	Modifiers	
			(ModifierId,								ModifierType,												SubjectRequirementSetId)
VALUES		('TERRAIN_PLAINS_IMPROVEMENT_BATEY',		'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TTERRAIN_PLAINS_HILLS_IMPROVEMENT_BATEY',	'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TERRAIN_GRASS_IMPROVEMENT_BATEY',			'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_BATEY',	'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI');

INSERT INTO	ModifierArguments
			(ModifierId,								Name,				Value)
VALUES		('TERRAIN_PLAINS_IMPROVEMENT_BATEY',		'TerrainType',		'TERRAIN_PLAINS'),
			('TERRAIN_PLAINS_IMPROVEMENT_BATEY',		'ImprovementType',	'IMPROVEMENT_BATEY'),
			('TTERRAIN_PLAINS_HILLS_IMPROVEMENT_BATEY',	'TerrainType',		'TERRAIN_PLAINS_HILLS'),
			('TTERRAIN_PLAINS_HILLS_IMPROVEMENT_BATEY',	'ImprovementType',	'IMPROVEMENT_BATEY'),
			('TERRAIN_GRASS_IMPROVEMENT_BATEY',			'TerrainType',		'TERRAIN_GRASS'),
			('TERRAIN_GRASS_IMPROVEMENT_BATEY',			'ImprovementType',	'IMPROVEMENT_BATEY'),
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_BATEY',	'TerrainType',		'TERRAIN_GRASS_HILLS'),
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_BATEY',	'ImprovementType',	'IMPROVEMENT_BATEY');


DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_MAHAVIHARA' and TerrainType = 'TERRAIN_PLAINS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_MAHAVIHARA' and TerrainType = 'TERRAIN_PLAINS_HILLS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_MAHAVIHARA' and TerrainType = 'TERRAIN_GRASS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_MAHAVIHARA' and TerrainType = 'TERRAIN_GRASS_HILLS');

INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_PLAINS_IMPROVEMENT_MAHAVIHARA'),
			('TRAIT_LEADER_MAJOR_CIV',	'TTERRAIN_PLAINS_HILLS_IMPROVEMENT_MAHAVIHARA'),
			('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_GRASS_IMPROVEMENT_MAHAVIHARA'),
			('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_GRASS_HILLS_IMPROVEMENT_MAHAVIHARA');

INSERT INTO	Modifiers	
			(ModifierId,								ModifierType,												SubjectRequirementSetId)
VALUES		('TERRAIN_PLAINS_IMPROVEMENT_MAHAVIHARA',			'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TTERRAIN_PLAINS_HILLS_IMPROVEMENT_MAHAVIHARA',	'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TERRAIN_GRASS_IMPROVEMENT_MAHAVIHARA',			'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_MAHAVIHARA',		'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI');

INSERT INTO	ModifierArguments
			(ModifierId,								Name,				Value)
VALUES		('TERRAIN_PLAINS_IMPROVEMENT_MAHAVIHARA',			'TerrainType',		'TERRAIN_PLAINS'),
			('TERRAIN_PLAINS_IMPROVEMENT_MAHAVIHARA',			'ImprovementType',	'IMPROVEMENT_MAHAVIHARA'),
			('TTERRAIN_PLAINS_HILLS_IMPROVEMENT_MAHAVIHARA',	'TerrainType',		'TERRAIN_PLAINS_HILLS'),
			('TTERRAIN_PLAINS_HILLS_IMPROVEMENT_MAHAVIHARA',	'ImprovementType',	'IMPROVEMENT_MAHAVIHARA'),
			('TERRAIN_GRASS_IMPROVEMENT_MAHAVIHARA',			'TerrainType',		'TERRAIN_GRASS'),
			('TERRAIN_GRASS_IMPROVEMENT_MAHAVIHARA',			'ImprovementType',	'IMPROVEMENT_MAHAVIHARA'),
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_MAHAVIHARA',		'TerrainType',		'TERRAIN_GRASS_HILLS'),
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_MAHAVIHARA',		'ImprovementType',	'IMPROVEMENT_MAHAVIHARA');
			
			
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_TRADING_DOME' and TerrainType = 'TERRAIN_PLAINS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_TRADING_DOME' and TerrainType = 'TERRAIN_PLAINS_HILLS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_TRADING_DOME' and TerrainType = 'TERRAIN_GRASS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_TRADING_DOME' and TerrainType = 'TERRAIN_GRASS_HILLS');

INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_PLAINS_IMPROVEMENT_TRADING_DOME'),
			('TRAIT_LEADER_MAJOR_CIV',	'TTERRAIN_PLAINS_HILLS_IMPROVEMENT_TRADING_DOME'),
			('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_GRASS_IMPROVEMENT_TRADING_DOME'),
			('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_GRASS_HILLS_IMPROVEMENT_TRADING_DOME');

INSERT INTO	Modifiers	
			(ModifierId,								ModifierType,												SubjectRequirementSetId)
VALUES		('TERRAIN_PLAINS_IMPROVEMENT_TRADING_DOME',			'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TTERRAIN_PLAINS_HILLS_IMPROVEMENT_TRADING_DOME',	'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TERRAIN_GRASS_IMPROVEMENT_TRADING_DOME',			'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_TRADING_DOME',	'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI');

INSERT INTO	ModifierArguments
			(ModifierId,								Name,				Value)
VALUES		('TERRAIN_PLAINS_IMPROVEMENT_TRADING_DOME',			'TerrainType',		'TERRAIN_PLAINS'),
			('TERRAIN_PLAINS_IMPROVEMENT_TRADING_DOME',			'ImprovementType',	'IMPROVEMENT_TRADING_DOME'),
			('TTERRAIN_PLAINS_HILLS_IMPROVEMENT_TRADING_DOME',	'TerrainType',		'TERRAIN_PLAINS_HILLS'),
			('TTERRAIN_PLAINS_HILLS_IMPROVEMENT_TRADING_DOME',	'ImprovementType',	'IMPROVEMENT_TRADING_DOME'),
			('TERRAIN_GRASS_IMPROVEMENT_TRADING_DOME',			'TerrainType',		'TERRAIN_GRASS'),
			('TERRAIN_GRASS_IMPROVEMENT_TRADING_DOME',			'ImprovementType',	'IMPROVEMENT_TRADING_DOME'),
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_TRADING_DOME',	'TerrainType',		'TERRAIN_GRASS_HILLS'),
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_TRADING_DOME',	'ImprovementType',	'IMPROVEMENT_TRADING_DOME');

--------------------------------------------------------------------------------------------------------------------------
-- AI는 사치자원이 최대 6도시까지 쾌적도를 제공
--------------------------------------------------------------------------------------------------------------------------

INSERT INTO TraitModifiers 
		(TraitType, ModifierId)
VALUES
		('TRAIT_LEADER_MAJOR_CIV', 'AI_BONUS_LUXURY_EXTRA_AMENITIES');

INSERT INTO Modifiers
		(ModifierId, ModifierType, SubjectRequirementSetId)
VALUES
		('AI_BONUS_LUXURY_EXTRA_AMENITIES', 'MODIFIER_PLAYER_OWNED_LUXURY_EXTRA_AMENITIES','AI_BONUS_LUXURY_EXTRA_AMENITIES_REQUIREMENT');

INSERT INTO ModifierArguments
		(ModifierId, Name, Value)
VALUES
		('AI_BONUS_LUXURY_EXTRA_AMENITIES', 'Amount', 2);
		

INSERT INTO RequirementSets 
		(RequirementSetId, RequirementSetType)
VALUES
		('AI_BONUS_LUXURY_EXTRA_AMENITIES_REQUIREMENT', 'REQUIREMENTSET_TEST_ALL');

INSERT INTO RequirementSetRequirements 
		(RequirementSetId, RequirementId)
VALUES
		('AI_BONUS_LUXURY_EXTRA_AMENITIES_REQUIREMENT', 'REQUIRES_PLAYER_IS_AI');


--------------------------------------------------------------------------------------------------------------------------
-- AI는 정복을 했고, 총독이 없는 도시에 턴 충성도+8 을 획득 (도시 터뜨리는거 예방)
--------------------------------------------------------------------------------------------------------------------------

INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'AI_CAPTURED_CITY_GET_LOYALTY');

INSERT INTO	Modifiers	
			(ModifierId,						ModifierType,										SubjectRequirementSetId)
VALUES		('AI_CAPTURED_CITY_GET_LOYALTY',	'MODIFIER_PLAYER_CITIES_ADJUST_IDENTITY_PER_TURN', 	'AI_CITY_NOT_FOUNDED_NOT_GOVERNOR');

INSERT INTO	ModifierArguments	
			(ModifierId,						Name,			Value)
VALUES		('AI_CAPTURED_CITY_GET_LOYALTY',	'Amount',		8);

INSERT INTO RequirementSets 
		(RequirementSetId,					 RequirementSetType)
VALUES
		('AI_CITY_NOT_FOUNDED_NOT_GOVERNOR', 'REQUIREMENTSET_TEST_ALL');

INSERT INTO RequirementSetRequirements 
		(RequirementSetId, RequirementId)
VALUES
		('AI_CITY_NOT_FOUNDED_NOT_GOVERNOR', 'REQUIRES_CITY_WAS_NOT_FOUNDED'),
		('AI_CITY_NOT_FOUNDED_NOT_GOVERNOR', 'REQUIRES_NOT_CITY_HAS_GOV'),
		('AI_CITY_NOT_FOUNDED_NOT_GOVERNOR', 'REQUIRES_PLAYER_IS_AI');


--------------------------------------------------------------------------------------------------------------------------
-- AI는 미래기술 연구로 알루미늄을 획득 (우주프로젝트 가속 멈추는 것 예방)
--------------------------------------------------------------------------------------------------------------------------


INSERT INTO	TraitModifiers	
			(TraitType,						ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',		'AI_GET_ALUMINUM_RESOURCE_FUTURE');

INSERT INTO Modifiers	
		(ModifierId, ModifierType, SubjectRequirementSetId)
VALUES	('AI_GET_ALUMINUM_RESOURCE_FUTURE',	'MODIFIER_PLAYER_ADJUST_FREE_RESOURCE_IMPORT_EXTRACTION', 	'PLAYER_IS_AI_AND_GET_FUTURE_TECH');

INSERT INTO ModifierArguments
		(ModifierId, Name, Value)
VALUES
		('AI_GET_ALUMINUM_RESOURCE_FUTURE',	'ResourceType',	'RESOURCE_ALUMINUM'),
		('AI_GET_ALUMINUM_RESOURCE_FUTURE',	'Amount',		20);

INSERT INTO RequirementSets 
		(RequirementSetId, RequirementSetType)
VALUES
		('PLAYER_IS_AI_AND_GET_FUTURE_TECH', 'REQUIREMENTSET_TEST_ALL');

INSERT INTO RequirementSetRequirements 
		(RequirementSetId, RequirementId)
VALUES
		('PLAYER_IS_AI_AND_GET_FUTURE_TECH', 'REQUIRES_AI_GET_TECH_FUTURE_TECH'),
		('PLAYER_IS_AI_AND_GET_FUTURE_TECH', 'REQUIRES_PLAYER_IS_AI');
		
INSERT INTO Requirements
		(RequirementId, RequirementType)
VALUES
		('REQUIRES_AI_GET_TECH_FUTURE_TECH', 'REQUIREMENT_PLAYER_HAS_TECHNOLOGY');

INSERT OR IGNORE INTO RequirementArguments
		(RequirementId,	Name, Value)
VALUES
		('REQUIRES_AI_GET_TECH_FUTURE_TECH','TechnologyType', 'TECH_FUTURE_TECH');





---------------------------------------------------------------------
-- 구호파견에 너무 적극적인 점을 해결
-- Expansion2_AI에서 아젠다에 따라 세계의회 선호도 조정 가능 
-- WC_EMERGENCY_MILITARY_AID_REQUEST 참여 선호도 감소 (공격 당한놈 지원)
-- WC_EMERGENCY_REQUEST_AID 참여 선호도 감소 (재해지원)
-- WC_EMERGENCY_CITY_STATE 참여 선호도 증가 (도시국가 해방)
-- WC_EMERGENCY_MILITARY 참여 선호도 증가 (반동탁연맹)
---------------------------------------------------------------------

INSERT INTO	AiListTypes	
			(ListType)
VALUES		('Dootoon_Ai_Hate_Send_Aid'),
			('Dootoon_Ai_Hate_Send_Military_Aid'),
			('Dootoon_Ai_Love_City_State_Emergency'),
			('Dootoon_Ai_Love_Military_Emergency');

INSERT INTO	AiFavoredItems	
			(ListType,									Item,									Favored)
VALUES		('Dootoon_Ai_Hate_Send_Aid',				'WC_EMERGENCY_REQUEST_AID',				0),
			('Dootoon_Ai_Hate_Send_Military_Aid',		'WC_EMERGENCY_MILITARY_AID_REQUEST',	0),
			('Dootoon_Ai_Love_City_State_Emergency',	'WC_EMERGENCY_CITY_STATE',				1),
			('Dootoon_Ai_Love_Military_Emergency',		'WC_EMERGENCY_MILITARY',				1);

INSERT INTO	AiLists	
			(ListType,								AgendaType,									System)
VALUES		('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_PREFER_SAME_GOVERNMENT',		'Discussions'),
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_PREFER_INCOME',				'Discussions'),
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_PARANOID',					'Discussions'),
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_PREFER_NUKES',				'Discussions'),
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_PREFER_AIRPOWER',				'Discussions'),
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_IGNORE_WARMONGERING',			'Discussions'),
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_PREFER_STANDING_ARMY',		'Discussions'),
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_ENJOYS_WAR',					'Discussions'),
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_BACKSTAB_AVERSE',				'Discussions'), -- 토미리스
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_BIG_STICK_POLICY',			'Discussions'), -- 의용기병대 미국
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_WITH_SHIELD',					'Discussions'), -- 고르고
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_HORSE_LORD',					'Discussions'), -- 징기스칸
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_SPIRIT_OF_TUCAPEL',			'Discussions'), -- 라우타로
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_LAWGIVER',					'Discussions'), -- 술레이만 (기본)
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_RAVEN_BANNER',				'Discussions'), -- 마티아스
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_SULTAN',						'Discussions'), -- 살라딘 (페르소나)
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_CITY_PLANNER',				'Discussions'), -- 아마니토레
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_TRIEU_DEFENDER',				'Discussions'), -- 자오부인
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_SIMON_BOLIVAR',				'Discussions'), -- 볼리바르
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_BASIL_ZEALOT',				'Discussions'), -- 바실리우스
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_AMBIORIX_ARMY',				'Discussions'), -- 암비오릭스
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_HAMMURABI_DISTRICTS',			'Discussions'), -- 함무라비
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_BLACK_QUEEN',					'Discussions'), -- 카트린 (기본)
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_IRON_CROWN',					'Discussions'), -- 프리드리히
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_LAST_VIKING_KING',			'Discussions'), -- 하랄드
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_TLATOANI',					'Discussions'), -- 몬테수마
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_HORN_CHEST_LOINS',			'Discussions'), -- 샤카
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_DECOLONIZATION',				'Discussions'), -- 은징가
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_WESTERNIZER',					'Discussions'), -- 표트르
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_END_TO_SUFFERING',			'Discussions'), -- 자야바르만
			
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_BUSHIDO',						'Discussions'), -- 호조 도키무네
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_COUNTER_REFORMER',			'Discussions'), -- 필립2세
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_DELIAN_LEAGUE',				'Discussions'), -- 페리클래스
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_OPTIMUS_PRINCEPS',			'Discussions'), -- 트라야누스
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_SUN_NEVER_SETS',				'Discussions'), -- 빅토리아
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_MAURYA_EMPIRE',				'Discussions'), -- 찬드라굽타
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_PATRON_OF_ARTS',				'Discussions'), -- 크리스티나
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_PERPETUALLY_ON_GUARD',		'Discussions'), -- 존커틴
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_SAKOKU',						'Discussions'), -- 도쿠가와
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_YINDING',						'Discussions'), -- 영락제
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_SHORT_LIFE_GLORY',			'Discussions'), -- 알렉산더
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_GALLIC_WARS',					'Discussions'), -- 카이사르
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_LADY_SIX_SKY',				'Discussions'), -- 여섯하늘여왕
			('Dootoon_Ai_Hate_Send_Aid',			'TRAIT_AGENDA_ETHIOPIAN_HIGHLANDS',			'Discussions'), -- 메넬리크
			
			
		
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_PREFER_SAME_GOVERNMENT',		'Discussions'),
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_PREFER_INCOME',				'Discussions'),
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_PARANOID',					'Discussions'),
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_PREFER_NUKES',				'Discussions'),
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_PREFER_AIRPOWER',				'Discussions'),
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_IGNORE_WARMONGERING',			'Discussions'),
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_PREFER_STANDING_ARMY',		'Discussions'),
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_ENJOYS_WAR',					'Discussions'),
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_BACKSTAB_AVERSE',				'Discussions'),
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_BIG_STICK_POLICY',			'Discussions'),
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_WITH_SHIELD',					'Discussions'),
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_HORSE_LORD',					'Discussions'),
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_SPIRIT_OF_TUCAPEL',			'Discussions'),
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_LAWGIVER',					'Discussions'),
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_RAVEN_BANNER',				'Discussions'),
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_SULTAN',						'Discussions'),
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_CITY_PLANNER',				'Discussions'),
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_TRIEU_DEFENDER',				'Discussions'),
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_SIMON_BOLIVAR',				'Discussions'),
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_BASIL_ZEALOT',				'Discussions'),
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_AMBIORIX_ARMY',				'Discussions'),
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_HAMMURABI_DISTRICTS',			'Discussions'),
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_BLACK_QUEEN',					'Discussions'),
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_IRON_CROWN',					'Discussions'),
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_LAST_VIKING_KING',			'Discussions'),
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_TLATOANI',					'Discussions'),
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_HORN_CHEST_LOINS',			'Discussions'),
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_DECOLONIZATION',				'Discussions'),
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_WESTERNIZER',					'Discussions'),
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_END_TO_SUFFERING',			'Discussions'),
			
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_BUSHIDO',						'Discussions'), -- 호조 도키무네
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_COUNTER_REFORMER',			'Discussions'), -- 필립2세
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_DELIAN_LEAGUE',				'Discussions'), -- 페리클래스
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_OPTIMUS_PRINCEPS',			'Discussions'), -- 트라야누스
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_SUN_NEVER_SETS',				'Discussions'), -- 빅토리아
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_MAURYA_EMPIRE',				'Discussions'), -- 찬드라굽타
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_PATRON_OF_ARTS',				'Discussions'), -- 크리스티나
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_PERPETUALLY_ON_GUARD',		'Discussions'), -- 존커틴
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_SAKOKU',						'Discussions'), -- 도쿠가와
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_YINDING',						'Discussions'), -- 영락제
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_SHORT_LIFE_GLORY',			'Discussions'), -- 알렉산더
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_GALLIC_WARS',					'Discussions'), -- 카이사르
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_LADY_SIX_SKY',				'Discussions'), -- 여섯하늘여왕
			('Dootoon_Ai_Hate_Send_Military_Aid',	'TRAIT_AGENDA_ETHIOPIAN_HIGHLANDS',			'Discussions'), -- 메넬리크
			
			
			
			('Dootoon_Ai_Love_City_State_Emergency','TRAIT_AGENDA_PREFER_SAME_GOVERNMENT',		'Discussions'),
			('Dootoon_Ai_Love_City_State_Emergency','TRAIT_AGENDA_PARANOID',					'Discussions'),
			('Dootoon_Ai_Love_City_State_Emergency','TRAIT_AGENDA_CITY_STATE_ALLY',				'Discussions'),
			('Dootoon_Ai_Love_City_State_Emergency','TRAIT_AGENDA_PREFER_CITY_STATE_PROTECTOR',	'Discussions'),
			('Dootoon_Ai_Love_City_State_Emergency','TRAIT_AGENDA_IGNORE_WARMONGERING',			'Discussions'),
			('Dootoon_Ai_Love_City_State_Emergency','TRAIT_AGENDA_PREFER_STANDING_ARMY',		'Discussions'),
			('Dootoon_Ai_Love_City_State_Emergency','TRAIT_AGENDA_ENJOYS_WAR',					'Discussions'),
			
			
			('Dootoon_Ai_Love_Military_Emergency',	'TRAIT_AGENDA_PREFER_SAME_GOVERNMENT',		'Discussions'),
			('Dootoon_Ai_Love_Military_Emergency',	'TRAIT_AGENDA_PARANOID',					'Discussions'),
			('Dootoon_Ai_Love_Military_Emergency',	'TRAIT_AGENDA_CITY_STATE_ALLY',				'Discussions'),
			('Dootoon_Ai_Love_Military_Emergency',	'TRAIT_AGENDA_PREFER_CITY_STATE_PROTECTOR',	'Discussions'),
			('Dootoon_Ai_Love_Military_Emergency',	'TRAIT_AGENDA_IGNORE_WARMONGERING',			'Discussions'),
			('Dootoon_Ai_Love_Military_Emergency',	'TRAIT_AGENDA_PREFER_STANDING_ARMY',		'Discussions'),
			('Dootoon_Ai_Love_Military_Emergency',	'TRAIT_AGENDA_ENJOYS_WAR',					'Discussions');




---------------------------------------------------------------------
-- AI의 불가사의 선호도 삭제 - 음벰바아 은징가가 스톤헨지를 짓는 문제 있을 수 도 있음
---------------------------------------------------------------------

DELETE FROM AiFavoredItems	WHERE ListType = 'BarbarossaWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'CatherineWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'GandhiWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'GorgoWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'HaraldWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'HoJoWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'MvembaWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'PedroWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'PericlesWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'PeterWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'PhilipWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'QinWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'RooseveltWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'SaladinWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'TrajanWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'VictoriaWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'ChandraguptaWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'ShakaWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'WilhelminaWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'RobertWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'TamarWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'PoundmakerWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'SeondeokWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'DidoWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'EleanorWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'KristinaWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'LaurierWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'MansaMusaWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'MatthiasWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'PachacutiWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'CurtinWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'MontezumaWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'LincolnWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'NzingaWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'SaladinAltWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'TokugawaWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'NaderWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'SuliemanAltWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'CaesarWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'GitarjaWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'JayavarmanWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'AlexanderWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'CyrusWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'JadwigaWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'QinAltWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'YongleWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'WuZetianWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'CleopatraAltWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'RamsesWonders';
DELETE FROM AiFavoredItems	WHERE ListType = 'KeitaWonders';



--------------------------------------------------------------------------------------------------------------------------
-- AI가 도시국가를 공격하는 빈도가 감소 -> 진짜 많이 감소한다. 특정 문명에만 넣어주자
-- 1. 도시국가, 사절 보너스가 많은 문명
-- 2. 문명 자체가 강한 문명 (약한놈이 도국 건드리면 명분삼아서 죽이라고) 
--------------------------------------------------------------------------------------------------------------------------


INSERT INTO	AiLists	
			(ListType,								AgendaType,									System)
VALUES		('CityStateAllyNoWarPreference',		'TRAIT_AGENDA_PREFER_CULTURE',				'DiplomaticActions'),
			('CityStateAllyNoWarPreference',		'TRAIT_AGENDA_PREFER_HAPPINESS',			'DiplomaticActions'),
			('CityStateAllyNoWarPreference',		'TRAIT_AGENDA_PREFER_ENVIRONMENT',			'DiplomaticActions'),
			('CityStateAllyNoWarPreference',		'TRAIT_AGENDA_WONDER_ADVOCATE',				'DiplomaticActions'),
			('CityStateAllyNoWarPreference',		'TRAIT_AGENDA_PREFER_CLEAR_BANDIT_CAMPS',	'DiplomaticActions'),
			
			('CityStateAllyNoWarPreference',		'AGENDA_BIG_STICK_POLICY',				'DiplomaticActions'),
			('CityStateAllyNoWarPreference',		'AGENDA_DELIAN_LEAGUE',					'DiplomaticActions'),
			('CityStateAllyNoWarPreference',		'AGENDA_OPTIMUS_PRINCEPS',				'DiplomaticActions'),
			('CityStateAllyNoWarPreference',		'AGENDA_WESTERNIZER',					'DiplomaticActions'),
			('CityStateAllyNoWarPreference',		'AGENDA_WITH_YOUR_SHIELD_OR_ON_IT',		'DiplomaticActions'),
			('CityStateAllyNoWarPreference',		'AGENDA_HORN_CHEST_LOINS',				'DiplomaticActions'),
			('CityStateAllyNoWarPreference',		'AGENDA_HORSE_LORD',					'DiplomaticActions'),
			('CityStateAllyNoWarPreference',		'AGENDA_MAURYA_EMPIRE',					'DiplomaticActions'),
			('CityStateAllyNoWarPreference',		'AGENDA_SPIRIT_OF_TUCAPEL',				'DiplomaticActions'),
			('CityStateAllyNoWarPreference',		'AGENDA_LAWGIVER',						'DiplomaticActions'),
			('CityStateAllyNoWarPreference',		'AGENDA_RAVEN_BANNER',					'DiplomaticActions'),
			('CityStateAllyNoWarPreference',		'AGENDA_PERPETUALLY_ON_GUARD',			'DiplomaticActions'),
			('CityStateAllyNoWarPreference',		'AGENDA_PRESERVER_OF_THE_UNION',		'DiplomaticActions'),
			('CityStateAllyNoWarPreference',		'AGENDA_SULTAN',						'DiplomaticActions'),
			('CityStateAllyNoWarPreference',		'AGENDA_DECOLONIZATION',				'DiplomaticActions'),
			('CityStateAllyNoWarPreference',		'AGENDA_YINDING',						'DiplomaticActions'),
			('CityStateAllyNoWarPreference',		'AGENDA_JOAO_EXPLORER',					'DiplomaticActions'),
			('CityStateAllyNoWarPreference',		'AGENDA_END_TO_SUFFERING',				'DiplomaticActions'),
			('CityStateAllyNoWarPreference',		'AGENDA_SIMON_BOLIVAR',					'DiplomaticActions'),
			('CityStateAllyNoWarPreference',		'AGENDA_ETHIOPIAN_HIGHLANDS',			'DiplomaticActions'),
			('CityStateAllyNoWarPreference',		'AGENDA_BASIL_ZEALOT',					'DiplomaticActions'),
			('CityStateAllyNoWarPreference',		'AGENDA_AMBIORIX_ARMY',					'DiplomaticActions'),
			('CityStateAllyNoWarPreference',		'AGENDA_HAMMURABI_DISTRICTS',			'DiplomaticActions'),

			('CityStateAllyNoWarPreference',		'TRAIT_AGENDA_BIG_STICK_POLICY',		'DiplomaticActions'), -- 의용기병대 미국
			('CityStateAllyNoWarPreference',		'TRAIT_AGENDA_WITH_SHIELD',				'DiplomaticActions'), -- 고르고
			('CityStateAllyNoWarPreference',		'TRAIT_AGENDA_DELIAN_LEAGUE',			'DiplomaticActions'), -- 페리클래스
			('CityStateAllyNoWarPreference',		'TRAIT_AGENDA_RAVEN_BANNER',			'DiplomaticActions'), -- 마티아스

			('CityStateAllyNoWarPreference',		'TRAIT_AGENDA_BACKSTAB_AVERSE',			'DiplomaticActions'), -- 토미리스
			('CityStateAllyNoWarPreference',		'TRAIT_AGENDA_HORSE_LORD',				'DiplomaticActions'), -- 징기스칸
			('CityStateAllyNoWarPreference',		'TRAIT_AGENDA_SPIRIT_OF_TUCAPEL',		'DiplomaticActions'), -- 라우타로
			('CityStateAllyNoWarPreference',		'TRAIT_AGENDA_SULTAN',					'DiplomaticActions'), -- 살라딘 (페르소나)
			('CityStateAllyNoWarPreference',		'TRAIT_AGENDA_CITY_PLANNER',			'DiplomaticActions'), -- 아마니토레
			('CityStateAllyNoWarPreference',		'TRAIT_AGENDA_TRIEU_DEFENDER',			'DiplomaticActions'), -- 자오부인
			('CityStateAllyNoWarPreference',		'TRAIT_AGENDA_BASIL_ZEALOT',			'DiplomaticActions'), -- 바실리우스
			('CityStateAllyNoWarPreference',		'TRAIT_AGENDA_HAMMURABI_DISTRICTS',		'DiplomaticActions'), -- 함무라비
			('CityStateAllyNoWarPreference',		'TRAIT_AGENDA_BLACK_QUEEN',				'DiplomaticActions'), -- 카트린 (기본)
			('CityStateAllyNoWarPreference',		'TRAIT_AGENDA_IRON_CROWN',				'DiplomaticActions'), -- 프리드리히
			('CityStateAllyNoWarPreference',		'TRAIT_AGENDA_DECOLONIZATION',			'DiplomaticActions'), -- 은징가
			('CityStateAllyNoWarPreference',		'TRAIT_AGENDA_WESTERNIZER',				'DiplomaticActions'), -- 표트르
			('CityStateAllyNoWarPreference',		'TRAIT_AGENDA_END_TO_SUFFERING',		'DiplomaticActions'), -- 자야바르만
			('CityStateAllyNoWarPreference',		'TRAIT_AGENDA_COUNTER_REFORMER',		'DiplomaticActions'), -- 필립2세
			('CityStateAllyNoWarPreference',		'TRAIT_AGENDA_PATRON_OF_ARTS',			'DiplomaticActions'), -- 크리스티나
			('CityStateAllyNoWarPreference',		'TRAIT_AGENDA_PERPETUALLY_ON_GUARD',	'DiplomaticActions'), -- 존커틴
			('CityStateAllyNoWarPreference',		'TRAIT_AGENDA_YINDING',					'DiplomaticActions'), -- 영락제
			
			('CityStateAllyNoWarPreference',		'TRAIT_AGENDA_ENTHUSIASTIC_DISCIPLE',	'DiplomaticActions'), -- 음벰바
			('CityStateAllyNoWarPreference',		'TRAIT_AGENDA_GREAT_PERSON_OBSESSED',	'DiplomaticActions'), -- 페드로
			('CityStateAllyNoWarPreference',		'TRAIT_AGENDA_PEACEKEEPER',				'DiplomaticActions'), -- 간디
			('CityStateAllyNoWarPreference',		'TRAIT_AGENDA_QUEEN_OF_NILE',			'DiplomaticActions'), -- 클레오 (기본)
			('CityStateAllyNoWarPreference',		'TRAIT_AGENDA_IRON_CONFEDERACY',		'DiplomaticActions'), -- 파운드메이커
			('CityStateAllyNoWarPreference',		'TRAIT_AGENDA_SAKOKU',					'DiplomaticActions'), -- 도쿠가와
			('CityStateAllyNoWarPreference',		'TRAIT_AGENDA_KUBLAI_PAX',				'DiplomaticActions'); -- 쿠빌라이
			
			
			

--------------------------------------------------------------------------------------------------------------------------
-- AI의 주택가, 보존 선호도 감소 + 콩고
--------------------------------------------------------------------------------------------------------------------------

INSERT INTO	AiListTypes	
			(ListType)
VALUES		('DtAiHateNeighborhood'),
			('DtAiHatePreserve'),
			('DtAiHateMbanza');

INSERT INTO	AiLists	
			(ListType,					LeaderType,						System)
VALUES		('DtAiHateNeighborhood',	'TRAIT_LEADER_MAJOR_CIV',		'Districts'),
			('DtAiHatePreserve',		'TRAIT_LEADER_MAJOR_CIV',		'Districts'),
			('DtAiHateMbanza',			'LEADER_MVEMBA',				'Districts'),
			('DtAiHateMbanza',			'LEADER_NZINGA_MBANDE',			'Districts');

INSERT INTO	AiFavoredItems	
			(ListType,					Item,							Favored)
VALUES		('DtAiHateNeighborhood',	'DISTRICT_NEIGHBORHOOD',		0),
			('DtAiHatePreserve',		'DISTRICT_PRESERVE',			0),
			('DtAiHateMbanza',			'DISTRICT_MBANZA',				0);



--------------------------------------------------------------------------------------------------------------------------
-- 문명별로 AI가 우선시 하는 특수지구가 추가 됨 (특히 고유특수지구)
--------------------------------------------------------------------------------------------------------------------------

INSERT INTO AiFavoredItems
			(ListType, Item, Favored)
VALUES
('ClassicalDistricts','DISTRICT_ACROPOLIS', 1),
('ClassicalDistricts','DISTRICT_LAVRA', 1),
('ClassicalDistricts','DISTRICT_BATH', 1),
('ClassicalDistricts','DISTRICT_ROYAL_NAVY_DOCKYARD', 1),
('ClassicalDistricts','DISTRICT_IKANDA', 1),
('ClassicalDistricts','DISTRICT_COTHON', 1),
('ClassicalDistricts','DISTRICT_THANH', 1),

('MedievalDistricts','DISTRICT_ACROPOLIS', 1),
('MedievalDistricts','DISTRICT_HANSA', 1),
('MedievalDistricts','DISTRICT_BATH', 1),
('MedievalDistricts','DISTRICT_ROYAL_NAVY_DOCKYARD', 1),
('MedievalDistricts','DISTRICT_COTHON', 1),
('MedievalDistricts','DISTRICT_OBSERVATORY', 1),
('MedievalDistricts','DISTRICT_OPPIDUM', 1),
('MedievalDistricts','DISTRICT_THANH', 1),

('RenaissanceDistricts','DISTRICT_ACROPOLIS', 1),
('RenaissanceDistricts','DISTRICT_HANSA', 1),
('RenaissanceDistricts','DISTRICT_BATH', 1),
('RenaissanceDistricts','DISTRICT_ROYAL_NAVY_DOCKYARD', 1),
('RenaissanceDistricts','DISTRICT_COTHON', 1),
('RenaissanceDistricts','DISTRICT_OBSERVATORY', 1),
('RenaissanceDistricts','DISTRICT_OPPIDUM', 1),
('RenaissanceDistricts','DISTRICT_THANH', 1),

('IndustrialDistricts','DISTRICT_ACROPOLIS', 1),
('IndustrialDistricts','DISTRICT_HANSA', 1),
('IndustrialDistricts','DISTRICT_BATH', 1),
('IndustrialDistricts','DISTRICT_ROYAL_NAVY_DOCKYARD', 1),
('IndustrialDistricts','DISTRICT_COTHON', 1),
('IndustrialDistricts','DISTRICT_OBSERVATORY', 1),
('IndustrialDistricts','DISTRICT_OPPIDUM', 1),
('IndustrialDistricts','DISTRICT_THANH', 1),

('ModernDistricts','DISTRICT_ACROPOLIS', 1),
('ModernDistricts','DISTRICT_HANSA', 1),
('ModernDistricts','DISTRICT_BATH', 1),
('ModernDistricts','DISTRICT_ROYAL_NAVY_DOCKYARD', 1),
('ModernDistricts','DISTRICT_COTHON', 1),
('ModernDistricts','DISTRICT_OBSERVATORY', 1),
('ModernDistricts','DISTRICT_OPPIDUM', 1),
('ModernDistricts','DISTRICT_THANH', 1);



--------------------------------------------------------------------------------------------------------------------------
-- AI는 건설자가 우호적 영토에서 이동력+1 획득
--------------------------------------------------------------------------------------------------------------------------

INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'AI_BUILDER_MOVEMENT');

INSERT INTO	Modifiers	
			(ModifierId,			ModifierType,														SubjectRequirementSetId)
VALUES		('AI_BUILDER_MOVEMENT',	'MODIFIER_PLAYER_UNITS_ADJUST_FRIENDLY_TERRITORY_START_MOVEMENT',	'UNIT_IS_AI_BUILDER');

INSERT INTO	ModifierArguments	
			(ModifierId,				Name,			Value)
VALUES		
			('AI_BUILDER_MOVEMENT',		'Amount',		1);


INSERT INTO RequirementSets
		(RequirementSetId, RequirementSetType)
VALUES
		('UNIT_IS_AI_BUILDER', 'REQUIREMENTSET_TEST_ALL');
		
INSERT INTO RequirementSetRequirements 
		(RequirementSetId, RequirementId)
VALUES
		('UNIT_IS_AI_BUILDER', 'REQUIRES_PLAYER_IS_AI'),
		('UNIT_IS_AI_BUILDER', 'REQUIREMENT_UNIT_IS_BUILDER');


--------------------------------------------------------------------------------------------------------------------------
-- 합성물로 화학을 획득 (나노기술까지 하단만 뚫는 병신Ai를 보정하기 위함, 유레카도 고려한 보정이라서 바빌론 이슈없음)
--------------------------------------------------------------------------------------------------------------------------			

INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'AI_GET_TECH_CHEMISTRY');

INSERT INTO	Modifiers	
			(ModifierId,				ModifierType, 								SubjectRequirementSetId)
VALUES		('AI_GET_TECH_CHEMISTRY',	'MODIFIER_PLAYER_GRANT_SPECIFIC_TECHNOLOGY', 'AI_GET_TECH_COMPOSITES');

INSERT INTO	ModifierArguments	
			(ModifierId,				Name,			Value)
VALUES		('AI_GET_TECH_CHEMISTRY',	'TechType',		'TECH_CHEMISTRY');


INSERT INTO RequirementSets 
		(RequirementSetId, RequirementSetType)
VALUES
		('AI_GET_TECH_COMPOSITES', 'REQUIREMENTSET_TEST_ALL');

INSERT INTO RequirementSetRequirements 
		(RequirementSetId, RequirementId)
VALUES	('AI_GET_TECH_COMPOSITES', 'REQUIRES_AI_GET_TECH_COMPOSITES'),
		('AI_GET_TECH_COMPOSITES', 'REQUIRES_PLAYER_IS_AI');
		
INSERT INTO Requirements
		(RequirementId, RequirementType)
VALUES	('REQUIRES_AI_GET_TECH_COMPOSITES', 'REQUIREMENT_PLAYER_HAS_TECHNOLOGY');

INSERT OR IGNORE INTO RequirementArguments
		(RequirementId,	Name, Value)
VALUES	('REQUIRES_AI_GET_TECH_COMPOSITES','TechnologyType', 'TECH_COMPOSITES');
		
		
--------------------------------------------------------------------------------------------------------------------------
-- 스마트소재로 나노기술을 획득 (나노기술 안뚫고 미래기술부터 하는 병신짓 방지)
--------------------------------------------------------------------------------------------------------------------------

INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'AI_GET_TECH_NANOTECHNOLOGY');

INSERT INTO	Modifiers	
			(ModifierId,					ModifierType, 								SubjectRequirementSetId)
VALUES		('AI_GET_TECH_NANOTECHNOLOGY',	'MODIFIER_PLAYER_GRANT_SPECIFIC_TECHNOLOGY', 'AI_GET_TECH_SMART_MATERIALS');

INSERT INTO	ModifierArguments	
			(ModifierId,					Name,			Value)
VALUES		('AI_GET_TECH_NANOTECHNOLOGY',	'TechType',		'TECH_NANOTECHNOLOGY');


INSERT INTO RequirementSets 
		(RequirementSetId, RequirementSetType)
VALUES
		('AI_GET_TECH_SMART_MATERIALS', 'REQUIREMENTSET_TEST_ALL');

INSERT INTO RequirementSetRequirements 
		(RequirementSetId, RequirementId)
VALUES
		('AI_GET_TECH_SMART_MATERIALS', 'REQUIRES_AI_GET_TECH_SMART_MATERIALS'),
		('AI_GET_TECH_SMART_MATERIALS', 'REQUIRES_PLAYER_IS_AI');
		
INSERT INTO Requirements
		(RequirementId, RequirementType)
VALUES
		('REQUIRES_AI_GET_TECH_SMART_MATERIALS', 'REQUIREMENT_PLAYER_HAS_TECHNOLOGY');

INSERT OR IGNORE INTO RequirementArguments
		(RequirementId,	Name, Value)
VALUES
		('REQUIRES_AI_GET_TECH_SMART_MATERIALS','TechnologyType', 'TECH_SMART_MATERIALS');


--------------------------------------------------------------------------------------------------------------------------
-- AI가 자원을 더 잘 개발하도록 유도
-- AI가 자원을 개발할 때 도시마다+0.5생산력이 늘어나는 식으로 보너스 추가 (작은 수치지만, 이것 만으로도 자원 개발을 우선시)
-- 군사공학 연구 될 때 까지 평지에 농장건설 금지 (말, 질산칼륨 위에 농장 짓는 것을 방지)
--------------------------------------------------------------------------------------------------------------------------

INSERT INTO	TraitModifiers	
			(TraitType,						ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',		'AI_GET_PRODUCTION_RESOURCES');

INSERT INTO Modifiers	
		(ModifierId, ModifierType, SubjectRequirementSetId)
VALUES	('AI_GET_PRODUCTION_RESOURCES',	'MODIFIER_PLAYER_CITIES_ADJUST_RESOURCE_YIELD_BY_COUNT', 	'PLAYER_IS_AI');

INSERT INTO ModifierArguments
		(ModifierId, Name, Value)
VALUES
		('AI_GET_PRODUCTION_RESOURCES',	'YieldType',	'YIELD_PRODUCTION'),
		('AI_GET_PRODUCTION_RESOURCES',	'Amount',		0.5);



DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_FARM' and TerrainType = 'TERRAIN_PLAINS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_FARM' and TerrainType = 'TERRAIN_GRASS');

INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_PLAINS_IMPROVEMENT_FARM'),
			('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_GRASS_IMPROVEMENT_FARM');

INSERT INTO	Modifiers	
			(ModifierId,						ModifierType,												SubjectRequirementSetId)
VALUES		('TERRAIN_PLAINS_IMPROVEMENT_FARM',	'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TERRAIN_GRASS_IMPROVEMENT_FARM',	'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI');

INSERT INTO	ModifierArguments
			(ModifierId,								Name,				Value)
VALUES		('TERRAIN_PLAINS_IMPROVEMENT_FARM',	'TerrainType',		'TERRAIN_PLAINS'),
			('TERRAIN_PLAINS_IMPROVEMENT_FARM',	'ImprovementType',	'IMPROVEMENT_FARM'),
			
			('TERRAIN_GRASS_IMPROVEMENT_FARM',	'TerrainType',		'TERRAIN_GRASS'),
			('TERRAIN_GRASS_IMPROVEMENT_FARM',	'ImprovementType',	'IMPROVEMENT_FARM');



INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'AI_CAN_TERRAIN_PLAINS_IMPROVEMENT_FARM_TECH_MILITARY_ENGINEERING'),
			('TRAIT_LEADER_MAJOR_CIV',	'AI_CAN_TERRAIN_GRASS_IMPROVEMENT_FARM_TECH_MILITARY_ENGINEERING');

INSERT INTO	Modifiers	
			(ModifierId,															ModifierType,												SubjectRequirementSetId)
VALUES		('AI_CAN_TERRAIN_PLAINS_IMPROVEMENT_FARM_TECH_MILITARY_ENGINEERING',	'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_AI_TECH_MILITARY_ENGINEERING'),
			('AI_CAN_TERRAIN_GRASS_IMPROVEMENT_FARM_TECH_MILITARY_ENGINEERING',		'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_AI_TECH_MILITARY_ENGINEERING');

INSERT INTO	ModifierArguments
			(ModifierId,								Name,				Value)
VALUES		('AI_CAN_TERRAIN_PLAINS_IMPROVEMENT_FARM_TECH_MILITARY_ENGINEERING',	'TerrainType',		'TERRAIN_PLAINS'),
			('AI_CAN_TERRAIN_PLAINS_IMPROVEMENT_FARM_TECH_MILITARY_ENGINEERING',	'ImprovementType',	'IMPROVEMENT_FARM'),
			
			('AI_CAN_TERRAIN_GRASS_IMPROVEMENT_FARM_TECH_MILITARY_ENGINEERING',	'TerrainType',		'TERRAIN_GRASS'),
			('AI_CAN_TERRAIN_GRASS_IMPROVEMENT_FARM_TECH_MILITARY_ENGINEERING',	'ImprovementType',	'IMPROVEMENT_FARM');



INSERT INTO RequirementSets 
		(RequirementSetId, RequirementSetType)
VALUES
		('PLAYER_IS_AI_TECH_MILITARY_ENGINEERING', 'REQUIREMENTSET_TEST_ALL');
		
INSERT INTO RequirementSetRequirements 
		(RequirementSetId, RequirementId)
VALUES
		('PLAYER_IS_AI_TECH_MILITARY_ENGINEERING', 'NEED_TECH_MILITARY_ENGINEERING'),
		('PLAYER_IS_AI_TECH_MILITARY_ENGINEERING', 'REQUIRES_PLAYER_IS_AI');
		
INSERT INTO Requirements
		(RequirementId, RequirementType)
VALUES
		('NEED_TECH_MILITARY_ENGINEERING',	'REQUIREMENT_PLAYER_HAS_TECHNOLOGY');

INSERT OR IGNORE INTO RequirementArguments
		(RequirementId,	Name, Value)
VALUES
		('NEED_TECH_MILITARY_ENGINEERING',	'TechnologyType', 'TECH_MILITARY_ENGINEERING');


--------------------------------------------------------------------------------------------------------------------------
-- AI가 평원 및 초원에 (언덕포함)에 파이리다에자를 짓지 못 함
--------------------------------------------------------------------------------------------------------------------------

DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_PAIRIDAEZA' and TerrainType = 'TERRAIN_PLAINS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_PAIRIDAEZA' and TerrainType = 'TERRAIN_GRASS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_PAIRIDAEZA' and TerrainType = 'TERRAIN_GRASS_HILLS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_PAIRIDAEZA' and TerrainType = 'TERRAIN_PLAINS_HILLS');



INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_PLAINS_IMPROVEMENT_PAIRIDAEZA'),
			('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_GRASS_IMPROVEMENT_PAIRIDAEZA'),
			('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_PLAINS_HILLS_IMPROVEMENT_PAIRIDAEZA'),
			('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_GRASS_HILLS_IMPROVEMENT_PAIRIDAEZA');

INSERT INTO	Modifiers	
			(ModifierId,									ModifierType,												SubjectRequirementSetId)
VALUES		('TERRAIN_PLAINS_IMPROVEMENT_PAIRIDAEZA',		'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TERRAIN_GRASS_IMPROVEMENT_PAIRIDAEZA',		'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TERRAIN_PLAINS_HILLS_IMPROVEMENT_PAIRIDAEZA',	'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_PAIRIDAEZA',	'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI');

INSERT INTO	ModifierArguments
			(ModifierId,								Name,			Value)
VALUES		('TERRAIN_PLAINS_IMPROVEMENT_PAIRIDAEZA',	'TerrainType',		'TERRAIN_PLAINS'),
			('TERRAIN_PLAINS_IMPROVEMENT_PAIRIDAEZA',	'ImprovementType',	'IMPROVEMENT_PAIRIDAEZA'),
			
			('TERRAIN_GRASS_IMPROVEMENT_PAIRIDAEZA',	'TerrainType',		'TERRAIN_GRASS'),
			('TERRAIN_GRASS_IMPROVEMENT_PAIRIDAEZA',	'ImprovementType',	'IMPROVEMENT_PAIRIDAEZA'),
			
			('TERRAIN_PLAINS_HILLS_IMPROVEMENT_PAIRIDAEZA',	'TerrainType',		'TERRAIN_PLAINS_HILLS'),
			('TERRAIN_PLAINS_HILLS_IMPROVEMENT_PAIRIDAEZA',	'ImprovementType',	'IMPROVEMENT_PAIRIDAEZA'),
			
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_PAIRIDAEZA',	'TerrainType',		'TERRAIN_GRASS_HILLS'),
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_PAIRIDAEZA',	'ImprovementType',	'IMPROVEMENT_PAIRIDAEZA');



--------------------------------------------------------------------------------------------------------------------------
-- AI가 평원 및 초원에 쿠르간을 짓지 못 함
--------------------------------------------------------------------------------------------------------------------------

DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_KURGAN' and TerrainType = 'TERRAIN_PLAINS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_KURGAN' and TerrainType = 'TERRAIN_GRASS');

INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_PLAINS_IMPROVEMENT_KURGAN'),
			('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_GRASS_IMPROVEMENT_KURGAN');

INSERT INTO	Modifiers	
			(ModifierId,							ModifierType,												SubjectRequirementSetId)
VALUES		('TERRAIN_PLAINS_IMPROVEMENT_KURGAN',	'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TERRAIN_GRASS_IMPROVEMENT_KURGAN',	'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI');

INSERT INTO	ModifierArguments
			(ModifierId,								Name,			Value)
VALUES		('TERRAIN_PLAINS_IMPROVEMENT_KURGAN',	'TerrainType',		'TERRAIN_PLAINS'),
			('TERRAIN_PLAINS_IMPROVEMENT_KURGAN',	'ImprovementType',	'IMPROVEMENT_KURGAN'),
			
			('TERRAIN_GRASS_IMPROVEMENT_KURGAN',	'TerrainType',		'TERRAIN_GRASS'),
			('TERRAIN_GRASS_IMPROVEMENT_KURGAN',	'ImprovementType',	'IMPROVEMENT_KURGAN');


--------------------------------------------------------------------------------------------------------------------------
-- AI가 평원 및 초원에 (언덕포함)에 만리장성을 짓지 못 함
--------------------------------------------------------------------------------------------------------------------------


DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_GREAT_WALL' and TerrainType = 'TERRAIN_PLAINS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_GREAT_WALL' and TerrainType = 'TERRAIN_GRASS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_GREAT_WALL' and TerrainType = 'TERRAIN_GRASS_HILLS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_GREAT_WALL' and TerrainType = 'TERRAIN_PLAINS_HILLS');



INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_PLAINS_IMPROVEMENT_GREAT_WALL'),
			('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_GRASS_IMPROVEMENT_GREAT_WALL'),
			('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_PLAINS_HILLS_IMPROVEMENT_GREAT_WALL'),
			('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_GRASS_HILLS_IMPROVEMENT_GREAT_WALL');

INSERT INTO	Modifiers	
			(ModifierId,									ModifierType,												SubjectRequirementSetId)
VALUES		('TERRAIN_PLAINS_IMPROVEMENT_GREAT_WALL',		'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TERRAIN_GRASS_IMPROVEMENT_GREAT_WALL',		'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TERRAIN_PLAINS_HILLS_IMPROVEMENT_GREAT_WALL',	'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_GREAT_WALL',	'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI');

INSERT INTO	ModifierArguments
			(ModifierId,								Name,			Value)
VALUES		('TERRAIN_PLAINS_IMPROVEMENT_GREAT_WALL',	'TerrainType',		'TERRAIN_PLAINS'),
			('TERRAIN_PLAINS_IMPROVEMENT_GREAT_WALL',	'ImprovementType',	'IMPROVEMENT_GREAT_WALL'),
			
			('TERRAIN_GRASS_IMPROVEMENT_GREAT_WALL',	'TerrainType',		'TERRAIN_GRASS'),
			('TERRAIN_GRASS_IMPROVEMENT_GREAT_WALL',	'ImprovementType',	'IMPROVEMENT_GREAT_WALL'),
			
			('TERRAIN_PLAINS_HILLS_IMPROVEMENT_GREAT_WALL',	'TerrainType',		'TERRAIN_PLAINS_HILLS'),
			('TERRAIN_PLAINS_HILLS_IMPROVEMENT_GREAT_WALL',	'ImprovementType',	'IMPROVEMENT_GREAT_WALL'),
			
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_GREAT_WALL',	'TerrainType',		'TERRAIN_GRASS_HILLS'),
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_GREAT_WALL',	'ImprovementType',	'IMPROVEMENT_GREAT_WALL');





--------------------------------------------------------------------------------------------------------------------------
-- AI가 직업윤리 선점 (건물에 생산력 주는척만 함)
-- (근데 이 AI새끼들 신학으로 생산력 압수하니까 신학 연구를 안함)
-- (반드시 연구해야하는 사회제도로 대체해야 할 것 으로 보임) -> 일단 방어술
--------------------------------------------------------------------------------------------------------------------------


INSERT INTO BeliefModifiers 
			(BeliefType          ,ModifierId)
VALUES		('BELIEF_WORK_ETHIC' ,'AI_WORK_ETHIC_SHRINE_PRODUCTION'),
			('BELIEF_WORK_ETHIC' ,'AI_WORK_ETHIC_TEMPLE_PRODUCTION');

INSERT INTO Modifiers 
			(ModifierId,						ModifierType,							SubjectRequirementSetId)
VALUES 		('AI_WORK_ETHIC_SHRINE_PRODUCTION',	'MODIFIER_ALL_CITIES_ATTACH_MODIFIER',	'CITY_FOLLOWS_RELIGION_HAS_SHRINE'),
			('AI_WORK_ETHIC_TEMPLE_PRODUCTION',	'MODIFIER_ALL_CITIES_ATTACH_MODIFIER',	'CITY_FOLLOWS_RELIGION_HAS_TEMPLE'),
	
			('AI_WORK_ETHIC_SHRINE_PRODUCTION_MODIFIER',	'MODIFIER_BUILDING_YIELD_CHANGE', 	'AI_NOT_HAS_CIVIC_THEOLOGY'),
			('AI_WORK_ETHIC_TEMPLE_PRODUCTION_MODIFIER',	'MODIFIER_BUILDING_YIELD_CHANGE', 	'AI_NOT_HAS_CIVIC_THEOLOGY');
	
INSERT INTO ModifierArguments 
			(ModifierId                              	, Name           , Value)
VALUES 		('AI_WORK_ETHIC_SHRINE_PRODUCTION'          , 'ModifierId'   , 'AI_WORK_ETHIC_SHRINE_PRODUCTION_MODIFIER'),
	
			('AI_WORK_ETHIC_SHRINE_PRODUCTION_MODIFIER' , 'BuildingType' , 'BUILDING_SHRINE'),
			('AI_WORK_ETHIC_SHRINE_PRODUCTION_MODIFIER' , 'YieldType'    , 'YIELD_PRODUCTION'),
			('AI_WORK_ETHIC_SHRINE_PRODUCTION_MODIFIER' , 'Amount'       , 2),

			('AI_WORK_ETHIC_TEMPLE_PRODUCTION'          , 'ModifierId'   , 'AI_WORK_ETHIC_TEMPLE_PRODUCTION_MODIFIER'),
	
			('AI_WORK_ETHIC_TEMPLE_PRODUCTION_MODIFIER' , 'BuildingType' , 'BUILDING_TEMPLE'),
			('AI_WORK_ETHIC_TEMPLE_PRODUCTION_MODIFIER' , 'YieldType'    , 'YIELD_PRODUCTION'),
			('AI_WORK_ETHIC_TEMPLE_PRODUCTION_MODIFIER' , 'Amount'       , 2);
	



INSERT INTO RequirementSets 
		(RequirementSetId, RequirementSetType)
VALUES	('AI_NOT_HAS_CIVIC_THEOLOGY', 'REQUIREMENTSET_TEST_ALL');

INSERT INTO RequirementSetRequirements 
		(RequirementSetId, RequirementId)
VALUES	('AI_NOT_HAS_CIVIC_THEOLOGY', 'PLAYER_NO_HAS_CIVIC_THEOLOGY'),
		('AI_NOT_HAS_CIVIC_THEOLOGY', 'REQUIRES_PLAYER_IS_AI');
		
INSERT INTO Requirements
		(RequirementId, RequirementType, Inverse)
VALUES	('PLAYER_NO_HAS_CIVIC_THEOLOGY', 'REQUIREMENT_PLAYER_HAS_CIVIC', 1);

INSERT OR IGNORE INTO RequirementArguments
		(RequirementId,	Name, Value)
VALUES	('PLAYER_NO_HAS_CIVIC_THEOLOGY', 'CivicType', 'CIVIC_DEFENSIVE_TACTICS');





			

--------------------------------------------------------------------------------------------------------------------------
-- 현대시대 이후 성향조절이 안되다보니 원자, 미래시대동안 과학이 800~1000에 정체되는 구간이 생김
-- 인구, 캠퍼스건설, 쾌적도는 의외로 문제없음. 다 잘함. 정부도 인위적 테크노크라시 잘 간다.
-- 과학관련 정책카드를 안꽂는 것으로 추정된다.
-- 정책카드를 직업윤리처럼 산출에 페이크 주는 것도 나쁘지 않다고 생각 됨
-- 자연철학, 5개년 계획, 합리주의, 국제항공우주국 이 4가지가 중요함. 얘네들만 강제로 끼고있게 하면 장땡임.

-- 자연철학 POLICY_NATURAL_PHILOSOPHY
-- 5개년 계획 POLICY_FIVE_YEAR_PLAN
-- 합리주의 POLICY_RATIONALISM
-- 국제항공우주국 POLICY_INTERNATIONAL_SPACE_AGENCY

-- 어쩌면 성능이 별로거나 AI가 다룰줄 모르는 정책카드에 패널티를 부여하여,
-- AI들이 고르지 않도록 하는 것도 좋을 수 도 있음. (도시마다 과학-1000 패널티 생성)
--------------------------------------------------------------------------------------------------------------------------

		

INSERT INTO Modifiers
		(ModifierId, ModifierType, SubjectRequirementSetId)
VALUES	('AI_PENALTY_POLICY',	'MODIFIER_PLAYER_CITIES_ADJUST_CITY_YIELD_CHANGE',	'PLAYER_IS_AI');

INSERT INTO ModifierArguments
		(ModifierId, Name, Value)
VALUES	('AI_PENALTY_POLICY',	'YieldType'    , 'YIELD_SCIENCE'),
		('AI_PENALTY_POLICY',	'Amount'       , -1000);


INSERT INTO PolicyModifiers 
		(PolicyType, ModifierId)
VALUES	('POLICY_LIMITANEI', 'AI_PENALTY_POLICY'),
		('POLICY_CONSCRIPTION', 'AI_PENALTY_POLICY'),
		('POLICY_RAID', 'AI_PENALTY_POLICY'),
		('POLICY_EQUESTRIAN_ORDERS', 'AI_PENALTY_POLICY'),
		('POLICY_RETAINERS', 'AI_PENALTY_POLICY'),
		('POLICY_WARS_OF_RELIGION', 'AI_PENALTY_POLICY'),
		('POLICY_LOGISTICS', 'AI_PENALTY_POLICY'),
		('POLICY_DRILL_MANUALS', 'AI_PENALTY_POLICY'),
		('POLICY_TOTAL_WAR', 'AI_PENALTY_POLICY'),
		('POLICY_RESOURCE_MANAGEMENT', 'AI_PENALTY_POLICY'),
		('POLICY_NATIVE_CONQUEST', 'AI_PENALTY_POLICY'),
		
		('POLICY_CORVEE', 'AI_PENALTY_POLICY'),
		('POLICY_CARAVANSARIES', 'AI_PENALTY_POLICY'),
		('POLICY_LAND_SURVEYORS', 'AI_PENALTY_POLICY'),
		('POLICY_COLONIZATION', 'AI_PENALTY_POLICY'),
		('POLICY_INSULAE', 'AI_PENALTY_POLICY'),
		('POLICY_CIVIL_PRESTIGE', 'AI_PENALTY_POLICY'),
		('POLICY_TRADE_CONFEDERATION', 'AI_PENALTY_POLICY'),
		('POLICY_MEDINA_QUARTER', 'AI_PENALTY_POLICY'),
		('POLICY_TOWN_CHARTERS', 'AI_PENALTY_POLICY'),
		('POLICY_GOTHIC_ARCHITECTURE', 'AI_PENALTY_POLICY'),
		('POLICY_COLONIAL_OFFICES', 'AI_PENALTY_POLICY'),
		('POLICY_RELIGIOUS_ORDERS', 'AI_PENALTY_POLICY'),
		('POLICY_SIMULTANEUM', 'AI_PENALTY_POLICY'),
		('POLICY_TRIANGULAR_TRADE', 'AI_PENALTY_POLICY'),
		('POLICY_FREE_MARKET', 'AI_PENALTY_POLICY'),
		('POLICY_LIBERALISM', 'AI_PENALTY_POLICY'),
		('POLICY_COLONIAL_TAXES', 'AI_PENALTY_POLICY'),
		('POLICY_SKYSCRAPERS', 'AI_PENALTY_POLICY'),
		('POLICY_GRAND_OPERA', 'AI_PENALTY_POLICY'),
		('POLICY_PUBLIC_TRANSPORT', 'AI_PENALTY_POLICY'),
		('POLICY_EXPROPRIATION', 'AI_PENALTY_POLICY'),
		('POLICY_ECONOMIC_UNION', 'AI_PENALTY_POLICY'),
		('POLICY_HERITAGE_TOURISM', 'AI_PENALTY_POLICY'),
		('POLICY_SATELLITE_BROADCASTS', 'AI_PENALTY_POLICY'),
		('POLICY_ONLINE_COMMUNITIES', 'AI_PENALTY_POLICY'),
		
		('POLICY_MERCHANT_CONFEDERATION', 'AI_PENALTY_POLICY'),
		('POLICY_PRAETORIUM', 'AI_PENALTY_POLICY'),
		('POLICY_RAJ', 'AI_PENALTY_POLICY'),
		('POLICY_NUCLEAR_ESPIONAGE', 'AI_PENALTY_POLICY'),
		('POLICY_COMMUNICATIONS_OFFICE', 'AI_PENALTY_POLICY'),

		('POLICY_STRATEGOS', 'AI_PENALTY_POLICY'),
		('POLICY_INSPIRATION', 'AI_PENALTY_POLICY'),
		('POLICY_REVELATION', 'AI_PENALTY_POLICY'),
		('POLICY_LITERARY_TRADITION', 'AI_PENALTY_POLICY'),
		('POLICY_NAVIGATION', 'AI_PENALTY_POLICY'),
		('POLICY_TRAVELING_MERCHANTS', 'AI_PENALTY_POLICY'),
		('POLICY_INVENTION', 'AI_PENALTY_POLICY'),
		('POLICY_FRESCOES', 'AI_PENALTY_POLICY'),
		('POLICY_SYMPHONIES', 'AI_PENALTY_POLICY'),
		('POLICY_MILITARY_ORGANIZATION', 'AI_PENALTY_POLICY'),
		('POLICY_LAISSEZ_FAIRE', 'AI_PENALTY_POLICY'),
		('POLICY_NOBEL_PRIZE', 'AI_PENALTY_POLICY'),
		
		('POLICY_FUTURE_VICTORY_DIPLOMATIC', 'AI_PENALTY_POLICY'),
		('POLICY_FUTURE_COUNTER_DOMINATION', 'AI_PENALTY_POLICY'),
		('POLICY_FUTURE_COUNTER_CULTURE', 'AI_PENALTY_POLICY'), -- Space Tourism
		('POLICY_FUTURE_VICTORY_DOMINATION', 'AI_PENALTY_POLICY'), -- Intergrated War Logistics
		('POLICY_FUTURE_COUNTER_DIPLOMATIC', 'AI_PENALTY_POLICY'), -- Rabblerousing
		('POLICY_FUTURE_COUNTER_SCIENCE', 'AI_PENALTY_POLICY'), -- Non-State Actors
		('POLICY_FUTURE_VICTORY_CULTURE', 'AI_PENALTY_POLICY'); -- Hallyu
		
		


INSERT INTO PolicyModifiers 
		(PolicyType, ModifierId)
VALUES	('POLICY_FIVE_YEAR_PLAN', 'AI_BONUS_POLICY'),
		('POLICY_RATIONALISM', 'AI_BONUS_POLICY'),
		('POLICY_INTERNATIONAL_SPACE_AGENCY', 'AI_BONUS_POLICY');

INSERT INTO Modifiers
		(ModifierId, ModifierType, SubjectRequirementSetId)
VALUES	('AI_BONUS_POLICY',	'MODIFIER_PLAYER_CITIES_ADJUST_CITY_YIELD_CHANGE',	'PLAYER_IS_AI');

INSERT INTO ModifierArguments
		(ModifierId, Name, Value)
VALUES	('AI_BONUS_POLICY',	'YieldType'    , 'YIELD_PRODUCTION'),
		('AI_BONUS_POLICY',	'Amount'       , 1);


--------------------------------------------------------------------------------------------------------------------------
-- AI가 산업시대까지는 2티어 정부를 확보하도록 함
-- 별 지랄을 해도 사회제도 꽁짜로 주는건 안된다.
-- 1. AI는 3티어정부는 필수코스가 아님에도 잘 간다. 깡산출 보너스가 넉넉해서 그런걸까? (전투력포함) (도시마다 생산력+2 보너스 제공해 봄)
-- 군주제는 간다! 하지만 AI들이 군주제의 주거공간을 높이사는건지 상인공화제, 개혁교회는 안간다.
-- 정부청사 2티어 건물도 빠딱빠딱 올린다.
-- 생산력 보너스를 3까지 늘렸더니 스페인이 개혁교회는 가는 것을 발견할 수 있었다. 나중에 군주제로 바꾸긴 했음.
-- 즉, 갈 의향은 있는데 해당 사회제도를 개발하지 않았을 가능성이 다분함
-- 한번은 신학연구에 패널티를 줬더니, 게임 끝날때까지 신학 연구안하는 종교문명이 있었음 (사원도 안지었음)
-- 고로 중상주의, 계몽주의 연구에 패널티를 준다면, 마지못해 마지막으로 연구할 가능성도 없진 않다.
-- 중상주의, 합리주의를 연구했을 때 모든도시에 생산력-1 ~ -2 패널티를 준다면 의외로 괜찮을지도 모른다.
-- 이제 2티어 정부 셋 다 골고루 간다.
--------------------------------------------------------------------------------------------------------------------------

INSERT INTO GovernmentModifiers 
			(GovernmentType, ModifierId)
VALUES		('GOVERNMENT_MONARCHY', 			'AI_PRODUCTION_TIER2_GOVERNMENTS_MONARCHY'),
			('GOVERNMENT_MERCHANT_REPUBLIC', 	'AI_PRODUCTION_TIER2_GOVERNMENTS'),
			('GOVERNMENT_THEOCRACY', 			'AI_PRODUCTION_TIER2_GOVERNMENTS');

INSERT INTO Modifiers
			(ModifierId, ModifierType, SubjectRequirementSetId)
VALUES		('AI_PRODUCTION_TIER2_GOVERNMENTS_MONARCHY',	'MODIFIER_PLAYER_CITIES_ADJUST_CITY_YIELD_CHANGE',	'PLAYER_IS_AI'),
			('AI_PRODUCTION_TIER2_GOVERNMENTS',				'MODIFIER_PLAYER_CITIES_ADJUST_CITY_YIELD_CHANGE',	'PLAYER_IS_AI');

INSERT INTO ModifierArguments
		(ModifierId, Name, Value)
VALUES	('AI_PRODUCTION_TIER2_GOVERNMENTS_MONARCHY',	'YieldType', 'YIELD_PRODUCTION'),
		('AI_PRODUCTION_TIER2_GOVERNMENTS_MONARCHY',	'Amount'   , 3),

		('AI_PRODUCTION_TIER2_GOVERNMENTS',	'YieldType', 'YIELD_PRODUCTION'),
		('AI_PRODUCTION_TIER2_GOVERNMENTS',	'Amount'   , 4);


INSERT INTO GovernmentModifiers 
			(GovernmentType, ModifierId)
VALUES		('GOVERNMENT_MERCHANT_REPUBLIC', 	'AI_HOUSING_GOVERNMENTS'),
			('GOVERNMENT_THEOCRACY', 			'AI_HOUSING_GOVERNMENTS'),
			('GOVERNMENT_DEMOCRACY', 			'AI_HOUSING_GOVERNMENTS');

INSERT INTO Modifiers
			(ModifierId, ModifierType, SubjectRequirementSetId)
VALUES		('AI_HOUSING_GOVERNMENTS',	'MODIFIER_PLAYER_DISTRICTS_ADJUST_HOUSING',	'PLAYER_IS_AI');

INSERT INTO ModifierArguments
		(ModifierId, Name, Value)
VALUES	('AI_HOUSING_GOVERNMENTS',	'Amount', 2);


		
		
		
INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'AI_DECREASE_PRODUCTION_FOR_CIVICS_1'),
			('TRAIT_LEADER_MAJOR_CIV',	'AI_DECREASE_PRODUCTION_FOR_CIVICS_2');

INSERT INTO	Modifiers	
			(ModifierId,							ModifierType, 										SubjectRequirementSetId)
VALUES		('AI_DECREASE_PRODUCTION_FOR_CIVICS_1',	'MODIFIER_PLAYER_CITIES_ADJUST_CITY_YIELD_CHANGE', 'AI_GET_CIVIC_MERCANTILISM'),
			('AI_DECREASE_PRODUCTION_FOR_CIVICS_2',	'MODIFIER_PLAYER_CITIES_ADJUST_CITY_YIELD_CHANGE', 'AI_GET_CIVIC_THE_ENLIGHTENMENT');

INSERT INTO	ModifierArguments	
			(ModifierId,									Name,				Value)
VALUES		('AI_DECREASE_PRODUCTION_FOR_CIVICS_1',			'YieldType',		'YIELD_PRODUCTION'),
			('AI_DECREASE_PRODUCTION_FOR_CIVICS_1',			'Amount',			-1),
			('AI_DECREASE_PRODUCTION_FOR_CIVICS_2',			'YieldType',		'YIELD_PRODUCTION'),
			('AI_DECREASE_PRODUCTION_FOR_CIVICS_2',			'Amount',			-1);

INSERT INTO RequirementSets 
		(RequirementSetId, RequirementSetType)
VALUES
		('AI_GET_CIVIC_MERCANTILISM', 'REQUIREMENTSET_TEST_ALL'),
		('AI_GET_CIVIC_THE_ENLIGHTENMENT', 'REQUIREMENTSET_TEST_ALL');

INSERT INTO RequirementSetRequirements 
		(RequirementSetId, RequirementId)
VALUES
		('AI_GET_CIVIC_MERCANTILISM', 'REQUIRES_AI_GET_CIVIC_MERCANTILISM'),
		('AI_GET_CIVIC_MERCANTILISM', 'REQUIRES_PLAYER_IS_AI'),
		
		('AI_GET_CIVIC_THE_ENLIGHTENMENT', 'REQUIRES_AI_GET_CIVIC_THE_ENLIGHTENMENT'),
		('AI_GET_CIVIC_THE_ENLIGHTENMENT', 'REQUIRES_PLAYER_IS_AI');
		
INSERT INTO Requirements
		(RequirementId, RequirementType)
VALUES
		('REQUIRES_AI_GET_CIVIC_MERCANTILISM', 		'REQUIREMENT_PLAYER_HAS_CIVIC'),
		('REQUIRES_AI_GET_CIVIC_THE_ENLIGHTENMENT', 'REQUIREMENT_PLAYER_HAS_CIVIC');

INSERT OR IGNORE INTO RequirementArguments
		(RequirementId,	Name, Value)
VALUES
		('REQUIRES_AI_GET_CIVIC_MERCANTILISM',			'CivicType',	'CIVIC_MERCANTILISM'),
		('REQUIRES_AI_GET_CIVIC_THE_ENLIGHTENMENT',		'CivicType',	'CIVIC_THE_ENLIGHTENMENT');



INSERT INTO	AiListTypes	
			(ListType)
VALUES		('Ailove2tiergovernments');

INSERT INTO	AiLists	
			(ListType,						LeaderType,						System)
VALUES		('Ailove2tiergovernments',		'TRAIT_LEADER_MAJOR_CIV',		'Civics');

INSERT INTO	AiFavoredItems	
			(ListType,						Item,							Favored)
VALUES		('Ailove2tiergovernments',		'CIVIC_DIVINE_RIGHT',			1),
			('Ailove2tiergovernments',		'CIVIC_EXPLORATION',			1),
			('Ailove2tiergovernments',		'CIVIC_REFORMED_CHURCH',		1);


--------------------------------------------------------------------------------------------------------------------------
-- 성지를 무한정 지어도 되는데 안짓는 애들이 있음
--------------------------------------------------------------------------------------------------------------------------

INSERT INTO	AiListTypes	
			(ListType)
VALUES		('DtAiLoveHolysite');

INSERT INTO	AiLists	
			(ListType,				LeaderType,								System)
VALUES		('DtAiLoveHolysite',	'TRAIT_LEADER_MONASTERIES_KING',		'Districts'), -- 자야바르만
			('DtAiLoveHolysite',	'TRAIT_LEADER_THEODORA',				'Districts'), -- 테오도라
			('DtAiLoveHolysite',	'LEADER_BASIL',							'Districts'); -- 바실리우스

INSERT INTO	AiFavoredItems	
			(ListType,				Item,						Favored)
VALUES		('DtAiLoveHolysite',	'DISTRICT_HOLY_SITE',		1);





--------------------------------------------------------------------------------------------------------------------------
-- 거래시세조정 (비난상태일때 worth=-50,cost=100 이며 그 외 외교 관계일땐 모두 worth, cost가 모두 0이었다)
-- worth가 낮을수록, cost 가 높을수록 내 제안에 값을 더 후려친다는 것은 명확해 보인다.
-- worth = 0, cost = 30~70 으로 했을 때, 확실히 비싸게 사는 경우는 적어짐. 사치는 보통 턴 5~6골 아무리 비싸봐야 턴 14골드다. 하지만 전략자원을 비싸게 사는 성향은 여전하다.
-- worth = 0, cost = 50, 50, 50, 60, 70 으로 했을 때, 친선때는 괜찮으나, 중립, 비호일때 국경개방조차 잘 안해주는 문제가 생긴다.
-- trade에서 worth 높이면 기부하고, worth 낮추면 일방적 요구함
--------------------------------------------------------------------------------------------------------------------------

UPDATE DiplomaticStateActions SET Worth = 0 WHERE (StateType = 'DIPLO_STATE_ALLIED' and DiplomaticActionType = 'DIPLOACTION_PROPOSE_TRADE'); -- 0
UPDATE DiplomaticStateActions SET cost = 65 WHERE (StateType = 'DIPLO_STATE_ALLIED' and DiplomaticActionType = 'DIPLOACTION_PROPOSE_TRADE'); -- 65

UPDATE DiplomaticStateActions SET Worth = 0 WHERE (StateType = 'DIPLO_STATE_DECLARED_FRIEND' and DiplomaticActionType = 'DIPLOACTION_PROPOSE_TRADE'); -- 0
UPDATE DiplomaticStateActions SET cost = 52 WHERE (StateType = 'DIPLO_STATE_DECLARED_FRIEND' and DiplomaticActionType = 'DIPLOACTION_PROPOSE_TRADE'); -- 52

UPDATE DiplomaticStateActions SET Worth = 0 WHERE (StateType = 'DIPLO_STATE_FRIENDLY' and DiplomaticActionType = 'DIPLOACTION_PROPOSE_TRADE'); -- 0
UPDATE DiplomaticStateActions SET cost = 52 WHERE (StateType = 'DIPLO_STATE_FRIENDLY' and DiplomaticActionType = 'DIPLOACTION_PROPOSE_TRADE'); -- 52

UPDATE DiplomaticStateActions SET Worth = 0 WHERE (StateType = 'DIPLO_STATE_NEUTRAL' and DiplomaticActionType = 'DIPLOACTION_PROPOSE_TRADE'); -- 0
UPDATE DiplomaticStateActions SET cost = 52 WHERE (StateType = 'DIPLO_STATE_NEUTRAL' and DiplomaticActionType = 'DIPLOACTION_PROPOSE_TRADE'); -- 52

UPDATE DiplomaticStateActions SET Worth = 0 WHERE (StateType = 'DIPLO_STATE_UNFRIENDLY' and DiplomaticActionType = 'DIPLOACTION_PROPOSE_TRADE'); -- 0
UPDATE DiplomaticStateActions SET cost = 52 WHERE (StateType = 'DIPLO_STATE_UNFRIENDLY' and DiplomaticActionType = 'DIPLOACTION_PROPOSE_TRADE'); -- 52

UPDATE DiplomaticStateActions SET Worth = 0 WHERE (StateType = 'DIPLO_STATE_DENOUNCED' and DiplomaticActionType = 'DIPLOACTION_PROPOSE_TRADE'); -- 0
UPDATE DiplomaticStateActions SET cost = 70 WHERE (StateType = 'DIPLO_STATE_DENOUNCED' and DiplomaticActionType = 'DIPLOACTION_PROPOSE_TRADE'); -- 70


-------------------
-- 국경개방은 비싸게 굴지 않도록 함
-------------------

UPDATE DiplomaticStateActions SET Worth = 20 WHERE (StateType = 'DIPLO_STATE_DECLARED_FRIEND' and DiplomaticActionType = 'DIPLOACTION_OPEN_BORDERS'); -- 20
UPDATE DiplomaticStateActions SET cost = -19 WHERE (StateType = 'DIPLO_STATE_DECLARED_FRIEND' and DiplomaticActionType = 'DIPLOACTION_OPEN_BORDERS'); -- -18

UPDATE DiplomaticStateActions SET Worth = 17 WHERE (StateType = 'DIPLO_STATE_FRIENDLY' and DiplomaticActionType = 'DIPLOACTION_OPEN_BORDERS'); -- 17
UPDATE DiplomaticStateActions SET cost = -19 WHERE (StateType = 'DIPLO_STATE_FRIENDLY' and DiplomaticActionType = 'DIPLOACTION_OPEN_BORDERS'); -- -18

UPDATE DiplomaticStateActions SET Worth = 12 WHERE (StateType = 'DIPLO_STATE_NEUTRAL' and DiplomaticActionType = 'DIPLOACTION_OPEN_BORDERS'); -- 12
UPDATE DiplomaticStateActions SET cost = -14 WHERE (StateType = 'DIPLO_STATE_NEUTRAL' and DiplomaticActionType = 'DIPLOACTION_OPEN_BORDERS'); -- -13

UPDATE DiplomaticStateActions SET Worth = 12 WHERE (StateType = 'DIPLO_STATE_UNFRIENDLY' and DiplomaticActionType = 'DIPLOACTION_OPEN_BORDERS'); -- 12
UPDATE DiplomaticStateActions SET cost = -15 WHERE (StateType = 'DIPLO_STATE_UNFRIENDLY' and DiplomaticActionType = 'DIPLOACTION_OPEN_BORDERS'); -- -14





--------------------------------------------------------------------------------------------------------------------------
-- 토목공학으로 개척자 30% 할인
--------------------------------------------------------------------------------------------------------------------------

INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'AI_PUBLICWORKS_SETTLERPRODUCTION');

INSERT INTO	Modifiers	
			(ModifierId,							ModifierType,									SubjectRequirementSetId)
VALUES		('AI_PUBLICWORKS_SETTLERPRODUCTION',	'MODIFIER_PLAYER_UNITS_ADJUST_UNIT_PRODUCTION',	'AI_WITH_CIVIL_ENGINEERING');

INSERT INTO	ModifierArguments	
			(ModifierId,				Name,			Value)
VALUES		('AI_PUBLICWORKS_SETTLERPRODUCTION',	'UnitType',		'UNIT_SETTLER'),
			('AI_PUBLICWORKS_SETTLERPRODUCTION',	'Amount',		30);


--------------------------------------------------------------------------------------------------------------------------
-- 도시국가의 천문항법 해금. 유닛 유지비 감소.	
--------------------------------------------------------------------------------------------------------------------------	

INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('MINOR_CIV_DEFAULT_TRAIT',	'AI_GET_TECH_CELESTIAL_NAVIGATION');

INSERT INTO TraitModifiers 
			(TraitType, ModifierId)
VALUES		('MINOR_CIV_DEFAULT_TRAIT', 'AI_BONUS_UNIT_MAINTENANCE_DISCOUNT'),
			('MINOR_CIV_DEFAULT_TRAIT', 'AI_BONUS_UNIT_MAINTENANCE_DISCOUNT_2'),
			('MINOR_CIV_DEFAULT_TRAIT', 'AI_BONUS_UNIT_MAINTENANCE_DISCOUNT_3');



--------------------------------------------------------------------------------------------------------------------------
-- 신난이도의 개척자 3 -> 2
--------------------------------------------------------------------------------------------------------------------------

UPDATE MajorStartingUnits
SET DifficultyDelta = 0
WHERE Unit = 'UNIT_SETTLER' and AiOnly = 1;


--------------------------------------------------------------------------------------------------------------------------
-- 신난이도 개척자를 3 -> 2 하면서 난이도에 따른 산출 보너스를 조정해야 했음
-- 황제 난이도 소폭상승 / 불멸자 난이도 상승 / 신 난이도는 초반 구간을 약화, 후반 구간 강화가 필요
-- 기존 금,생산 보너스 : 왕자난이도 부터 20/40/60/80/100
-- 기존 과학 보너스 : 8/16/24/32/40 
-- 금 보너스 : 22/44/66/88/110 (금이 많으면 위인을 쓸어먹는 문제가 발생한다)
-- 생산 보너스 : 22/44/67/90/113
-- 과학 보너스 : 8/16/24/32/40 → 8/16/26/36/46
-- 신난이도 기준 과학+6%, 금+10%, 생산력+16%
--------------------------------------------------------------------------------------------------------------------------

UPDATE ModifierArguments SET Extra = 22 WHERE ModifierId = 'HIGH_DIFFICULTY_GOLD_SCALING';
UPDATE ModifierArguments SET Extra = 22 WHERE ModifierId = 'HIGH_DIFFICULTY_PRODUCTION_SCALING';

INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'DT_HIGH_DIFFICULTY_SCIENCE_SCALING'),
			('TRAIT_LEADER_MAJOR_CIV',	'DT_HIGH_DIFFICULTY_PRODUCTION_SCALING');

INSERT INTO	Modifiers	
			(ModifierId,								ModifierType,										 SubjectRequirementSetId)
VALUES		('DT_HIGH_DIFFICULTY_SCIENCE_SCALING',		'MODIFIER_PLAYER_CITIES_ADJUST_CITY_YIELD_MODIFIER', 'DT_PLAYER_IS_HIGH_DIFFICULTY_AI'),
			('DT_HIGH_DIFFICULTY_PRODUCTION_SCALING',	'MODIFIER_PLAYER_CITIES_ADJUST_CITY_YIELD_MODIFIER', 'DT_PLAYER_IS_HIGH_DIFFICULTY_AI');

INSERT INTO	ModifierArguments
			(ModifierId,	Name,	Value)
VALUES		('DT_HIGH_DIFFICULTY_SCIENCE_SCALING',		'YieldType',	'YIELD_SCIENCE'),
			('DT_HIGH_DIFFICULTY_PRODUCTION_SCALING',	'YieldType',	'YIELD_PRODUCTION');

INSERT INTO	ModifierArguments
			(ModifierId,	Name,	type,	Value,	Extra)
VALUES		('DT_HIGH_DIFFICULTY_SCIENCE_SCALING',		'Amount',	'LinearScaleFromDefaultHandicap',	0,	2),
			('DT_HIGH_DIFFICULTY_PRODUCTION_SCALING',	'Amount',	'LinearScaleFromDefaultHandicap',	0,	0);


INSERT INTO RequirementSets 
		(RequirementSetId, RequirementSetType)
VALUES	('DT_PLAYER_IS_HIGH_DIFFICULTY_AI', 'REQUIREMENTSET_TEST_ALL');
		
INSERT INTO RequirementSetRequirements 
		(RequirementSetId, RequirementId)
VALUES	('DT_PLAYER_IS_HIGH_DIFFICULTY_AI', 'REQUIRES_PLAYER_IS_AI'),
		('DT_PLAYER_IS_HIGH_DIFFICULTY_AI', 'REQUIRES_DT_HIGH_DIFFICULTY');
		
INSERT INTO Requirements
		(RequirementId, RequirementType)
VALUES
		('REQUIRES_DT_HIGH_DIFFICULTY',	'REQUIREMENT_PLAYER_HANDICAP_AT_OR_ABOVE');

INSERT INTO RequirementArguments
		(RequirementId,	Name, Value)
VALUES	('REQUIRES_DT_HIGH_DIFFICULTY',	'Handicap', 'DIFFICULTY_EMPEROR');






--------------------------------------------------------------------------------------------------------------------------
-- 세계의회 몰빵투표 개선
-- 사치자원 쾌적도 WC_RES_LUXURY 중첩선호
-- 클레오파트라, 영락제, 은징가, 음벰바, 존커틴, 자야바르만, 기타르자, 로버트, 파운드메이커, 쿠페, 파차쿠티, 육천녀
-- 위인점수 2배 WC_RES_PATRONAGE 선호
-- 페리클래스, 고르고, 프리드리히, 루트비히, 표트르, 페드로, 은징가, 음벰바,
-- 로버트, 선덕, 세종, 만사무사, 순자타, 크리스티나, 디도, 육천녀, 함무라비
--------------------------------------------------------------------------------------------------------------------------

INSERT INTO	AiListTypes	
			(ListType)
VALUES		('Dootoon_Ai_Love_Luxury');

INSERT INTO	AiFavoredItems	
			(ListType,						Item,					Favored)
VALUES		('Dootoon_Ai_Love_Luxury',		'WC_RES_LUXURY',		1);

INSERT INTO	AiLists	
			(ListType,							AgendaType,									System)
VALUES		('Dootoon_Ai_Love_Luxury',			'TRAIT_AGENDA_END_TO_SUFFERING',			'Discussions'), -- 자야바르만
			('Dootoon_Ai_Love_Luxury',			'TRAIT_AGENDA_SAPA_INCA',					'Discussions'), -- 파차쿠티
			('Dootoon_Ai_Love_Luxury',			'TRAIT_AGENDA_FLOWER_OF_SCOTLAND',			'Discussions'), -- 로버트			
			('Dootoon_Ai_Love_Luxury',			'TRAIT_AGENDA_LADY_SIX_SKY',				'Discussions'), -- 육천녀
			('Dootoon_Ai_Love_Luxury',			'TRAIT_AGENDA_QUEEN_OF_NILE',				'Discussions'), -- 클레오파트라1
			('Dootoon_Ai_Love_Luxury',			'TRAIT_AGENDA_PREFER_FOOD',					'Discussions'), -- 클레오파트라2
			('Dootoon_Ai_Love_Luxury',			'TRAIT_AGENDA_MAAT',						'Discussions'), -- 람세스	
			('Dootoon_Ai_Love_Luxury',			'TRAIT_AGENDA_YINDING',						'Discussions'), -- 영락제
			('Dootoon_Ai_Love_Luxury',			'TRAIT_AGENDA_DECOLONIZATION',				'Discussions'), -- 은징가
			('Dootoon_Ai_Love_Luxury',			'TRAIT_AGENDA_ENTHUSIASTIC_DISCIPLE',		'Discussions'), -- 음벰바
			('Dootoon_Ai_Love_Luxury',			'TRAIT_AGENDA_PERPETUALLY_ON_GUARD',		'Discussions'), -- 존커틴			
			('Dootoon_Ai_Love_Luxury',			'TRAIT_AGENDA_ARCHIPELAGIC_STATE',			'Discussions'), -- 기타르자
			('Dootoon_Ai_Love_Luxury',			'TRAIT_AGENDA_IRON_CONFEDERACY',			'Discussions'), -- 파운드메이커
			('Dootoon_Ai_Love_Luxury',			'TRAIT_AGENDA_KAITIAKITANGA',				'Discussions'), -- 쿠페
			('Dootoon_Ai_Love_Luxury',			'TRAIT_AGENDA_SICILIAN_WARS',				'Discussions'), -- 디도			
			('Dootoon_Ai_Love_Luxury',			'TRAIT_AGENDA_SUN_NEVER_SETS',				'Discussions'), -- 빅토리아1
			('Dootoon_Ai_Love_Luxury',			'TRAIT_LEADER_VICTORIA_ALT',				'Discussions'), -- 빅토리아2
			('Dootoon_Ai_Love_Luxury',			'TRAIT_AGENDA_ANGEVIN_EMPIRE',				'Discussions'), -- 엘레오노르
			('Dootoon_Ai_Love_Luxury',			'TRAIT_AGENDA_TRADE_AGREEMENT',				'Discussions'), -- 엘리자베스
			('Dootoon_Ai_Love_Luxury',			'TRAIT_AGENDA_MAGNIFICENCES',				'Discussions'), -- 핑크카트린			
			('Dootoon_Ai_Love_Luxury',			'TRAIT_JOAO_EXPLORATION_AGENDA',			'Discussions'), -- 포르투갈
			
			('Dootoon_Ai_Love_Luxury',			'TRAIT_AGENDA_PREFER_EXPLOITATION',			'Discussions'),
			('Dootoon_Ai_Love_Luxury',			'TRAIT_AGENDA_EXPLORATION_OBSESSED',		'Discussions'),
			('Dootoon_Ai_Love_Luxury',			'TRAIT_AGENDA_PREFER_HAPPINESS',			'Discussions');
			
			

INSERT INTO	AiListTypes	
			(ListType)
VALUES		('Dootoon_Ai_Love_GP');

INSERT INTO	AiFavoredItems	
			(ListType,					Item,							Favored)
VALUES		('Dootoon_Ai_Love_GP',		'WC_RES_PATRONAGE',				1);

INSERT INTO	AiLists	
			(ListType,						AgendaType,									System)
VALUES		('Dootoon_Ai_Love_GP',			'TRAIT_AGENDA_DELIAN_LEAGUE',				'Discussions'), -- 페리클래스
			('Dootoon_Ai_Love_GP',			'TRAIT_AGENDA_WITH_SHIELD',					'Discussions'), -- 고르고
			('Dootoon_Ai_Love_GP',			'TRAIT_AGENDA_IRON_CROWN',					'Discussions'), -- 프리드리히
			('Dootoon_Ai_Love_GP',			'TRAIT_AGENDA_ETERNAL',						'Discussions'), -- 루트비히
			('Dootoon_Ai_Love_GP',			'TRAIT_AGENDA_WESTERNIZER',					'Discussions'), -- 표트르
			('Dootoon_Ai_Love_GP',			'TRAIT_AGENDA_GREAT_PERSON_OBSESSED',		'Discussions'), -- 페드로
			('Dootoon_Ai_Love_GP',			'TRAIT_AGENDA_DECOLONIZATION',				'Discussions'), -- 은징가
			('Dootoon_Ai_Love_GP',			'TRAIT_AGENDA_ENTHUSIASTIC_DISCIPLE',		'Discussions'), -- 음벰바
			('Dootoon_Ai_Love_GP',			'TRAIT_AGENDA_FLOWER_OF_SCOTLAND',			'Discussions'), -- 로버트
			('Dootoon_Ai_Love_GP',			'TRAIT_AGENDA_CHEOMSEONGDAE',				'Discussions'), -- 선덕
			('Dootoon_Ai_Love_GP',			'TRAIT_AGENDA_SEJONG',						'Discussions'), -- 세종
			('Dootoon_Ai_Love_GP',			'TRAIT_AGENDA_PATRON_OF_ARTS',				'Discussions'), -- 크리스티나
			('Dootoon_Ai_Love_GP',			'TRAIT_AGENDA_LADY_SIX_SKY',				'Discussions'), -- 육천녀
			('Dootoon_Ai_Love_GP',			'TRAIT_AGENDA_HAMMURABI_DISTRICTS',			'Discussions'), -- 함무라비
			
			
			('Dootoon_Ai_Love_GP',			'TRAIT_AGENDA_PREFER_SCIENCE',				'Discussions'),
			('Dootoon_Ai_Love_GP',			'TRAIT_AGENDA_PREFER_INDUSTRY',				'Discussions'),
			('Dootoon_Ai_Love_GP',			'TRAIT_AGENDA_PREFER_CULTURE',				'Discussions');		




--------------------------------------------------------------------------------------------------------------------------
-- 바다맵에서 항만을 더 열심히 건설 함, 섬으로 도시를 적극건설
--------------------------------------------------------------------------------------------------------------------------

INSERT INTO Strategy_Priorities
			(StrategyType, ListType)
VALUES		('STRATEGY_NAVAL',		'NavalloveHarbor');

INSERT INTO AiListTypes
			(ListType)
VALUES		('NavalloveHarbor');

INSERT INTO AiLists
			(ListType, System)
VALUES		('NavalloveHarbor',	'Districts');

INSERT INTO AiFavoredItems
			(ListType, Item, Favored)
VALUES		('NavalloveHarbor','DISTRICT_HARBOR', 1);

DELETE FROM AiFavoredItems
WHERE ListType = 'NavalSettlementPreferences' and Item = 'Specific Resource';

DELETE FROM AiFavoredItems
WHERE ListType = 'NavalSettlementPreferences' and Item = 'Coastal';




--------------------------------------------------------------------------------------------------------------------------
-- 군사선호 문명이 지나치게 많은 병력을 생산하는 문제를 해결, 좀 더 공격적으로 변하도록 조정
--------------------------------------------------------------------------------------------------------------------------

UPDATE AiFavoredItems
SET Item = -30 -- -25
WHERE ListType = 'MilitaryVictoryPseudoYields' and Item = 'PSEUDOYIELD_CITY_DEFENSES';

UPDATE AiFavoredItems
SET Item = 0 -- 25
WHERE ListType = 'MilitaryVictoryPseudoYields' and Item = 'PSEUDOYIELD_UNIT_COMBAT';

UPDATE AiFavoredItems
SET Item = 0 -- 25
WHERE ListType = 'MilitaryVictoryPseudoYields' and Item = 'PSEUDOYIELD_UNIT_NAVAL_COMBAT';



---------------------------------------------------------------------
-- AI의 불가사의 선호도 감소
-- AI는 활용 못 할 불가사의는 쓸모없는 투자를 않도록 하며, 플레이어는 선택할 불가사의가 늘어 만족스러운 게임이 가능
-- 대욕장, 페트라, 미낙시 사원, 고토쿠인, 파나마운하
-- 우에이 테오칼리, 카사 데 콘트라타시온, 성 소피아 대성당, 몽생미셸 수도원
-- 벨렝탑, 그레이트 짐바브웨, 성 바실리 대성당
-- 에펠탑, 금문교 ,리오의 예수상
---------------------------------------------------------------------

INSERT INTO	AiListTypes	
			(ListType)
VALUES		('DtAiHateWonder');

INSERT INTO	AiLists	
			(ListType,			LeaderType,					System)
VALUES		('DtAiHateWonder',	'TRAIT_LEADER_MAJOR_CIV',	'Buildings');

INSERT INTO	AiFavoredItems	
			(ListType,			Item,								Favored)
VALUES		('DtAiHateWonder',	'BUILDING_GREAT_BATH',				0),
			('DtAiHateWonder',	'BUILDING_PETRA',					0),
			('DtAiHateWonder',	'BUILDING_MEENAKSHI_TEMPLE',		0),
			('DtAiHateWonder',	'BUILDING_KOTOKU_IN',				0),
			('DtAiHateWonder',	'BUILDING_PANAMA_CANAL',			0),
			('DtAiHateWonder',	'BUILDING_HUEY_TEOCALLI',			0),
			('DtAiHateWonder',	'BUILDING_CASA_DE_CONTRATACION',	0),
			('DtAiHateWonder',	'BUILDING_HAGIA_SOPHIA',			0),
			('DtAiHateWonder',	'BUILDING_MONT_ST_MICHEL',			0),
			('DtAiHateWonder',	'BUILDING_TORRE_DE_BELEM',			0),
			('DtAiHateWonder',	'BUILDING_GREAT_ZIMBABWE',			0),
			('DtAiHateWonder',	'BUILDING_ST_BASILS_CATHEDRAL',		0),
			('DtAiHateWonder',	'BUILDING_EIFFEL_TOWER',			0),
			('DtAiHateWonder',	'BUILDING_GOLDEN_GATE_BRIDGE',		0),
			('DtAiHateWonder',	'BUILDING_CRISTO_REDENTOR',			0);


--------------------------------------------------------------------------------------------------------------------------
-- 위인에 대한 AI 기본성향 조정. 전부 0.5였음
--------------------------------------------------------------------------------------------------------------------------

UPDATE PseudoYields SET DefaultValue = 0.1 WHERE PseudoYieldType = 'PSEUDOYIELD_GPP_GENERAL';
UPDATE PseudoYields SET DefaultValue = 0.1 WHERE PseudoYieldType = 'PSEUDOYIELD_GPP_ADMIRAL';
UPDATE PseudoYields SET DefaultValue = 0.1 WHERE PseudoYieldType = 'PSEUDOYIELD_GPP_ENGINEER';
UPDATE PseudoYields SET DefaultValue = 0.1 WHERE PseudoYieldType = 'PSEUDOYIELD_GPP_MERCHANT';
UPDATE PseudoYields SET DefaultValue = 0.1 WHERE PseudoYieldType = 'PSEUDOYIELD_GPP_PROPHET';
UPDATE PseudoYields SET DefaultValue = 0.1 WHERE PseudoYieldType = 'PSEUDOYIELD_GPP_SCIENTIST';
UPDATE PseudoYields SET DefaultValue = 0.1 WHERE PseudoYieldType = 'PSEUDOYIELD_GPP_WRITER';
UPDATE PseudoYields SET DefaultValue = 0.1 WHERE PseudoYieldType = 'PSEUDOYIELD_GPP_ARTIST';
UPDATE PseudoYields SET DefaultValue = 0.1 WHERE PseudoYieldType = 'PSEUDOYIELD_GPP_MUSICIAN';


UPDATE AiFavoredItems
SET Value = 0 -- 25
WHERE ListType = 'ReligiousVictoryPseudoYields' and item = 'PSEUDOYIELD_GPP_PROPHET';



-------------------------------------------------------------------------------------------------------------------------
-- 길드로 도서관 과학+1, 도시화로 대학교 과학+2, 냉전으로 연구소 과학+4
--------------------------------------------------------------------------------------------------------------------------


INSERT INTO TraitModifiers 
		(TraitType, ModifierId)
VALUES	('TRAIT_LEADER_MAJOR_CIV', 'AI_SCIENCE_ERA_RENAISSANCE'),
		('TRAIT_LEADER_MAJOR_CIV', 'AI_SCIENCE_ERA_INDUSTRIAL'),
		('TRAIT_LEADER_MAJOR_CIV', 'AI_SCIENCE_ERA_MODERN');


INSERT INTO Modifiers
		(ModifierId, ModifierType, SubjectRequirementSetId)
VALUES	('AI_SCIENCE_ERA_RENAISSANCE', 'MODIFIER_PLAYER_CITIES_ATTACH_MODIFIER','DT_AI_NEED_CIVIC_GUILDS'),
		('AI_SCIENCE_ERA_RENAISSANCE_MODIFIER', 'MODIFIER_BUILDING_YIELD_CHANGE', null),
		
		('AI_SCIENCE_ERA_INDUSTRIAL', 'MODIFIER_PLAYER_CITIES_ATTACH_MODIFIER','DT_AI_NEED_CIVIC_URBANIZATION'),
		('AI_SCIENCE_ERA_INDUSTRIAL_MODIFIER', 'MODIFIER_BUILDING_YIELD_CHANGE', null),
		
		('AI_SCIENCE_ERA_MODERN', 'MODIFIER_PLAYER_CITIES_ATTACH_MODIFIER','DT_AI_NEED_CIVIC_COLD_WAR'),
		('AI_SCIENCE_ERA_MODERN_MODIFIER', 'MODIFIER_BUILDING_YIELD_CHANGE', null);



INSERT INTO ModifierArguments
		(ModifierId, Name, Value)
VALUES	('AI_SCIENCE_ERA_RENAISSANCE' , 'ModifierId' , 'AI_SCIENCE_ERA_RENAISSANCE_MODIFIER'),
		('AI_SCIENCE_ERA_RENAISSANCE_MODIFIER' , 'BuildingType' , 'BUILDING_LIBRARY'),
		('AI_SCIENCE_ERA_RENAISSANCE_MODIFIER' , 'YieldType'    , 'YIELD_SCIENCE'),
		('AI_SCIENCE_ERA_RENAISSANCE_MODIFIER' , 'Amount'       , 1),
		
		('AI_SCIENCE_ERA_INDUSTRIAL' , 'ModifierId' , 	 'AI_SCIENCE_ERA_INDUSTRIAL_MODIFIER'),
		('AI_SCIENCE_ERA_INDUSTRIAL_MODIFIER' , 'BuildingType' , 'BUILDING_UNIVERSITY'),
		('AI_SCIENCE_ERA_INDUSTRIAL_MODIFIER' , 'YieldType'    , 'YIELD_SCIENCE'),
		('AI_SCIENCE_ERA_INDUSTRIAL_MODIFIER' , 'Amount'       , 2),
	
		('AI_SCIENCE_ERA_MODERN' , 'ModifierId' , 	 'AI_SCIENCE_ERA_MODERN_MODIFIER'),
		('AI_SCIENCE_ERA_MODERN_MODIFIER' , 'BuildingType' , 'BUILDING_RESEARCH_LAB'),
		('AI_SCIENCE_ERA_MODERN_MODIFIER' , 'YieldType'    , 'YIELD_SCIENCE'),
		('AI_SCIENCE_ERA_MODERN_MODIFIER' , 'Amount'       , 4);


INSERT INTO RequirementSets 
		(RequirementSetId, RequirementSetType)
VALUES	('DT_AI_NEED_CIVIC_GUILDS',			'REQUIREMENTSET_TEST_ALL'),
		('DT_AI_NEED_CIVIC_URBANIZATION', 	'REQUIREMENTSET_TEST_ALL'),
		('DT_AI_NEED_CIVIC_COLD_WAR', 		'REQUIREMENTSET_TEST_ALL');

INSERT INTO RequirementSetRequirements 
		(RequirementSetId, RequirementId)
VALUES	('DT_AI_NEED_CIVIC_GUILDS',			'REQUIRES_AI_NEED_CIVIC_GUILDS'),
		('DT_AI_NEED_CIVIC_GUILDS',			'REQUIRES_PLAYER_IS_AI'),
		('DT_AI_NEED_CIVIC_URBANIZATION',	'REQUIRES_AI_NEED_CIVIC_URBANIZATION'),
		('DT_AI_NEED_CIVIC_URBANIZATION',	'REQUIRES_PLAYER_IS_AI'),
		('DT_AI_NEED_CIVIC_COLD_WAR',		'REQUIRES_AI_NEED_AI_NEED_CIVIC_COLD_WAR'),
		('DT_AI_NEED_CIVIC_COLD_WAR',		'REQUIRES_PLAYER_IS_AI');




--------------------------------------------------------------------------------------------------------------------------
-- AI는 곡창이 시대에 따라 신도시의 성장을 촉진
--------------------------------------------------------------------------------------------------------------------------

INSERT INTO TraitModifiers 
		(TraitType, ModifierId)
VALUES	('TRAIT_LEADER_MAJOR_CIV', 'AI_FOOD_ERA_RENAISSANCE'),
		('TRAIT_LEADER_MAJOR_CIV', 'AI_PRODUCTION_ERA_RENAISSANCE'),
		
		('TRAIT_LEADER_MAJOR_CIV', 'AI_FOOD_ERA_INDUSTRIAL'),
		('TRAIT_LEADER_MAJOR_CIV', 'AI_PRODUCTION_ERA_INDUSTRIAL'),
		
		('TRAIT_LEADER_MAJOR_CIV', 'AI_FOOD_ERA_MODERN'),
		('TRAIT_LEADER_MAJOR_CIV', 'AI_PRODUCTION_ERA_MODERN');


INSERT INTO Modifiers
		(ModifierId, ModifierType, SubjectRequirementSetId)
VALUES	('AI_FOOD_ERA_RENAISSANCE', 'MODIFIER_PLAYER_CITIES_ATTACH_MODIFIER','REQUIRES_AI_POPULATION_4'),
		('AI_FOOD_ERA_RENAISSANCE_MODIFIER', 'MODIFIER_BUILDING_YIELD_CHANGE', 'AI_NEED_CIVIC_GUILDS'),
		('AI_PRODUCTION_ERA_RENAISSANCE', 'MODIFIER_PLAYER_CITIES_ATTACH_MODIFIER','REQUIRES_AI_POPULATION_4'),
		('AI_PRODUCTION_ERA_RENAISSANCE_MODIFIER', 'MODIFIER_BUILDING_YIELD_CHANGE', 'AI_NEED_CIVIC_GUILDS'),
		
		('AI_FOOD_ERA_INDUSTRIAL', 'MODIFIER_PLAYER_CITIES_ATTACH_MODIFIER','REQUIRES_AI_POPULATION_7'),
		('AI_FOOD_ERA_INDUSTRIAL_MODIFIER', 'MODIFIER_BUILDING_YIELD_CHANGE', 'AI_NEED_CIVIC_URBANIZATION'),
		('AI_PRODUCTION_ERA_INDUSTRIAL', 'MODIFIER_PLAYER_CITIES_ATTACH_MODIFIER','REQUIRES_AI_POPULATION_7'),
		('AI_PRODUCTION_ERA_INDUSTRIAL_MODIFIER', 'MODIFIER_BUILDING_YIELD_CHANGE', 'AI_NEED_CIVIC_URBANIZATION'),
		
		('AI_FOOD_ERA_MODERN', 'MODIFIER_PLAYER_CITIES_ATTACH_MODIFIER','REQUIRES_AI_POPULATION_10'),
		('AI_FOOD_ERA_MODERN_MODIFIER', 'MODIFIER_BUILDING_YIELD_CHANGE', 'AI_NEED_CIVIC_COLD_WAR'),
		('AI_PRODUCTION_ERA_MODERN', 'MODIFIER_PLAYER_CITIES_ATTACH_MODIFIER','REQUIRES_AI_POPULATION_10'),
		('AI_PRODUCTION_ERA_MODERN_MODIFIER', 'MODIFIER_BUILDING_YIELD_CHANGE', 'AI_NEED_CIVIC_COLD_WAR');



INSERT INTO ModifierArguments
		(ModifierId, Name, Value)
VALUES	('AI_FOOD_ERA_RENAISSANCE' , 'ModifierId' , 'AI_FOOD_ERA_RENAISSANCE_MODIFIER'),
		('AI_FOOD_ERA_RENAISSANCE_MODIFIER' , 'BuildingType' , 'BUILDING_GRANARY'),
		('AI_FOOD_ERA_RENAISSANCE_MODIFIER' , 'YieldType'    , 'YIELD_FOOD'),
		('AI_FOOD_ERA_RENAISSANCE_MODIFIER' , 'Amount'       , 2),
		
		('AI_PRODUCTION_ERA_RENAISSANCE' , 'ModifierId' , 'AI_PRODUCTION_ERA_RENAISSANCE_MODIFIER'),
		('AI_PRODUCTION_ERA_RENAISSANCE_MODIFIER' , 'BuildingType' , 'BUILDING_GRANARY'),
		('AI_PRODUCTION_ERA_RENAISSANCE_MODIFIER' , 'YieldType'    , 'YIELD_PRODUCTION'),
		('AI_PRODUCTION_ERA_RENAISSANCE_MODIFIER' , 'Amount'       , 2),
		
		('AI_FOOD_ERA_INDUSTRIAL' , 'ModifierId' , 	 'AI_FOOD_ERA_INDUSTRIAL_MODIFIER'),
		('AI_FOOD_ERA_INDUSTRIAL_MODIFIER' , 'BuildingType' , 'BUILDING_GRANARY'),
		('AI_FOOD_ERA_INDUSTRIAL_MODIFIER' , 'YieldType'    , 'YIELD_FOOD'),
		('AI_FOOD_ERA_INDUSTRIAL_MODIFIER' , 'Amount'       , 3),
		
		('AI_PRODUCTION_ERA_INDUSTRIAL' , 'ModifierId' , 	 'AI_PRODUCTION_ERA_INDUSTRIAL_MODIFIER'),
		('AI_PRODUCTION_ERA_INDUSTRIAL_MODIFIER' , 'BuildingType' , 'BUILDING_GRANARY'),
		('AI_PRODUCTION_ERA_INDUSTRIAL_MODIFIER' , 'YieldType'    , 'YIELD_PRODUCTION'),
		('AI_PRODUCTION_ERA_INDUSTRIAL_MODIFIER' , 'Amount'       , 3),
		
		('AI_FOOD_ERA_MODERN' , 'ModifierId' , 	 'AI_FOOD_ERA_MODERN_MODIFIER'),
		('AI_FOOD_ERA_MODERN_MODIFIER' , 'BuildingType' , 'BUILDING_GRANARY'),
		('AI_FOOD_ERA_MODERN_MODIFIER' , 'YieldType'    , 'YIELD_FOOD'),
		('AI_FOOD_ERA_MODERN_MODIFIER' , 'Amount'       , 3),
		
		('AI_PRODUCTION_ERA_MODERN' , 'ModifierId' , 	 'AI_PRODUCTION_ERA_MODERN_MODIFIER'),
		('AI_PRODUCTION_ERA_MODERN_MODIFIER' , 'BuildingType' , 'BUILDING_GRANARY'),
		('AI_PRODUCTION_ERA_MODERN_MODIFIER' , 'YieldType'    , 'YIELD_PRODUCTION'),
		('AI_PRODUCTION_ERA_MODERN_MODIFIER' , 'Amount'       , 3);


INSERT INTO RequirementSets 
		(RequirementSetId, RequirementSetType)
VALUES	('REQUIRES_AI_POPULATION_4',	'REQUIREMENTSET_TEST_ALL'),
		('AI_NEED_CIVIC_GUILDS',		'REQUIREMENTSET_TEST_ALL'),
		('REQUIRES_AI_POPULATION_7', 	'REQUIREMENTSET_TEST_ALL'),
		('AI_NEED_CIVIC_URBANIZATION', 	'REQUIREMENTSET_TEST_ALL'),
		('REQUIRES_AI_POPULATION_10', 	'REQUIREMENTSET_TEST_ALL'),
		('AI_NEED_CIVIC_COLD_WAR', 		'REQUIREMENTSET_TEST_ALL');

INSERT INTO RequirementSetRequirements 
		(RequirementSetId, RequirementId)
VALUES	('REQUIRES_AI_POPULATION_4',	'REQUIRES_CITY_HAS_LESS_POPULATION_4'),
		('REQUIRES_AI_POPULATION_4',	'REQUIRES_PLAYER_IS_AI'),
		('REQUIRES_AI_POPULATION_4',	'CITY_IS_ORIGINAL_OWNER_REQUIREMENTS'),
		('AI_NEED_CIVIC_GUILDS',		'REQUIRES_AI_NEED_CIVIC_GUILDS'),
		('AI_NEED_CIVIC_GUILDS',		'REQUIRES_PLAYER_IS_AI'),
		('AI_NEED_CIVIC_GUILDS',		'CITY_IS_ORIGINAL_OWNER_REQUIREMENTS'),

		('REQUIRES_AI_POPULATION_7',	'REQUIRES_CITY_HAS_LESS_POPULATION_7'),
		('REQUIRES_AI_POPULATION_7', 	'REQUIRES_PLAYER_IS_AI'),
		('REQUIRES_AI_POPULATION_7', 	'CITY_IS_ORIGINAL_OWNER_REQUIREMENTS'),
		('AI_NEED_CIVIC_URBANIZATION',	'REQUIRES_AI_NEED_CIVIC_URBANIZATION'),
		('AI_NEED_CIVIC_URBANIZATION',	'REQUIRES_PLAYER_IS_AI'),
		('AI_NEED_CIVIC_URBANIZATION',	'CITY_IS_ORIGINAL_OWNER_REQUIREMENTS'),
		
		('REQUIRES_AI_POPULATION_10', 	'REQUIRES_CITY_HAS_LESS_POPULATION_10'),
		('REQUIRES_AI_POPULATION_10', 	'REQUIRES_PLAYER_IS_AI'),
		('REQUIRES_AI_POPULATION_10', 	'CITY_IS_ORIGINAL_OWNER_REQUIREMENTS'),
		('AI_NEED_CIVIC_COLD_WAR',		'REQUIRES_AI_NEED_AI_NEED_CIVIC_COLD_WAR'),
		('AI_NEED_CIVIC_COLD_WAR',		'REQUIRES_PLAYER_IS_AI'),
		('AI_NEED_CIVIC_COLD_WAR',		'CITY_IS_ORIGINAL_OWNER_REQUIREMENTS');


INSERT INTO Requirements
		(RequirementId, RequirementType, Inverse)
VALUES	('REQUIRES_CITY_HAS_LESS_POPULATION_4',	'REQUIREMENT_CITY_HAS_X_POPULATION', 1),
		('REQUIRES_CITY_HAS_LESS_POPULATION_7',	'REQUIREMENT_CITY_HAS_X_POPULATION', 1),
		('REQUIRES_CITY_HAS_LESS_POPULATION_10','REQUIREMENT_CITY_HAS_X_POPULATION', 1);
		

INSERT INTO Requirements
		(RequirementId, RequirementType)
VALUES	('REQUIRES_AI_NEED_CIVIC_GUILDS', 			'REQUIREMENT_PLAYER_HAS_CIVIC'),
		('REQUIRES_AI_NEED_CIVIC_URBANIZATION', 	'REQUIREMENT_PLAYER_HAS_CIVIC'),
		('REQUIRES_AI_NEED_AI_NEED_CIVIC_COLD_WAR',	'REQUIREMENT_PLAYER_HAS_CIVIC');
		
INSERT INTO RequirementArguments
		(RequirementId,	Name, Value)
VALUES	('REQUIRES_CITY_HAS_LESS_POPULATION_4',	'Amount', 5),
		('REQUIRES_CITY_HAS_LESS_POPULATION_7',	'Amount', 8),
		('REQUIRES_CITY_HAS_LESS_POPULATION_10','Amount', 11),
		
		('REQUIRES_AI_NEED_CIVIC_GUILDS',			'CivicType', 'CIVIC_GUILDS'),
		('REQUIRES_AI_NEED_CIVIC_URBANIZATION',		'CivicType', 'CIVIC_URBANIZATION'),
		('REQUIRES_AI_NEED_AI_NEED_CIVIC_COLD_WAR',	'CivicType', 'CIVIC_COLD_WAR');
		
	
--------------------------------------------------------------------------------------------------------------------------
-- 스핑크스 건설입지 통제
--------------------------------------------------------------------------------------------------------------------------


DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_SPHINX' and TerrainType = 'TERRAIN_PLAINS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_SPHINX' and TerrainType = 'TERRAIN_GRASS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_SPHINX' and TerrainType = 'TERRAIN_GRASS_HILLS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_SPHINX' and TerrainType = 'TERRAIN_PLAINS_HILLS');



INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_PLAINS_IMPROVEMENT_SPHINX'),
			('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_GRASS_IMPROVEMENT_SPHINX'),
			('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_PLAINS_HILLS_IMPROVEMENT_SPHINX'),
			('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_GRASS_HILLS_IMPROVEMENT_SPHINX');

INSERT INTO	Modifiers	
			(ModifierId,								ModifierType,												SubjectRequirementSetId)
VALUES		('TERRAIN_PLAINS_IMPROVEMENT_SPHINX',		'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TERRAIN_GRASS_IMPROVEMENT_SPHINX',		'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TERRAIN_PLAINS_HILLS_IMPROVEMENT_SPHINX',	'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_SPHINX',	'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI');

INSERT INTO	ModifierArguments
			(ModifierId,								Name,			Value)
VALUES		('TERRAIN_PLAINS_IMPROVEMENT_SPHINX',	'TerrainType',		'TERRAIN_PLAINS'),
			('TERRAIN_PLAINS_IMPROVEMENT_SPHINX',	'ImprovementType',	'IMPROVEMENT_SPHINX'),
			
			('TERRAIN_GRASS_IMPROVEMENT_SPHINX',	'TerrainType',		'TERRAIN_GRASS'),
			('TERRAIN_GRASS_IMPROVEMENT_SPHINX',	'ImprovementType',	'IMPROVEMENT_SPHINX'),
			
			('TERRAIN_PLAINS_HILLS_IMPROVEMENT_SPHINX',	'TerrainType',		'TERRAIN_PLAINS_HILLS'),
			('TERRAIN_PLAINS_HILLS_IMPROVEMENT_SPHINX',	'ImprovementType',	'IMPROVEMENT_SPHINX'),
			
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_SPHINX',	'TerrainType',		'TERRAIN_GRASS_HILLS'),
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_SPHINX',	'ImprovementType',	'IMPROVEMENT_SPHINX');
			





------------------------------------
-- 두툰AI 2025 추가 변경
------------------------------------


--------------------------------------------------------------------------------------------------------------------------
-- ◆ AI에게 공성추, 보병, 헬리콥터 허용. (삭제완료)
--------------------------------------------------------------------------------------------------------------------------	
		
--------------------------------------------------------------------------------------------------------------------------
-- ◆ 비상전쟁 선호도 소폭감소 (삭제완료)
--------------------------------------------------------------------------------------------------------------------------			


--------------------------------------------------------------------------------------------------------------------------
-- ◆ 지구온난화에 요구되는 CO2량 8→6배
--------------------------------------------------------------------------------------------------------------------------

UPDATE Maps_XP2 SET CO2For1DegreeTempRise = CO2For1DegreeTempRise * 5;


--------------------------------------------------------------------------------------------------------------------------
-- ◆ 주요문명의 전투방식을 야만인의 전투방식과 일치시킴 (강화)
--------------------------------------------------------------------------------------------------------------------------			

DELETE FROM AiFavoredItems	WHERE ListType = 'Default Tactical' and Item = 'Leader Formation';
DELETE FROM AiFavoredItems	WHERE ListType = 'Default Tactical' and Item = 'Make Military Formation';
DELETE FROM AiFavoredItems	WHERE ListType = 'Default Tactical' and Item = 'Heal';
DELETE FROM AiFavoredItems	WHERE ListType = 'Default Tactical' and Item = 'Move to Safety';
DELETE FROM AiFavoredItems	WHERE ListType = 'Default Tactical' and Item = 'Wander';
DELETE FROM AiFavoredItems	WHERE ListType = 'Default Tactical' and Item = 'Support Formation';

INSERT INTO AiFavoredItems
			(ListType, Item)
VALUES		('Default Tactical','Barbarian Rampage'),
			('Default Tactical','Plunder Trader'),
			('Minor Civ Tactical','Barbarian Rampage'),
			('Minor Civ Tactical','Plunder Trader');
			

--------------------------------------------------------------------------------------------------------------------------
-- ◆ AI가 대공포 더 잘 뽑도록 유도
--------------------------------------------------------------------------------------------------------------------------			

INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'AI_ANTIAIR_GUN_PRODUCTION'),
			('TRAIT_LEADER_MAJOR_CIV',	'AI_MOBILE_SAM_PRODUCTION');

INSERT INTO	Modifiers	
			(ModifierId,					ModifierType,									SubjectRequirementSetId)
VALUES		('AI_ANTIAIR_GUN_PRODUCTION',	'MODIFIER_PLAYER_UNITS_ADJUST_UNIT_PRODUCTION',	'PLAYER_IS_AI'),
			('AI_MOBILE_SAM_PRODUCTION',	'MODIFIER_PLAYER_UNITS_ADJUST_UNIT_PRODUCTION',	'PLAYER_IS_AI');

INSERT INTO	ModifierArguments	
			(ModifierId,					Name,			Value)
VALUES		('AI_ANTIAIR_GUN_PRODUCTION',	'UnitType',		'UNIT_ANTIAIR_GUN'),
			('AI_ANTIAIR_GUN_PRODUCTION',	'Amount',		100),
			('AI_MOBILE_SAM_PRODUCTION',	'UnitType',		'UNIT_MOBILE_SAM'),
			('AI_MOBILE_SAM_PRODUCTION',	'Amount',		100);


INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'AI_ANTIAIR_GUN_DISCOUNT'),
			('TRAIT_LEADER_MAJOR_CIV',	'AI_MOBILE_SAM_DISCOUNT');

INSERT INTO	Modifiers	
			(ModifierId,				ModifierType,										SubjectRequirementSetId)
VALUES		('AI_ANTIAIR_GUN_DISCOUNT',	'MODIFIER_PLAYER_CITIES_ADJUST_UNIT_PURCHASE_COST',	'PLAYER_IS_AI'),
			('AI_MOBILE_SAM_DISCOUNT',	'MODIFIER_PLAYER_CITIES_ADJUST_UNIT_PURCHASE_COST',	'PLAYER_IS_AI');

INSERT INTO	ModifierArguments	
			(ModifierId,					Name,			Value)
VALUES		('AI_ANTIAIR_GUN_DISCOUNT',		'UnitType',		'UNIT_ANTIAIR_GUN'),
			('AI_ANTIAIR_GUN_DISCOUNT',		'Amount',		50),
			('AI_MOBILE_SAM_DISCOUNT',		'UnitType',		'UNIT_MOBILE_SAM'),
			('AI_MOBILE_SAM_DISCOUNT',		'Amount',		50);


--------------------------------------------------------------------------------------------------------------------------
-- ◆ AI가 요새를 초원과 평원에 건설하지 못하도록 조정
--------------------------------------------------------------------------------------------------------------------------			

DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_FORT' and TerrainType = 'TERRAIN_PLAINS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_FORT' and TerrainType = 'TERRAIN_GRASS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_FORT' and TerrainType = 'TERRAIN_GRASS_HILLS');
DELETE From Improvement_ValidTerrains
WHERE (ImprovementType = 'IMPROVEMENT_FORT' and TerrainType = 'TERRAIN_PLAINS_HILLS');


INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_PLAINS_IMPROVEMENT_FORT'),
			('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_GRASS_IMPROVEMENT_FORT'),
			('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_PLAINS_HILLS_IMPROVEMENT_FORT'),
			('TRAIT_LEADER_MAJOR_CIV',	'TERRAIN_GRASS_HILLS_IMPROVEMENT_FORT');

INSERT INTO	Modifiers	
			(ModifierId,						ModifierType,												SubjectRequirementSetId)
VALUES		('TERRAIN_PLAINS_IMPROVEMENT_FORT',	'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TERRAIN_GRASS_IMPROVEMENT_FORT',	'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TERRAIN_PLAINS_HILLS_IMPROVEMENT_FORT',	'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI'),
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_FORT',	'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'PLAYER_IS_NOT_AI');
			
INSERT INTO	ModifierArguments
			(ModifierId,								Name,			Value)
VALUES		('TERRAIN_PLAINS_IMPROVEMENT_FORT',	'TerrainType',		'TERRAIN_PLAINS'),
			('TERRAIN_PLAINS_IMPROVEMENT_FORT',	'ImprovementType',	'IMPROVEMENT_FORT'),
			
			('TERRAIN_GRASS_IMPROVEMENT_FORT',	'TerrainType',		'TERRAIN_GRASS'),
			('TERRAIN_GRASS_IMPROVEMENT_FORT',	'ImprovementType',	'IMPROVEMENT_FORT'),

			('TERRAIN_PLAINS_HILLS_IMPROVEMENT_FORT',	'TerrainType',		'TERRAIN_PLAINS_HILLS'),
			('TERRAIN_PLAINS_HILLS_IMPROVEMENT_FORT',	'ImprovementType',	'IMPROVEMENT_FORT'),
			
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_FORT',	'TerrainType',		'TERRAIN_GRASS_HILLS'),
			('TERRAIN_GRASS_HILLS_IMPROVEMENT_FORT',	'ImprovementType',	'IMPROVEMENT_FORT');



--------------------------------------------------------------------------------------------------------------------------
-- AI의 도심부 상대 전투력을 황금기 보너스로 적용.
-- ◆ 기본적으로 AI가 도심부 공격시 전투력+10, 플레이어 도심부 방어시 전투력+10 (플레이어 상대로 +0)
-- ◆ 펜붓목, 자탐, 전도사, 기념비성으로 AI 도심부 공격시 전투력+5 (AI끼리 +15, 플레이어 상대로 +5)
-- ◆ 여용있, 주화개혁, 증심박, 전투준비으로 AI 도심부 공격시 전투력+10 (AI끼리 +20, 플레이어 상대로 +10)
-- ◆ 그 이후 시대로 AI 도심부 공격시 전투력 +15 (AI끼리 +25, 플레이어 상대로 +15)

-- 도심부 방어 관련 수식어
-- MODIFIER_PLAYER_CITIES_ADJUST_INNER_DEFENSE 빅토르 1진급, 궁전의 도심부방어력 추가
-- MODIFIER_PLAYER_CITIES_ADJUST_OUTER_DEFENSE (보루 정책카드 ModifierType) (중첩되므로 삭제하는게 맞다.)
-- MODIFIER_PLAYER_CITIES_ADJUST_RANGED_STRIKE (보루 정책카드 ModifierType)

-- 도심부 공격 관련 수식어
-- UNIT_ATTACKING_DISTRICT_REQUIREMENTS (히파스피스트 SubjectRequirementSetId)
-- PLAYER_IS_ATTACKER_REQUIREMENTS (시가전, 무자비 RequirementId)
-- DEFENDER_IS_OCCUPYING_DISTRICT_REQUIREMENT (시가전, 무자비 RequirementId)
-- REQUIREMENT_PLOT_HAS_ANY_DISTRICT (시가전, 무자비 RequirementType)
--------------------------------------------------------------------------------------------------------------------------


-- 플레이어의 INNER DEFFENSE +10 (왕실근위병)보너스 적용. 주둔지도 전투력+10 올라가는 것을 확인함.

INSERT INTO TraitModifiers
		(TraitType, ModifierId)
VALUES	('TRAIT_LEADER_MAJOR_CIV', 'PLAYER_INNER_DEFENSE_BONUS_1');

INSERT INTO Modifiers
		(ModifierId, ModifierType, OwnerRequirementSetId)
VALUES	('PLAYER_INNER_DEFENSE_BONUS_1', 'MODIFIER_PLAYER_CITIES_ATTACH_MODIFIER', 'PLAYER_IS_NOT_AI');

INSERT INTO Modifiers	
		(ModifierId, ModifierType)
VALUES	('PLAYER_INNER_DEFENSE_BONUS_1_MODIFIER', 'MODIFIER_PLAYER_CITIES_ADJUST_INNER_DEFENSE');

INSERT INTO ModifierArguments
		(ModifierId, Name, Value)
VALUES	('PLAYER_INNER_DEFENSE_BONUS_1',			'ModifierId',	'PLAYER_INNER_DEFENSE_BONUS_1_MODIFIER'),
		('PLAYER_INNER_DEFENSE_BONUS_1_MODIFIER',	'Amount',		10);




-- AI의 도심부 공격 +10 보너스 적용.

INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'AI_SIEGE_BONUS_1'),
			('MINOR_CIV_DEFAULT_TRAIT', 'AI_SIEGE_BONUS_1');
			
INSERT INTO	Modifiers	
			(ModifierId,				ModifierType,							SubjectRequirementSetId)
VALUES		('AI_SIEGE_BONUS_1',		'MODIFIER_PLAYER_UNITS_GRANT_ABILITY', 	'PLAYER_IS_AI');

INSERT INTO	ModifierArguments	
			(ModifierId,			Name,			Value)
VALUES		('AI_SIEGE_BONUS_1',	'AbilityType',	'MODIFIER_AI_SIEGE_BONUS_1');

INSERT INTO UnitAbilities
			(UnitAbilityType, Inactive)
VALUES		('MODIFIER_AI_SIEGE_BONUS_1',	1);
			
INSERT INTO UnitAbilityModifiers
			(UnitAbilityType, 				ModifierId)
VALUES		('MODIFIER_AI_SIEGE_BONUS_1',	'ID_AI_AI_SIEGE_BONUS_1');
			
INSERT INTO	Types
			(Type,	Kind)
VALUES		('MODIFIER_AI_SIEGE_BONUS_1',	'KIND_ABILITY');

INSERT INTO TypeTags
			(Type,	Tag)
VALUES		('MODIFIER_AI_SIEGE_BONUS_1',	'CLASS_RECON'),
			('MODIFIER_AI_SIEGE_BONUS_1',	'CLASS_MELEE'),
			('MODIFIER_AI_SIEGE_BONUS_1',	'CLASS_RANGED'),
			('MODIFIER_AI_SIEGE_BONUS_1',	'CLASS_SIEGE'),
			('MODIFIER_AI_SIEGE_BONUS_1',	'CLASS_HEAVY_CAVALRY'),
			('MODIFIER_AI_SIEGE_BONUS_1',	'CLASS_LIGHT_CAVALRY'),
			('MODIFIER_AI_SIEGE_BONUS_1',	'CLASS_RANGED_CAVALRY'),
			('MODIFIER_AI_SIEGE_BONUS_1',	'CLASS_ANTI_CAVALRY'),
			('MODIFIER_AI_SIEGE_BONUS_1',	'CLASS_HEAVY_CHARIOT'),
			('MODIFIER_AI_SIEGE_BONUS_1',	'CLASS_LIGHT_CHARIOT'),
			('MODIFIER_AI_SIEGE_BONUS_1',	'CLASS_NAVAL_MELEE'),
			('MODIFIER_AI_SIEGE_BONUS_1',	'CLASS_NAVAL_RANGED'),
			('MODIFIER_AI_SIEGE_BONUS_1',	'CLASS_NAVAL_RAIDER'),
			('MODIFIER_AI_SIEGE_BONUS_1',	'CLASS_AIRCRAFT'),
			('MODIFIER_AI_SIEGE_BONUS_1',	'CLASS_WARRIOR_MONK'),
			('MODIFIER_AI_SIEGE_BONUS_1',	'CLASS_LAHORE_NIHANG');
			
INSERT INTO	Modifiers	
			(ModifierId,				ModifierType,							SubjectRequirementSetId)
VALUES		('ID_AI_AI_SIEGE_BONUS_1',	'MODIFIER_UNIT_ADJUST_COMBAT_STRENGTH',	'DT_AI_IS_ATTACKER_DISTRICT');

INSERT INTO	ModifierArguments	
			(ModifierId,				Name,		Value)
VALUES		('ID_AI_AI_SIEGE_BONUS_1',	'Amount',	10);

--

INSERT INTO RequirementSets 
		(RequirementSetId, RequirementSetType)
VALUES	('DT_AI_IS_ATTACKER_DISTRICT',	'REQUIREMENTSET_TEST_ALL');

INSERT INTO RequirementSetRequirements 
		(RequirementSetId, RequirementId)
VALUES	('DT_AI_IS_ATTACKER_DISTRICT',	'PLAYER_IS_ATTACKER_REQUIREMENTS'),
		('DT_AI_IS_ATTACKER_DISTRICT',	'OPPONENT_IS_DISTRICT');



-- 펜붓목, 자탐, 전도사, 기념비성으로 AI 도심부 공격시 전투력+5


INSERT INTO CommemorationModifiers
		(CommemorationType, ModifierId)
VALUES	('COMMEMORATION_SCIENTIFIC', 		'AI_SIEGE_BONUS_2'),
		('COMMEMORATION_CULTURAL',	 		'AI_SIEGE_BONUS_2'),
		('COMMEMORATION_INFRASTRUCTURE', 	'AI_SIEGE_BONUS_2'),
		('COMMEMORATION_RELIGIOUS', 		'AI_SIEGE_BONUS_2');

INSERT INTO	Modifiers	
			(ModifierId,			ModifierType,							SubjectRequirementSetId)
VALUES		('AI_SIEGE_BONUS_2',	'MODIFIER_PLAYER_UNITS_GRANT_ABILITY', 	'PLAYER_IS_AI');

INSERT INTO	ModifierArguments	
			(ModifierId,			Name,			Value)
VALUES		('AI_SIEGE_BONUS_2',	'AbilityType',	'MODIFIER_AI_SIEGE_BONUS_2');

INSERT INTO UnitAbilities
			(UnitAbilityType, Inactive)
VALUES		('MODIFIER_AI_SIEGE_BONUS_2',	1);
			
INSERT INTO UnitAbilityModifiers
			(UnitAbilityType, 				ModifierId)
VALUES		('MODIFIER_AI_SIEGE_BONUS_2',	'ID_AI_AI_SIEGE_BONUS_2');
			
INSERT INTO	Types
			(Type,	Kind)
VALUES		('MODIFIER_AI_SIEGE_BONUS_2',	'KIND_ABILITY');

INSERT INTO TypeTags
			(Type,	Tag)
VALUES		('MODIFIER_AI_SIEGE_BONUS_2',	'CLASS_RECON'),
			('MODIFIER_AI_SIEGE_BONUS_2',	'CLASS_MELEE'),
			('MODIFIER_AI_SIEGE_BONUS_2',	'CLASS_RANGED'),
			('MODIFIER_AI_SIEGE_BONUS_2',	'CLASS_SIEGE'),
			('MODIFIER_AI_SIEGE_BONUS_2',	'CLASS_HEAVY_CAVALRY'),
			('MODIFIER_AI_SIEGE_BONUS_2',	'CLASS_LIGHT_CAVALRY'),
			('MODIFIER_AI_SIEGE_BONUS_2',	'CLASS_RANGED_CAVALRY'),
			('MODIFIER_AI_SIEGE_BONUS_2',	'CLASS_ANTI_CAVALRY'),
			('MODIFIER_AI_SIEGE_BONUS_2',	'CLASS_HEAVY_CHARIOT'),
			('MODIFIER_AI_SIEGE_BONUS_2',	'CLASS_LIGHT_CHARIOT'),
			('MODIFIER_AI_SIEGE_BONUS_2',	'CLASS_NAVAL_MELEE'),
			('MODIFIER_AI_SIEGE_BONUS_2',	'CLASS_NAVAL_RANGED'),
			('MODIFIER_AI_SIEGE_BONUS_2',	'CLASS_NAVAL_RAIDER'),
			('MODIFIER_AI_SIEGE_BONUS_2',	'CLASS_AIRCRAFT'),
			('MODIFIER_AI_SIEGE_BONUS_2',	'CLASS_WARRIOR_MONK'),
			('MODIFIER_AI_SIEGE_BONUS_2',	'CLASS_LAHORE_NIHANG');
			
INSERT INTO	Modifiers	
			(ModifierId,				ModifierType,							SubjectRequirementSetId)
VALUES		('ID_AI_AI_SIEGE_BONUS_2',	'MODIFIER_UNIT_ADJUST_COMBAT_STRENGTH',	'DT_AI_IS_ATTACKER_DISTRICT');

INSERT INTO	ModifierArguments	
			(ModifierId,				Name,		Value)
VALUES		('ID_AI_AI_SIEGE_BONUS_2',	'Amount',	5);





-- 여용있, 주화개혁, 증심박, 전투준비로 AI 도심부 공격시 전투력+10


INSERT INTO CommemorationModifiers
		(CommemorationType, ModifierId)
VALUES	('COMMEMORATION_EXPLORATION', 		'AI_SIEGE_BONUS_3'),
		('COMMEMORATION_ECONOMIC',	 		'AI_SIEGE_BONUS_3'),
		('COMMEMORATION_INDUSTRIAL', 		'AI_SIEGE_BONUS_3'),
		('COMMEMORATION_MILITARY', 			'AI_SIEGE_BONUS_3');

INSERT INTO	Modifiers	
			(ModifierId,			ModifierType,							SubjectRequirementSetId)
VALUES		('AI_SIEGE_BONUS_3',	'MODIFIER_PLAYER_UNITS_GRANT_ABILITY', 	'PLAYER_IS_AI');

INSERT INTO	ModifierArguments	
			(ModifierId,			Name,			Value)
VALUES		('AI_SIEGE_BONUS_3',	'AbilityType',	'MODIFIER_AI_SIEGE_BONUS_3');

INSERT INTO UnitAbilities
			(UnitAbilityType, Inactive)
VALUES		('MODIFIER_AI_SIEGE_BONUS_3',	1);
			
INSERT INTO UnitAbilityModifiers
			(UnitAbilityType, 				ModifierId)
VALUES		('MODIFIER_AI_SIEGE_BONUS_3',	'ID_AI_AI_SIEGE_BONUS_3');
			
INSERT INTO	Types
			(Type,	Kind)
VALUES		('MODIFIER_AI_SIEGE_BONUS_3',	'KIND_ABILITY');

INSERT INTO TypeTags
			(Type,	Tag)
VALUES		('MODIFIER_AI_SIEGE_BONUS_3',	'CLASS_RECON'),
			('MODIFIER_AI_SIEGE_BONUS_3',	'CLASS_MELEE'),
			('MODIFIER_AI_SIEGE_BONUS_3',	'CLASS_RANGED'),
			('MODIFIER_AI_SIEGE_BONUS_3',	'CLASS_SIEGE'),
			('MODIFIER_AI_SIEGE_BONUS_3',	'CLASS_HEAVY_CAVALRY'),
			('MODIFIER_AI_SIEGE_BONUS_3',	'CLASS_LIGHT_CAVALRY'),
			('MODIFIER_AI_SIEGE_BONUS_3',	'CLASS_RANGED_CAVALRY'),
			('MODIFIER_AI_SIEGE_BONUS_3',	'CLASS_ANTI_CAVALRY'),
			('MODIFIER_AI_SIEGE_BONUS_3',	'CLASS_HEAVY_CHARIOT'),
			('MODIFIER_AI_SIEGE_BONUS_3',	'CLASS_LIGHT_CHARIOT'),
			('MODIFIER_AI_SIEGE_BONUS_3',	'CLASS_NAVAL_MELEE'),
			('MODIFIER_AI_SIEGE_BONUS_3',	'CLASS_NAVAL_RANGED'),
			('MODIFIER_AI_SIEGE_BONUS_3',	'CLASS_NAVAL_RAIDER'),
			('MODIFIER_AI_SIEGE_BONUS_3',	'CLASS_AIRCRAFT'),
			('MODIFIER_AI_SIEGE_BONUS_3',	'CLASS_WARRIOR_MONK'),
			('MODIFIER_AI_SIEGE_BONUS_3',	'CLASS_LAHORE_NIHANG');
			
INSERT INTO	Modifiers	
			(ModifierId,				ModifierType,							SubjectRequirementSetId)
VALUES		('ID_AI_AI_SIEGE_BONUS_3',	'MODIFIER_UNIT_ADJUST_COMBAT_STRENGTH',	'DT_AI_IS_ATTACKER_DISTRICT');

INSERT INTO	ModifierArguments	
			(ModifierId,				Name,		Value)
VALUES		('ID_AI_AI_SIEGE_BONUS_3',	'Amount',	10);




-- 나머지로 전투력+15

INSERT INTO CommemorationModifiers
		(CommemorationType, ModifierId)
VALUES	('COMMEMORATION_TOURISM', 			'AI_SIEGE_BONUS_4'),
		('COMMEMORATION_ESPIONAGE',	 		'AI_SIEGE_BONUS_4'),
		('COMMEMORATION_AERONAUTICAL', 		'AI_SIEGE_BONUS_4'),
		('COMMEMORATION_AUTOMATON', 		'AI_SIEGE_BONUS_4');

INSERT INTO	Modifiers	
			(ModifierId,			ModifierType,							SubjectRequirementSetId)
VALUES		('AI_SIEGE_BONUS_4',	'MODIFIER_PLAYER_UNITS_GRANT_ABILITY', 	'PLAYER_IS_AI');

INSERT INTO	ModifierArguments	
			(ModifierId,			Name,			Value)
VALUES		('AI_SIEGE_BONUS_4',	'AbilityType',	'MODIFIER_AI_SIEGE_BONUS_4');

INSERT INTO UnitAbilities
			(UnitAbilityType, Inactive)
VALUES		('MODIFIER_AI_SIEGE_BONUS_4',	1);
			
INSERT INTO UnitAbilityModifiers
			(UnitAbilityType, 				ModifierId)
VALUES		('MODIFIER_AI_SIEGE_BONUS_4',	'ID_AI_AI_SIEGE_BONUS_4');
			
INSERT INTO	Types
			(Type,	Kind)
VALUES		('MODIFIER_AI_SIEGE_BONUS_4',	'KIND_ABILITY');

INSERT INTO TypeTags
			(Type,	Tag)
VALUES		('MODIFIER_AI_SIEGE_BONUS_4',	'CLASS_RECON'),
			('MODIFIER_AI_SIEGE_BONUS_4',	'CLASS_MELEE'),
			('MODIFIER_AI_SIEGE_BONUS_4',	'CLASS_RANGED'),
			('MODIFIER_AI_SIEGE_BONUS_4',	'CLASS_SIEGE'),
			('MODIFIER_AI_SIEGE_BONUS_4',	'CLASS_HEAVY_CAVALRY'),
			('MODIFIER_AI_SIEGE_BONUS_4',	'CLASS_LIGHT_CAVALRY'),
			('MODIFIER_AI_SIEGE_BONUS_4',	'CLASS_RANGED_CAVALRY'),
			('MODIFIER_AI_SIEGE_BONUS_4',	'CLASS_ANTI_CAVALRY'),
			('MODIFIER_AI_SIEGE_BONUS_4',	'CLASS_HEAVY_CHARIOT'),
			('MODIFIER_AI_SIEGE_BONUS_4',	'CLASS_LIGHT_CHARIOT'),
			('MODIFIER_AI_SIEGE_BONUS_4',	'CLASS_NAVAL_MELEE'),
			('MODIFIER_AI_SIEGE_BONUS_4',	'CLASS_NAVAL_RANGED'),
			('MODIFIER_AI_SIEGE_BONUS_4',	'CLASS_NAVAL_RAIDER'),
			('MODIFIER_AI_SIEGE_BONUS_4',	'CLASS_AIRCRAFT'),
			('MODIFIER_AI_SIEGE_BONUS_4',	'CLASS_WARRIOR_MONK'),
			('MODIFIER_AI_SIEGE_BONUS_4',	'CLASS_LAHORE_NIHANG');
			
INSERT INTO	Modifiers	
			(ModifierId,				ModifierType,							SubjectRequirementSetId)
VALUES		('ID_AI_AI_SIEGE_BONUS_4',	'MODIFIER_UNIT_ADJUST_COMBAT_STRENGTH',	'DT_AI_IS_ATTACKER_DISTRICT');

INSERT INTO	ModifierArguments	
			(ModifierId,				Name,		Value)
VALUES		('ID_AI_AI_SIEGE_BONUS_4',	'Amount',	15);



--------------------------------------------------------------------------------------------------------------------------
-- AI도시의 인구가 16 이상이면 영토가 더 이상 확장되지 않음 (AI의 신규 도시도 영토를 골고루 확보 할 수 있도록 유도)
-- MODIFIER_SINGLE_CITY_CULTURE_BORDER_EXPANSION
-- CITY_HAS_3_SPECIALTY_DISTRICTS_REQUIREMENTS (3개이상)
-- REQUIRES_CITY_HAS_3_SPECIALTY_DISTRICTS
-- REQUIREMENT_CITY_HAS_X_SPECIALTY_DISTRICTS
-- MODIFIER_PLAYER_CITIES_NO_CULTURE_BORDER_EXPANSION
--------------------------------------------------------------------------------------------------------------------------



INSERT INTO	TraitModifiers	
			(TraitType,					ModifierId)
VALUES		('TRAIT_LEADER_MAJOR_CIV',	'AI_SUPPRESS_BORDER_EXPANSION');
			
INSERT INTO	Modifiers	
			(ModifierId,						ModifierType,											SubjectRequirementSetId)
VALUES		('AI_SUPPRESS_BORDER_EXPANSION',	'MODIFIER_PLAYER_CITIES_NO_CULTURE_BORDER_EXPANSION', 	'DT_AI_CITY_HAS_16POP_REQUIREMENTS');


INSERT INTO RequirementSets	
			(RequirementSetId,					 		RequirementSetType)
VALUES		('DT_AI_CITY_HAS_16POP_REQUIREMENTS', 		'REQUIREMENTSET_TEST_ALL');

INSERT INTO RequirementSetRequirements	
			(RequirementSetId,							RequirementId)
VALUES		('DT_AI_CITY_HAS_16POP_REQUIREMENTS', 		'REQUIRES_PLAYER_IS_AI'),
			('DT_AI_CITY_HAS_16POP_REQUIREMENTS', 		'DT_REQUIRES_AI_CITY_HAS_16POP_REQUIREMENTS');

INSERT INTO Requirements	
			(RequirementId,										RequirementType)
VALUES		('DT_REQUIRES_AI_CITY_HAS_16POP_REQUIREMENTS',		'REQUIREMENT_CITY_HAS_X_POPULATION');
				
INSERT INTO RequirementArguments	
			(RequirementId, Name, Value)
VALUES		('DT_REQUIRES_AI_CITY_HAS_16POP_REQUIREMENTS',	'Amount', 16);

