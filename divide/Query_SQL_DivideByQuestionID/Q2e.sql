-- Q2e
-- name: Chang Boyuan
-- studentID: 21909456
SELECT CustomerID,FirstName||' '||LastName AS "Customer name"
FROM Customer WHERE upper(LastName) LIKE 'T%' OR upper(LastName) LIKE 'A%' ORDER BY CustomerID;
