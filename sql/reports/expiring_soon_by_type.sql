-- Purpose: Active licenses expiring in the next 60 days, by license type.
SELECT
    license_type,
    COUNT(*) AS expiring_count
FROM rpt.active_licenses
WHERE expires_date < DATEADD(day, 60, CAST(GETDATE() AS DATE))
GROUP BY license_type
ORDER BY expiring_count DESC;