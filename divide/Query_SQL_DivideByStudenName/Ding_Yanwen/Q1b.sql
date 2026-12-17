-- Q1b
-- name: Ding Yanwen
-- studentID: 21909424
SELECT BoatID, FaultDate, ActionDate, FaultDetails AS "Fault Description", ActionTaken
FROM Maintenance WHERE ActionDate BETWEEN '2016-04-28' AND '2020-10-20'
ORDER BY ActionDate DESC, MaintenanceID;
