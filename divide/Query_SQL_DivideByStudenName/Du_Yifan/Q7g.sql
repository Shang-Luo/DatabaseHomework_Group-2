-- Q7g
-- name: Du Yifan
-- studentID: 21909467
WITH eligible AS (
 SELECT b.BoatID FROM Boat b JOIN BoatType t ON t.TypeID=b.TypeID
 WHERE t.Classification='Sailboat' AND t.Size='Large' AND b.PurchaseDate<='2020-10-20'
 AND (b.SaleDate IS NULL OR b.SaleDate>'2020-10-20')
 AND NOT EXISTS(SELECT 1 FROM Maintenance m WHERE m.BoatID=b.BoatID AND m.StartDate<='2020-10-20'
 AND (m.ActionDate IS NULL OR m.ActionDate>='2020-10-20'))),
demand AS (SELECT COUNT(*) n FROM Reservation r JOIN BoatType t ON t.TypeID=r.TypeID
 WHERE t.Classification='Sailboat' AND t.Size='Large' AND r.RentStart<='2020-10-20' AND r.DueBack>='2020-10-20'),
walkins AS (SELECT COUNT(DISTINCT h.BoatID) n FROM Hire h JOIN eligible e ON e.BoatID=h.BoatID
 WHERE h.ReservationID IS NULL AND h.RentStart<='2020-10-20'
 AND (h.ActualBack IS NULL OR h.ActualBack>='2020-10-20'))
SELECT MAX(0,(SELECT COUNT(*) FROM eligible)-demand.n-walkins.n) AS "Available large sailboats" FROM demand,walkins;
