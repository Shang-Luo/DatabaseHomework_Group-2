-- Q2b
-- name: Tao Haocong
-- studentID: 21909438
SELECT CAST(BoatID AS TEXT)||' '||ModelName AS "Boat and model",PurchasePrice
FROM Boat WHERE lower(ModelName) LIKE '%blaster%' OR lower(ModelName) LIKE '%turbo%' ORDER BY BoatID;
