-- Purpose: Count of active licenses by county.
SELECT
    county,
    COUNT(*) AS active_count
FROM rpt.active_licenses
GROUP BY county
ORDER BY active_count DESC, county;
