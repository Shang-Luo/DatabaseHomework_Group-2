-- Q1a
-- name: Tao Haocong
-- studentID: 21909438
SELECT r.ReservationID, r.CustomerID, r.RentStart AS "Rental Date", t.Classification, t.Size
FROM Reservation r JOIN BoatType t ON t.TypeID=r.TypeID
WHERE r.RentStart BETWEEN '2020-10-20' AND '2020-10-21'
ORDER BY r.CustomerID, r.ReservationID;
