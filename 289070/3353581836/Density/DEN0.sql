-- DEN0
-- Author: james_pham
-- DateCreated: 24-Oct-24 11:13:51 PM
--------------------------------------------------------------
-- Max Per Major Civilization
UPDATE GlobalParameters SET Value = 2 WHERE Name = 'BARBARIAN_CAMP_MAX_PER_MAJOR_CIV';  -- Level 0

-- Minimum Distance to Another Camp
UPDATE GlobalParameters SET Value = 8 WHERE Name = 'BARBARIAN_CAMP_MINIMUM_DISTANCE_ANOTHER_CAMP';  -- Level 0

-- Minimum Distance to City
UPDATE GlobalParameters SET Value = 5 WHERE Name = 'BARBARIAN_CAMP_MINIMUM_DISTANCE_CITY';  -- Level 0
