-- Q5d
-- name: Tao Haocong
-- studentID: 21909438
SELECT b.BoatID,t.Classification,t.Size,b.ModelName FROM Boat b JOIN BoatType t ON t.TypeID=b.TypeID
WHERE NOT EXISTS(SELECT 1 FROM Maintenance m WHERE m.BoatID=b.BoatID) ORDER BY b.BoatID;
