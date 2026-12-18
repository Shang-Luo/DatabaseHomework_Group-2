-- Q7d
-- name: Ding Yanwen
-- studentID: 21909424
SELECT b.BoatID,t.Classification,t.Size,b.ModelName
FROM Boat b JOIN BoatType t ON t.TypeID=b.TypeID
WHERE NOT EXISTS(SELECT 1 FROM Maintenance m WHERE m.BoatID=b.BoatID AND m.JobType='Service'AND lower(m.ActionTaken) LIKE '%service%'
AND lower(m.ActionTaken) LIKE '%service%' AND m.ActionDate>='2018-01-01') ORDER BY b.BoatID;
