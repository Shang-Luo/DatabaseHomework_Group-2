-- Q5b
-- name: Chang Boyuan
-- studentID: 21909456
SELECT b.BoatID,t.Classification,t.Size,b.ModelName FROM Boat b JOIN BoatType t ON t.TypeID=b.TypeID
WHERE NOT EXISTS(SELECT 1 FROM Hire h WHERE h.BoatID=b.BoatID) ORDER BY b.BoatID;
