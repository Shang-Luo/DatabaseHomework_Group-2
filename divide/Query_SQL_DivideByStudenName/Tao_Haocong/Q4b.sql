-- Q4b
-- name: Tao Haocong
-- studentID: 21909438
SELECT t.Classification,t.Size,COUNT(r.ReservationID) AS "Reservations in 2020"
FROM BoatType t LEFT JOIN Reservation r ON r.TypeID=t.TypeID AND r.RentStart>='2020-01-01' AND r.RentStart<'2021-01-01'
GROUP BY t.TypeID,t.Classification,t.Size ORDER BY COUNT(r.ReservationID) DESC,t.Classification,t.Size;
