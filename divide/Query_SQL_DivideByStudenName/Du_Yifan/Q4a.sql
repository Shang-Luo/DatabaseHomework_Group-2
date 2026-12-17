-- Q4a
-- name: Du Yifan
-- studentID: 21909467
SELECT t.Classification,t.Size,COUNT(*) AS "Number of completed Boat Hires"
FROM Hire h JOIN Boat b ON b.BoatID=h.BoatID JOIN BoatType t ON t.TypeID=b.TypeID
WHERE h.RentStart>='2020-10-01' AND h.RentStart<'2020-11-01' AND h.ActualBack IS NOT NULL
GROUP BY t.Classification,t.Size ORDER BY COUNT(*) DESC,t.Classification,t.Size;
