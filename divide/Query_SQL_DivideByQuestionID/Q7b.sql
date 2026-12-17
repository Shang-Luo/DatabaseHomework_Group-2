-- Q7b
-- name: Gong Han
-- studentID: 21909478
SELECT ROUND(100.0*SUM(CASE WHEN NOT EXISTS(SELECT 1 FROM Hire h WHERE h.ReservationID=r.ReservationID)
THEN 1 ELSE 0 END)/NULLIF(COUNT(*),0),2) AS "Uncollected reservation percentage" FROM Reservation r;
