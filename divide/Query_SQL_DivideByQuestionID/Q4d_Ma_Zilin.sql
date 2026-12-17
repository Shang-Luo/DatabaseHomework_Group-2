-- Q4d
-- name: Ma Zilin
-- studentID: 21909473
WITH Completed AS (
    SELECT AgreedPrice FROM Hire WHERE ActualBack IS NOT NULL
)
SELECT AgreedPrice, COUNT(*) AS "Completed rentals"
FROM Completed
GROUP BY AgreedPrice
ORDER BY "Completed rentals" DESC, AgreedPrice;
