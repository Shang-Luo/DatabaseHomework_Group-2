-- Q3a
-- name: Gong Han
-- studentID: 21909478
SELECT COUNT(CASE WHEN AmountPaid = 0 THEN 1 END) AS "Unpaid rentals before 22 October 2020"
FROM Hire
WHERE RentStart < '2020-10-22';
