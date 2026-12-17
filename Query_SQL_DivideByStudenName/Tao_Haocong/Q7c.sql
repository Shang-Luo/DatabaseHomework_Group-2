-- Q7c
-- name: Tao Haocong
-- studentID: 21909438
SELECT h.ReservationID,h.CustomerID,h.RentStart AS "Rental Date",h.DueBack
FROM Hire h WHERE h.RentStart BETWEEN '2020-10-20' AND '2020-10-25'
AND EXISTS(SELECT 1 FROM Hire old WHERE old.CustomerID=h.CustomerID AND old.RentStart<'2020-01-01' AND old.AmountPaid=0)
ORDER BY h.CustomerID,h.RentStart,h.HireID;
