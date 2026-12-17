-- Q1d
-- name: Du Yifan
-- studentID: 21909467
SELECT r.ReservationID,r.CustomerID,r.RentStart AS "Rental Date",t.Classification,t.Size
FROM Reservation r JOIN BoatType t ON t.TypeID=r.TypeID
WHERE r.RentStart BETWEEN '2020-10-19' AND '2020-10-25'
AND NOT EXISTS(SELECT 1 FROM Hire h WHERE h.ReservationID=r.ReservationID)
ORDER BY r.CustomerID,r.ReservationID;
