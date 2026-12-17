-- Q6a
-- name: Ma Zilin
-- studentID: 21909473
SELECT h.BoatID,c.CustomerID,c.FirstName||' '||c.LastName AS "Customer name",c.Email,
h.RentStart AS "Rental Date",t.Classification,t.Size,b.ModelName
FROM Hire h JOIN Customer c ON c.CustomerID=h.CustomerID JOIN Boat b ON b.BoatID=h.BoatID
JOIN BoatType t ON t.TypeID=b.TypeID WHERE h.ActualBack IS NULL ORDER BY h.HireID;
