-- Q4c
-- name: Gong Han
-- studentID: 21909478
SELECT HirePeriod AS "Hire Period Length",COUNT(*) AS "Reservations"
FROM Reservation WHERE RentStart>='2018-01-01'
GROUP BY HirePeriod ORDER BY COUNT(*) DESC,HirePeriod;
