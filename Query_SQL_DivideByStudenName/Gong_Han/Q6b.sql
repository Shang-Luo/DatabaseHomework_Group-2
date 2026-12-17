-- Q6b
-- name: Gong Han
-- studentID: 21909478
WITH LongHires AS (
    SELECT HireID, ReservationID, CustomerID, BoatID, RentStart, HirePeriod
    FROM Hire WHERE HirePeriod > 1
)
SELECT h.ReservationID, c.FirstName, c.LastName, c.Email,
       h.RentStart AS "Rental Date", b.ModelName, t.Classification, t.Size, h.HirePeriod
FROM LongHires AS h
JOIN Boat AS b ON b.BoatID = h.BoatID
JOIN BoatType AS t ON t.TypeID = b.TypeID
JOIN Customer AS c ON c.CustomerID = h.CustomerID
ORDER BY h.HireID;
