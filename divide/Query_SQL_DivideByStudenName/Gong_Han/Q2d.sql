-- Q2d
-- name: Gong Han
-- studentID: 21909478
SELECT BoatID,CAST(MaintenanceID AS TEXT)||' '||ActionTaken AS "Maintenance action",ActionDate
FROM Maintenance WHERE lower(ActionTaken) LIKE '%propeller%'
AND ActionDate>='2015-01-01' AND ActionDate<'2015-03-01' ORDER BY ActionDate;
