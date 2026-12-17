-- Q1h
-- name: Ma Zilin
-- studentID: 21909473
SELECT b.BoatID,t.Classification,t.Size,b.SupplierID,b.PurchasePrice,b.PurchaseDate AS "Boat Purchase Date"
FROM Boat b JOIN BoatType t ON t.TypeID=b.TypeID
WHERE b.SaleDate IS NULL AND b.PurchaseDate<'2015-11-12' ORDER BY b.PurchaseDate,b.BoatID;
