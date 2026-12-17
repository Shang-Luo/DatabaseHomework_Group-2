-- Q5e
-- name: Gong Han
-- studentID: 21909478
SELECT t.Classification,t.Size,r.HirePeriod,r.CustomerID,c.FirstName||' '||c.LastName AS "Customer name"
FROM Reservation r JOIN BoatType t ON t.TypeID=r.TypeID JOIN Customer c ON c.CustomerID=r.CustomerID
WHERE r.RentStart='2020-10-20' ORDER BY t.Classification,t.Size,r.ReservationID;
