-- Q7e
-- name: Ma Zilin
-- studentID: 21909473
SELECT h.ReservationID,c.CustomerID,c.FirstName,c.LastName,c.Telephone,h.RentStart AS "Rental Date",h.DueBack
FROM Hire h JOIN Customer c ON c.CustomerID=h.CustomerID
WHERE h.RentStart BETWEEN '2020-10-20' AND '2020-10-25'
AND EXISTS(SELECT 1 FROM Hire old WHERE old.CustomerID=h.CustomerID AND old.DueBack<'2020-10-20'
AND (old.ActualBack IS NULL OR old.ActualBack>'2020-10-20')) ORDER BY h.CustomerID,h.HireID;
