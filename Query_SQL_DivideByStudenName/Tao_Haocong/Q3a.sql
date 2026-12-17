-- Q3a
-- name: Tao Haocong
-- studentID: 21909438
SELECT COUNT(*) AS "Unpaid rentals before 22 October 2020"
FROM Hire WHERE RentStart<'2020-10-22' AND AmountPaid=0;
