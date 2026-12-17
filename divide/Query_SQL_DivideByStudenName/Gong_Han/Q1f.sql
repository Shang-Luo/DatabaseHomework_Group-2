-- Q1f
-- name: Gong Han
-- studentID: 21909478
SELECT MaintenanceID,JobType,FaultDetails,FaultDate AS "Fault Date",StartDate,ActionTaken,ActionDate,Priority
FROM Maintenance WHERE BoatID=1 ORDER BY ActionDate DESC,MaintenanceID DESC;
