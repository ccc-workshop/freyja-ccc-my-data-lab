-- Purpose: Counties with the most active licenses.
SELECT
    county,
    COUNT(*) AS active_count
FROM rpt.active_licenses
GROUP BY county
ORDER BY active_count DESC;