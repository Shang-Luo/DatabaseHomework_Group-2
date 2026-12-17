-- Q6d
-- name: Ding Yanwen
-- studentID: 21909424
SELECT t.Size,COUNT(*) AS "Maintenance jobs"
FROM Maintenance m JOIN Boat b ON b.BoatID=m.BoatID JOIN BoatType t ON t.TypeID=b.TypeID
WHERE t.Classification='Sailboat' AND COALESCE(m.StartDate,m.FaultDate,m.ActionDate)>='2015-01-01'
GROUP BY t.Size ORDER BY COUNT(*) DESC,t.Size;
