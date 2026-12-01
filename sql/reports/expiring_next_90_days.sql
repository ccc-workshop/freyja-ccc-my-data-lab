-- Purpose: Active licenses that expire in the next 90 days.
SELECT
    license_id,
    business_name,
    expires_date
FROM rpt.active_licenses
WHERE expires_date < DATEADD(day, 90, CAST(GETDATE() AS DATE))
ORDER BY expires_date;
