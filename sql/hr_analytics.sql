SELECT
    COUNT(*) AS year_end_headcount
FROM employees
WHERE hire_date <= '2025-12-31'
  AND (
      termination_date IS NULL
      OR termination_date >= '2025-12-31'
  );


SELECT
    department,
    COUNT(*) AS headcount
FROM employees
WHERE hire_date <= '2025-12-31'
  AND (
      termination_date IS NULL
      OR termination_date >= '2025-12-31'
  )
GROUP BY department
ORDER BY headcount DESC;

SELECT
    location,
    COUNT(*) AS headcount
FROM employees
WHERE hire_date <= '2025-12-31'
  AND (
      termination_date IS NULL
      OR termination_date >= '2025-12-31'
  )
GROUP BY location
ORDER BY headcount DESC;


SELECT
    COUNT(*) AS number_of_leavers
FROM employees
WHERE termination_date >= '2025-01-01'
  AND termination_date < '2026-01-01';


SELECT
    recruitment_source,
    COUNT(*) AS applications,
    SUM(
        CASE WHEN status = 'Hired' THEN 1 ELSE 0 END
    ) AS hires,
    ROUND(
        100.0 * SUM(
            CASE WHEN status = 'Hired' THEN 1 ELSE 0 END
        ) / COUNT(*),
        2
    ) AS conversion_rate
FROM recruitment
WHERE application_date IS NOT NULL
GROUP BY recruitment_source
ORDER BY conversion_rate DESC;
