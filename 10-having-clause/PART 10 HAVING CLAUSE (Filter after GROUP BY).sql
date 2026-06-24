-- 10.1 Filter groups with COUNT > 1
SELECT
    occupation,
    COUNT(*) AS total_employees,
    ROUND(AVG(salary), 0) AS avg_salary
FROM employee_salary
GROUP BY occupation
HAVING COUNT(*) > 1
ORDER BY avg_salary DESC;

-- 10.2 Filter groups with avg_salary > 50,000
SELECT
    occupation,
    COUNT(*) AS total_employees,
    ROUND(AVG(salary), 0) AS avg_salary
FROM employee_salary
GROUP BY occupation
HAVING AVG(salary) > 50000
ORDER BY avg_salary DESC;

-- 10.3 WHERE vs HAVING combined
SELECT
    occupation,
    AVG(salary)
FROM employee_salary
WHERE occupation LIKE '%manager%' -- Filter rows before grouping
GROUP BY occupation
HAVING AVG(salary)>75000  -- Filter groups after grouping
