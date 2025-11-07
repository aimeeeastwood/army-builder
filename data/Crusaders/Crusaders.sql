-- ============================================================
-- Crusaders of the Cleansing Light Army Database
-- ============================================================

-- Drop old tables if they exist
DROP TABLE IF EXISTS SupportOptions;
DROP TABLE IF EXISTS UnitUpgrades;
DROP TABLE IF EXISTS UnitStats;
DROP TABLE IF EXISTS Units;
DROP TABLE IF EXISTS UnitCategories;
DROP TABLE IF EXISTS Factions;

-- ============================================================
-- Schema
-- ============================================================

CREATE TABLE Factions (
  Id INTEGER PRIMARY KEY,
  Name TEXT NOT NULL,
  Description TEXT
);

CREATE TABLE UnitCategories (
  Id INTEGER PRIMARY KEY,
  Name TEXT NOT NULL
);

CREATE TABLE Units (
  Id INTEGER PRIMARY KEY,
  Name TEXT NOT NULL,
  FactionId INTEGER NOT NULL,
  CategoryId INTEGER NOT NULL,
  Points INTEGER,
  Composition TEXT,
  Equipment TEXT,
  SpecialRules TEXT,
  FOREIGN KEY (FactionId) REFERENCES Factions(Id),
  FOREIGN KEY (CategoryId) REFERENCES UnitCategories(Id)
);

CREATE TABLE UnitStats (
  Id INTEGER PRIMARY KEY,
  UnitId INTEGER NOT NULL,
  CC INTEGER,
  BS INTEGER,
  DE INTEGER,
  FW INTEGER,
  W INTEGER,
  WIP INTEGER,
  S INTEGER,
  MOV TEXT,
  FOREIGN KEY (UnitId) REFERENCES Units(Id)
);

CREATE TABLE UnitUpgrades (
  Id INTEGER PRIMARY KEY,
  UnitId INTEGER NOT NULL,
  Name TEXT,
  Cost INTEGER,
  Unlocks TEXT,
  FOREIGN KEY (UnitId) REFERENCES Units(Id)
);

CREATE TABLE SupportOptions (
  Id INTEGER PRIMARY KEY,
  UnitId INTEGER NOT NULL,
  Name TEXT,
  FOREIGN KEY (UnitId) REFERENCES Units(Id)
);

-- ============================================================
-- Data
-- ============================================================

-- Faction
INSERT INTO Factions (Id, Name, Description)
VALUES (1, 'Crusaders Of The Cleansing Light', 'Medieval zealots with 2061 tech, aggressive melee and ambush tactics.');

-- Categories
INSERT INTO UnitCategories (Id, Name) VALUES
(1, 'HQ'),
(2, 'Troops'),
(3, 'Elites'),
(4, 'Drones'),
(5, 'Vehicles');

-- =============================
-- HQ
-- =============================
INSERT INTO Units (Id, Name, FactionId, CategoryId, Points, Composition, Equipment, SpecialRules)
VALUES (1, 'Crusader Clergy Team', 1, 1, 45, '1 Squad = 1 Crusader Clergy Team', 'QBZ-110 Bullpup, Grenades', 'Infantry, Fanatic');

INSERT INTO UnitStats (UnitId, CC, BS, DE, FW, W, WIP, S, MOV)
VALUES (1, 6, 8, 5, 4, 6, 10, 2, '4-4');

INSERT INTO UnitUpgrades (UnitId, Name, Cost, Unlocks)
VALUES
(1, 'Hacker', 2, NULL),
(1, 'Priest', 2, NULL),
(1, 'Spotter', 50, 'Unlocks support option');

INSERT INTO SupportOptions (UnitId, Name)
VALUES (1, 'Missile Barrage');

-- =============================
-- TROOPS
-- =============================
INSERT INTO Units (Id, Name, FactionId, CategoryId, Points, Composition, Equipment, SpecialRules)
VALUES (2, 'Crusader Rifle Team', 1, 2, 41, '1 Squad = 2 Marine Rifle Teams plus 1 optional Specialist Team', 'QBZ-110 Bullpup, Grenades', 'Infantry, Fanatic');

INSERT INTO UnitStats (UnitId, CC, BS, DE, FW, W, WIP, S, MOV)
VALUES (2, 6, 6, 4, 2, 5, 9, 2, '4-4');

INSERT INTO UnitUpgrades (UnitId, Name, Cost)
VALUES
(2, 'LMG Upgrade', 3);

INSERT INTO Units (Id, Name, FactionId, CategoryId, Points, Composition, Equipment, SpecialRules)
VALUES (3, 'Crusader Specialist Team', 1, 2, 32, '1 optional Specialist Team', 'QBZ-110 Bullpup, Grenades', 'Infantry, Fanatic');

INSERT INTO UnitStats (UnitId, CC, BS, DE, FW, W, WIP, S, MOV)
VALUES (3, 6, 6, 4, 2, 3, 9, 2, '4-4');

