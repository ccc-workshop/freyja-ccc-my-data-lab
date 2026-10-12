-- Purpose: New active licenses issued per month.
SELECT
    YEAR(issued_date)  AS issued_year,
    MONTH(issued_date) AS issued_month,
    COUNT(*)           AS new_licenses
FROM rpt.active_licenses
GROUP BY YEAR(issued_date), MONTH(issued_date)
ORDER BY issued_year, issued_month;
