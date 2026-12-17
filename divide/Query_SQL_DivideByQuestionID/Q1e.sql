-- Q1e
-- name: Du Yifan
-- studentID: 21909467
SELECT r.ReservationID,r.CustomerID,h.RentStart AS "Rental Date",t.Classification,t.Size
FROM Hire h JOIN Reservation r ON r.ReservationID=h.ReservationID JOIN BoatType t ON t.TypeID=r.TypeID
WHERE h.RentStart<'2020-01-01' AND h.AmountPaid=0 ORDER BY r.ReservationID;
