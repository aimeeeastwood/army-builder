export const validateArmyQuery = `
WITH CategoryCounts AS (
    SELECT 
        cr.FactionId,
        cr.Category,
        cr.MinUnits,
        cr.MaxUnits,
        cr.RequiresKeyword,
        SUM(asel.Quantity) AS Selected,
        SUM(
            CASE 
                WHEN cr.RequiresKeyword IS NOT NULL AND u.SpecialRules LIKE '%' || cr.RequiresKeyword || '%' 
                THEN asel.Quantity 
                ELSE 0 
            END
        ) AS MatchingKeyword
    FROM ArmySelections asel
    JOIN Units u ON u.Id = asel.UnitId
    JOIN CompositionRules cr 
        ON cr.FactionId = asel.FactionId
       AND cr.Category = u.CategoryId
    GROUP BY cr.FactionId, cr.Category, cr.MinUnits, cr.MaxUnits, cr.RequiresKeyword
),
TroopCounts AS (
    SELECT 
        FactionId,
        Selected AS TroopTotal
    FROM CategoryCounts
    WHERE Category = 'Troops'
)
SELECT 
    f.Name AS Faction,
    cc.Category,
    cc.Selected,
    cc.MinUnits,
    cc.MaxUnits,
    CASE 
        WHEN cc.Category = 'Support' THEN
            CASE WHEN cc.Selected > tc.TroopTotal THEN 'TOO MANY' ELSE 'OK' END
        ELSE
            CASE 
                WHEN cc.Selected < cc.MinUnits THEN 'TOO FEW'
                WHEN cc.MaxUnits IS NOT NULL AND cc.Selected > cc.MaxUnits THEN 'TOO MANY'
                ELSE 'OK'
            END
    END AS QuantityStatus,
    cc.RequiresKeyword,
    cc.MatchingKeyword,
    CASE 
        WHEN cc.RequiresKeyword IS NOT NULL AND cc.MatchingKeyword = 0 THEN 'MISSING REQUIRED KEYWORD'
        ELSE 'OK'
    END AS KeywordStatus
FROM CategoryCounts cc
LEFT JOIN TroopCounts tc ON cc.FactionId = tc.FactionId
JOIN Factions f ON cc.FactionId = f.Id
ORDER BY f.Name, cc.Category;
`
