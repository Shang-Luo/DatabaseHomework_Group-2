-- Q7a
-- name: Chang Boyuan
-- studentID: 21909456
SELECT ROUND(100.0*SUM(CASE WHEN h.AmountPaid=0 THEN 1 ELSE 0 END)/NULLIF(COUNT(*),0),2) AS "Unpaid reservation percentage"
FROM Reservation r JOIN Hire h ON h.ReservationID=r.ReservationID;
