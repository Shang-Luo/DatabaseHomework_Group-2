-- Q1g
-- name: Chang Boyuan
-- studentID: 21909456
SELECT b.BoatID,b.LastServiceDate AS "Last Service Date",t.Classification,t.Size,b.SupplierID
FROM Boat b JOIN BoatType t ON t.TypeID=b.TypeID
WHERE b.SaleDate IS NULL AND (b.LastServiceDate<'2020-10-01' OR b.LastServiceDate IS NULL)
ORDER BY b.LastServiceDate,b.BoatID;
