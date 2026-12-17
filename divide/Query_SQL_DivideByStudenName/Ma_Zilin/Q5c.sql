-- Q5c
-- name: Ma Zilin
-- studentID: 21909473
SELECT b.BoatID,t.Classification,t.Size,b.ModelName,s.Name AS "Manufacturer"
FROM Boat b JOIN BoatType t ON t.TypeID=b.TypeID JOIN Supplier s ON s.SupplierID=b.SupplierID ORDER BY b.BoatID;
