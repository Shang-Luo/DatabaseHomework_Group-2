-- Q6e
-- name: Tao Haocong
-- studentID: 21909438
SELECT r.ReservationID,c.FirstName,c.LastName,c.Telephone,b.ModelName
FROM Reservation r JOIN Customer c ON c.CustomerID=r.CustomerID JOIN Hire h ON h.ReservationID=r.ReservationID
JOIN Boat b ON b.BoatID=h.BoatID
WHERE upper(c.FirstName) LIKE 'T%' AND lower(b.ModelName) LIKE '%blaster%' ORDER BY r.ReservationID;
