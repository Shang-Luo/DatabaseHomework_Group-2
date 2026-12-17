-- Q4d
-- name: Chang Boyuan
-- studenID: 21909456
SELECT AgreedPrice,COUNT(*) AS "Completed rentals"
FROM Hire WHERE ActualBack IS NOT NULL GROUP BY AgreedPrice ORDER BY COUNT(*) DESC,AgreedPrice;
