-- DEN5
-- Author: james_pham
-- DateCreated: 24-Oct-24 11:14:01 PM
--------------------------------------------------------------
-- Max Per Major Civilization
UPDATE GlobalParameters SET Value = 50 WHERE Name = 'BARBARIAN_CAMP_MAX_PER_MAJOR_CIV'; -- Level 5

-- Minimum Distance to Another Camp
UPDATE GlobalParameters SET Value = 1 WHERE Name = 'BARBARIAN_CAMP_MINIMUM_DISTANCE_ANOTHER_CAMP';  -- Level 5

-- Minimum Distance to City
UPDATE GlobalParameters SET Value = 2 WHERE Name = 'BARBARIAN_CAMP_MINIMUM_DISTANCE_CITY';  -- Level 5
