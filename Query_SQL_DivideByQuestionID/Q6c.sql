-- Q6c
-- name: Du Yifan
-- studentID: 21909467
SELECT t.Classification,t.Size,COUNT(*) AS "Repair jobs"
FROM Maintenance m JOIN Boat b ON b.BoatID=m.BoatID JOIN BoatType t ON t.TypeID=b.TypeID
WHERE m.JobType='Repair' AND m.ActionDate>='2015-01-01' AND m.ActionDate<'2021-01-01'
GROUP BY t.Classification,t.Size ORDER BY COUNT(*) DESC,t.Classification,t.Size;
