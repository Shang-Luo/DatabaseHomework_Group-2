-- Q2c
-- name: Ding Yanwen
-- studentID: 21909424
SELECT CAST(r.ReservationID AS TEXT)||' '||t.Classification||' '||t.Size AS "Reservation class size",r.RentStart
FROM Reservation r JOIN BoatType t ON t.TypeID=r.TypeID
WHERE t.Classification='Sailboat' AND r.RentStart>='2020-10-01' AND r.RentStart<'2020-11-01'
ORDER BY r.ReservationID;
