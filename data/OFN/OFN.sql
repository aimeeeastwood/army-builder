-- ============================================================
-- Oceanic Federal Navy Army Database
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
VALUES (1, 'Oceanic Federal Navy', 'Marines, tech-savvy, mobile, ranged-focused units with advanced drones.');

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
VALUES (1, 'Marine Command Team', 1, 1, 48, '1 Squad = 1 Marine Command Team', 'M-10 Smart Carbine, Grenades, Limited Adaptive Camo', 'Infantry, Navy');

INSERT INTO UnitStats (UnitId, CC, BS, DE, FW, W, WIP, S, MOV)
VALUES (1, 6, 8, 4, 4, 5, 10, 2, '4-4');

INSERT INTO UnitUpgrades (UnitId, Name, Cost, Unlocks)
VALUES
(1, 'Hacker', 2, NULL),
(1, 'Medic', 2, NULL),
(1, 'FAC', 50, 'Unlocks support option');

INSERT INTO SupportOptions (UnitId, Name)
VALUES (1, 'FA-55 Banshee Air Strike');

-- =============================
-- TROOPS
-- =============================
INSERT INTO Units (Id, Name, FactionId, CategoryId, Points, Composition, Equipment, SpecialRules)
VALUES (2, 'Marine Rifle Team', 1, 2, 44, '1 Squad = 2 Marine Rifle Teams plus 1 optional Specialist Team', 'M-10 Smart Carbine, Grenades, Limited Adaptive Camo', 'Infantry, Navy');

INSERT INTO UnitStats (UnitId, CC, BS, DE, FW, W, WIP, S, MOV)
VALUES (2, 6, 6, 3, 2, 5, 9, 2, '4-4');

INSERT INTO UnitUpgrades (UnitId, Name, Cost)
VALUES
(2, 'Hacker', 2),
(2, 'Medic', 2),
(2, 'LMG Upgrade', 3);

INSERT INTO Units (Id, Name, FactionId, CategoryId, Points, Composition, Equipment, SpecialRules)
VALUES (3, 'Marine Specialist Team', 1, 2, 36, 'Optional Specialist Team', 'M-10 Smart Carbine, Grenades, Limited Adaptive Camo', 'Infantry, Navy');

INSERT INTO UnitStats (UnitId, CC, BS, DE, FW, W, WIP, S, MOV)
VALUES (3, 6, 6, 3, 2, 3, 9, 2, '4-4');

INSERT INTO UnitUpgrades (UnitId, Name, Cost)
VALUES
(3, 'HMG', 4),
(3, 'Benling', 6),
(3, 'Mortar', 5),
(3, 'Smart Sniper Rifle', 4);

-- =============================
-- ELITES
-- =============================
INSERT INTO Units (Id, Name, FactionId, CategoryId, Points, Composition, Equipment, SpecialRules)
VALUES (4, 'Marine Airborne Team', 1, 3, 48, '1 Squad = 1-2 Marine Airborne Teams', 'Shotguns, Shitachi, Grenades, Adaptive Camo', 'Infantry, Navy, Airborne, Flurry Of Blades (2)');

INSERT INTO UnitStats (UnitId, CC, BS, DE, FW, W, WIP, S, MOV)
VALUES (4, 8, 8, 5, 3, 5, 9, 2, '6-2');

INSERT INTO Units (Id, Name, FactionId, CategoryId, Points, Composition, Equipment, SpecialRules)
VALUES (5, 'Exo-Marine Team', 1, 3, 65, '1 Squad = 1-2 Exo-Marine Teams', 'Light Machine Guns, Infra-Red Sensors', 'Infantry, Navy, Hackable');

INSERT INTO UnitStats (UnitId, CC, BS, DE, FW, W, WIP, S, MOV)
VALUES (5, 6, 8, 8, 2, 3, 9, 3, '6-2');

