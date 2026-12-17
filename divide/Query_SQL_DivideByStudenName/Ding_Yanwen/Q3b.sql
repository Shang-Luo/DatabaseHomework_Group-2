-- Q3b
-- name: Ding Yanwen
-- studentID: 21909424
SELECT ROUND(AVG(AmountPaid),2) AS "Average rental amount paid"
FROM Hire WHERE RentStart>='2020-01-01' AND RentStart<'2021-01-01';
