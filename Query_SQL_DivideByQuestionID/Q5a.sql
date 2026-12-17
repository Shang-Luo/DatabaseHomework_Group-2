-- Q5a
-- name: Du Yifan
-- studenID: 21909467
SELECT h.ReservationID,h.RentStart AS "Rental Date",t.Classification,t.Size,h.AgreedPrice,
c.CustomerID,c.FirstName,c.LastName FROM Hire h JOIN Customer c ON c.CustomerID=h.CustomerID
JOIN Boat b ON b.BoatID=h.BoatID JOIN BoatType t ON t.TypeID=b.TypeID
WHERE h.AmountPaid=0 ORDER BY h.HireID;
