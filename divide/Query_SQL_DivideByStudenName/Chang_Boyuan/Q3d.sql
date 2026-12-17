-- Q3d
-- name: Chang Boyuan
-- studentID: 21909456
SELECT COUNT(*) AS "Motorboat reservations in 2019"
FROM Reservation r JOIN BoatType t ON t.TypeID=r.TypeID
WHERE t.Classification='Motorboat' AND r.RentStart>='2019-01-01' AND r.RentStart<'2020-01-01';