INSERT INTO Units (Id, Name, FactionId, CategoryId, Points, Composition, Equipment, SpecialRules)
VALUES (6, 'Envoy Team', 1, 3, 80, '1 Squad = 1 Envoy Team', 'Sniper Rifles, Heavy Pistols, Shitachi, Adaptive Camo, Infra-Red Sensors, Explosive Charges, Targeting Laser', 'Infantry, Navy, Infiltrators, Ambushers, Flurry Of Blades (3)');

INSERT INTO UnitStats (UnitId, CC, BS, DE, FW, W, WIP, S, MOV)
VALUES (6, 8, 8, 5, 4, 3, 10, 2, '6-2');

-- =============================
-- DRONES
-- =============================
INSERT INTO Units (Id, Name, FactionId, CategoryId, Points, Composition, Equipment, SpecialRules)
VALUES (7, 'Trilobite Team', 1, 4, 29, '1 Squad = 1-2 Trilobite Squads', 'Targeting Laser, Infra-Red Sensors, Adaptive Camo', 'Drone, Fly, Hackable');

INSERT INTO UnitStats (UnitId, CC, BS, DE, FW, W, WIP, S, MOV)
VALUES (7, NULL, 6, 2, 2, 3, 10, 1, '6-6');

INSERT INTO Units (Id, Name, FactionId, CategoryId, Points, Composition, Equipment, SpecialRules)
VALUES (8, 'Barracuda Team', 1, 4, 37, '1 Squad = 1-2 Barracuda Squads', 'M-10 Smart Carbines, Infra-Red Sensors, Adaptive Camo', 'Drone, Fly, Hackable');

INSERT INTO UnitStats (UnitId, CC, BS, DE, FW, W, WIP, S, MOV)
VALUES (8, NULL, 6, 2, 2, 3, 10, 1, '6-6');

INSERT INTO Units (Id, Name, FactionId, CategoryId, Points, Composition, Equipment, SpecialRules)
VALUES (9, 'Vanguard Team', 1, 4, 42, '1 Squad = 1-2 Vanguard Teams, plus 1-2 optional Vanguard Specialist Teams', 'M-10 Smart Carbines', 'Drone, Ballistic Deployment, Hackable');

INSERT INTO UnitStats (UnitId, CC, BS, DE, FW, W, WIP, S, MOV)
VALUES (9, 4, 4, 8, 2, 5, 10, 2, '4-4');

INSERT INTO Units (Id, Name, FactionId, CategoryId, Points, Composition, Equipment, SpecialRules)
VALUES (10, 'Vanguard Specialist Team', 1, 4, 46, 'Optional Specialist Team', 'M-10 Smart Carbines, Hacker, Vanguard Deployment Mortar, Adaptive Camo', 'Infantry, Navy, Ballistic Deployment, Hackable');

INSERT INTO UnitStats (UnitId, CC, BS, DE, FW, W, WIP, S, MOV)
VALUES (10, 6, 6, 3, 2, 3, 9, 2, '4-4');

-- =============================
-- VEHICLES
-- =============================
INSERT INTO Units (Id, Name, FactionId, CategoryId, Points, Composition, Equipment, SpecialRules)
VALUES (11, 'Carrowary Light Support Mech', 1, 5, 115, '1 Squad = 1 Carrowary', '75mm Cannon, Guided Missile Pod, 25mm Gatling Cannon, Adaptive Camo', 'Walker, Navy, Turret, Hackable');

INSERT INTO UnitStats (UnitId, CC, BS, DE, FW, W, WIP, S, MOV)
VALUES (11, 4, 8, 15, 15, 15, 9, 6, '6-4');

INSERT INTO Units (Id, Name, FactionId, CategoryId, Points, Composition, Equipment, SpecialRules)
VALUES (12, 'Stingray Mech Destroyer', 1, 5, 105, '1 Squad = 1 Stingray', 'Rail Gun, Adaptive Camo', 'Hovercraft, Hackable');

INSERT INTO UnitStats (UnitId, CC, BS, DE, FW, W, WIP, S, MOV)
VALUES (12, NULL, 8, 16, 15, 13, 9, 4, '6-6');
