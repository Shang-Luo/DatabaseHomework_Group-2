-- Q2a
-- name: Ma Zilin
-- studentID: 21909473
SELECT CAST(MaintenanceID AS TEXT)||' '||ActionTaken AS "Maintenance action",ActionDate
FROM Maintenance WHERE JobType='Service' AND lower(ActionTaken) LIKE '%service%'
AND ActionDate>='2020-01-01' AND ActionDate<'2021-01-01' ORDER BY MaintenanceID;
