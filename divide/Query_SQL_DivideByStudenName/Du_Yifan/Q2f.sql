-- Q2f
-- name: Du Yifan
-- studentID: 21909467
SELECT COUNT(DISTINCT BoatID) AS "Boats being repaired"
FROM Maintenance WHERE JobType='Repair' AND StartDate<='2019-07-08'
AND (ActionDate IS NULL OR ActionDate>='2019-07-08');
