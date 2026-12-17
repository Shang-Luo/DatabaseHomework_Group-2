-- Q6b
-- name: Chang Boyuan
-- studentID: 21909456
SELECT h.ReservationID,c.FirstName,c.LastName,c.Email,h.RentStart AS "Rental Date",
b.ModelName,t.Classification,t.Size,h.HirePeriod
FROM Hire h JOIN Customer c ON c.CustomerID=h.CustomerID JOIN Boat b ON b.BoatID=h.BoatID
JOIN BoatType t ON t.TypeID=b.TypeID WHERE h.HirePeriod>1 ORDER BY h.HireID;
