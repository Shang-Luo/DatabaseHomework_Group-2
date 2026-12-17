-- Q3e
-- name: Ma Zilin
-- studentID: 21909473
SELECT COUNT(*) AS "Pump jobs January to October 2015"
FROM Maintenance WHERE lower(ActionTaken) LIKE '%pump%'
AND ActionDate>='2015-01-01' AND ActionDate<'2015-11-01';
