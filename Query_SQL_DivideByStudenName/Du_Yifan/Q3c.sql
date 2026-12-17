-- Q3c
-- name: Du Yifan
-- studentID: 21909467
SELECT ROUND(COUNT(*)*7.0/31,2) AS "Reservations per week in October"
FROM Reservation WHERE RentStart>='2020-10-01' AND RentStart<'2020-11-01';
