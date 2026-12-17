-- Q7f
-- name: Du Yifan
-- studentID: 21909467
WITH target AS (SELECT TypeID FROM BoatType WHERE Classification='Motorboat' AND Size='Standard'),
stock AS (SELECT COUNT(*) n FROM Boat b JOIN target t ON t.TypeID=b.TypeID
 WHERE b.PurchaseDate<='2020-10-20' AND (b.SaleDate IS NULL OR b.SaleDate>'2020-10-20')),
booked AS (SELECT COUNT(*) n FROM Reservation r JOIN target t ON t.TypeID=r.TypeID
 WHERE r.RentStart<='2020-10-20' AND r.DueBack>='2020-10-20'),
maint_count AS (SELECT COUNT(DISTINCT b.BoatID) n FROM Boat b JOIN target t ON t.TypeID=b.TypeID
 WHERE b.PurchaseDate<='2020-10-20' AND (b.SaleDate IS NULL OR b.SaleDate>'2020-10-20')
 AND EXISTS(SELECT 1 FROM Maintenance m WHERE m.BoatID=b.BoatID AND m.StartDate<='2020-10-20'
 AND (m.ActionDate IS NULL OR m.ActionDate>='2020-10-20')))
SELECT stock.n AS "Stock",booked.n AS "Booked",maint_count.n AS "Under Maintenance" FROM stock,booked,maint_count;
