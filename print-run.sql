WITH payments AS (
 SELECT 81 AS job_id, 1 AS receipt_id, 2100 AS cents
 UNION ALL SELECT 81, 2, 2100
), parcels AS (
 SELECT 81 AS job_id, 10 AS box_id
 UNION ALL SELECT 81, 11
)
SELECT COUNT(*) AS rows_seen, SUM(p.cents) AS naive,
       SUM(DISTINCT p.cents) AS distinct_amounts
FROM payments AS p
JOIN parcels AS b ON b.job_id = p.job_id;

WITH payments AS (
 SELECT 81 AS job_id, 1 AS receipt_id, 2100 AS cents
 UNION ALL SELECT 81, 2, 2100
), parcels AS (
 SELECT 81 AS job_id, 10 AS box_id
 UNION ALL SELECT 81, 11
), cash AS (
 SELECT job_id, SUM(cents) AS collected FROM payments GROUP BY job_id
), shipping AS (
 SELECT job_id, COUNT(*) AS boxes FROM parcels GROUP BY job_id
)
SELECT c.job_id, c.collected, COALESCE(s.boxes, 0) AS boxes
FROM cash AS c
LEFT JOIN shipping AS s ON s.job_id = c.job_id;
