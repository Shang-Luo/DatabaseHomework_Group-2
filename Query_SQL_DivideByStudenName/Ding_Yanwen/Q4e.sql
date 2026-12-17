-- Q4e
-- name: Ding Yanwen
-- studentID: 21909424
SELECT t.Classification,t.Size,COUNT(*) AS "Stock"
FROM Boat b JOIN BoatType t ON t.TypeID=b.TypeID WHERE b.SaleDate IS NULL
GROUP BY t.Classification,t.Size ORDER BY COUNT(*) DESC,t.Classification,t.Size;
