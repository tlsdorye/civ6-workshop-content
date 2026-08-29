-- DEN3
-- Author: james_pham
-- DateCreated: 24-Oct-24 11:13:39 PM
--------------------------------------------------------------
-- Max Per Major Civilization
UPDATE GlobalParameters SET Value = 12 WHERE Name = 'BARBARIAN_CAMP_MAX_PER_MAJOR_CIV'; -- Level 3

-- Minimum Distance to Another Camp
UPDATE GlobalParameters SET Value = 3 WHERE Name = 'BARBARIAN_CAMP_MINIMUM_DISTANCE_ANOTHER_CAMP';  -- Level 3

-- Minimum Distance to City
UPDATE GlobalParameters SET Value = 3 WHERE Name = 'BARBARIAN_CAMP_MINIMUM_DISTANCE_CITY';  -- Level 3