INSERT INTO UnitUpgrades (UnitId, Name, Cost)
VALUES
(3, 'HMG', 4),
(3, 'RPG', 5),
(3, 'Rocket Mortar', 5),
(3, 'Sniper Rifle', 4);

-- =============================
-- ELITES
-- =============================
INSERT INTO Units (Id, Name, FactionId, CategoryId, Points, Composition, Equipment, SpecialRules)
VALUES (4, 'Crusader Zealot Team', 1, 3, 37, '1 Squad = 1-3 Crusader Zealot Teams', 'Heavy Pistols, Swords', 'Infantry, Fanatic, Zealot, Infiltrator, Ambusher');

INSERT INTO UnitStats (UnitId, CC, BS, DE, FW, W, WIP, S, MOV)
VALUES (4, 6, 4, 2, 2, 5, 9, 2, '6-2');

INSERT INTO UnitUpgrades (UnitId, Name, Cost)
VALUES (4, 'Flamer', 2);

INSERT INTO Units (Id, Name, FactionId, CategoryId, Points, Composition, Equipment, SpecialRules)
VALUES (5, 'Enhanced Crusader Team', 1, 3, 65, '1 Squad = 1-2 Enhanced Crusader Teams', 'QBZ-110 Bullpup, Crusader Longswords', 'Infantry, Fanatic, Zealot, Hackable, Flurry Of Blades (2)');

INSERT INTO UnitStats (UnitId, CC, BS, DE, FW, W, WIP, S, MOV)
VALUES (5, 8, 6, 6, 5, 6, 9, 3, '6-2');

INSERT INTO Units (Id, Name, FactionId, CategoryId, Points, Composition, Equipment, SpecialRules)
VALUES (6, 'Assassin Team', 1, 3, 71, '1 Squad = 1 Assassin Team', 'Heavy Pistols, Poison Daggers, Optical Camo', 'Infantry, Fanatic, Superior Infiltrators, Ambushers, Flurry Of Blades (4)');

INSERT INTO UnitStats (UnitId, CC, BS, DE, FW, W, WIP, S, MOV)
VALUES (6, 10, 7, 6, 4, 3, 10, 2, '6-2');

INSERT INTO UnitUpgrades (UnitId, Name, Cost)
VALUES
(6, 'Extra Daggers', 2),
(6, 'Optical Camouflage Upgrade', 5);

-- =============================
-- DRONES
-- =============================
INSERT INTO Units (Id, Name, FactionId, CategoryId, Points, Composition, Equipment, SpecialRules)
VALUES (7, 'Tarantula Team', 1, 4, 39, '1 Squad = 1-2 Tarantula Squads', 'Flamers, Drone Blades', 'Drone, Infiltrator, Ambusher, Hackable');

INSERT INTO UnitStats (UnitId, CC, BS, DE, FW, W, WIP, S, MOV)
VALUES (7, 6, 4, 4, 4, 3, 10, 1, '4-4');

INSERT INTO Units (Id, Name, FactionId, CategoryId, Points, Composition, Equipment, SpecialRules)
VALUES (8, 'Locust Team', 1, 4, 27, '1 Squad = 1-2 Locust Squads', 'Explosive Warhead', 'Drone, Fly, Hackable');

INSERT INTO UnitStats (UnitId, CC, BS, DE, FW, W, WIP, S, MOV)
VALUES (8, NULL, NULL, 2, 2, 5, 10, 1, '6-6');

INSERT INTO Units (Id, Name, FactionId, CategoryId, Points, Composition, Equipment, SpecialRules)
VALUES (9, 'Mashhit Team', 1, 4, 73, '1 Squad = 1-2 Mashhit Teams', 'QBZ-110 Bullpup, Drone Blade', 'Drone, Walker, Hackable');

INSERT INTO UnitStats (UnitId, CC, BS, DE, FW, W, WIP, S, MOV)
VALUES (9, 6, 6, 6, 4, 5, 10, 2, '6-2');

-- =============================
-- VEHICLES
-- =============================
INSERT INTO Units (Id, Name, FactionId, CategoryId, Points, Composition, Equipment, SpecialRules)
VALUES (10, 'Ezekiel Light Mech', 1, 5, 92, '1 Squad = 1 Ezekiel', '30mm Auto Cannon, Flamer, Mech Foot', 'Walker, Fanatic, Hackable');

INSERT INTO UnitStats (UnitId, CC, BS, DE, FW, W, WIP, S, MOV)
VALUES (10, 6, 6, 18, 17, 15, 7, 6, '4-4');

INSERT INTO Units (Id, Name, FactionId, CategoryId, Points, Composition, Equipment, SpecialRules)
VALUES (11, 'Goliath Heavy Mech', 1, 5, 105, '1 Squad = 1 Goliath', 'Rail Gun, Missile Pod, 30mm Cannon, Flamer', 'Walker, Fanatic, Hackable');

INSERT INTO UnitStats (UnitId, CC, BS, DE, FW, W, WIP, S, MOV)
VALUES (11, 6, 6, 20, 18, 15, 7, 8, '4-2');
