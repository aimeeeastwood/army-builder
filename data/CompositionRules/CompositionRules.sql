-- ============================================================
-- Army Composition Rules for All Factions
-- ============================================================

-- Drop tables if they exist
DROP TABLE IF EXISTS CompositionRules;
DROP TABLE IF EXISTS SpecialRulesText;

-- ============================================================
-- Schema
-- ============================================================

CREATE TABLE CompositionRules (
    Id INTEGER PRIMARY KEY,
    FactionId INTEGER NOT NULL,
    Category TEXT NOT NULL,
    MinUnits INTEGER NOT NULL,
    MaxUnits INTEGER,
    RequiresKeyword TEXT,
    FOREIGN KEY (FactionId) REFERENCES Factions(Id)
);

CREATE TABLE SpecialRulesText (
    Id INTEGER PRIMARY KEY,
    FactionId INTEGER NOT NULL,
    RuleText TEXT NOT NULL,
    FOREIGN KEY (FactionId) REFERENCES Factions(Id)
);

-- ============================================================
-- Crusaders of the Cleansing Light
-- ============================================================

-- Composition rules
INSERT INTO CompositionRules (FactionId, Category, MinUnits, MaxUnits, RequiresKeyword)
VALUES
(1, 'HQ', 1, 2, NULL),
(1, 'Troops', 2, NULL, NULL),
(1, 'Elites', 0, 3, NULL),
(1, 'Drones', 0, 3, 'Hacker'),
(1, 'Vehicles', 0, 3, NULL),
(1, 'Support', 0, 1, 'Spotter'); -- Spotter unlocks support option

-- Special rules
INSERT INTO SpecialRulesText (FactionId, RuleText)
VALUES
(1, 'For each Troop choice taken, you may take one Support team. Support teams do not count toward Troop minimum.');

-- ============================================================
-- Oceanic Federal Navy (OFN)
-- ============================================================

-- Composition rules
INSERT INTO CompositionRules (FactionId, Category, MinUnits, MaxUnits, RequiresKeyword)
VALUES
(2, 'HQ', 1, 1, NULL),
(2, 'Troops', 2, NULL, NULL),
(2, 'Elites', 0, 3, NULL),
(2, 'Drones', 0, 3, 'Hacker'),
(2, 'Vehicles', 0, 3, NULL),
(2, 'Support', 0, 1, 'FAC'); -- FAC unlocks support option

-- Special rules
INSERT INTO SpecialRulesText (FactionId, RuleText)
VALUES
(2, 'For each Troop choice taken, you may take one Support team. Support teams do not count toward Troop minimum.');
