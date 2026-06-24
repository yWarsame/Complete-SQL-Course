-- ================================================================
-- PART 14 – UNION
-- ================================================================

-- 14.1 UNION (Distinct / Unique)
SELECT
    first_name,
    last_name
FROM employee_demographics

UNION

SELECT
    first_name,
    last_name
FROM employee_salary;


-- 14.2 UNION ALL (Keep Duplicates)
SELECT
    first_name,
    last_name
FROM employee_demographics

UNION ALL

SELECT
    first_name,
    last_name
FROM employee_salary;


-- 14.3 UNION with WHERE Clause
SELECT
    first_name,
    last_name
FROM employee_demographics
WHERE gender = 'Female'

UNION

SELECT
    first_name,
    last_name
FROM employee_salary
WHERE salary > 60000;


-- 14.4 UNION with Alias (Label)
SELECT
    first_name,
    last_name,
    'Demographics' AS source
FROM employee_demographics

UNION

SELECT
    first_name,
    last_name,
    'Salary' AS source
FROM employee_salary;


-- 14.5 UNION with ORDER BY
SELECT
    first_name,
    last_name
FROM employee_demographics

UNION

SELECT
    first_name,
    last_name
FROM employee_salary

ORDER BY last_name;


-- 14.6 UNION ALL with CASE Statement
SELECT
    first_name,
    last_name,
    'Old Man' AS Label
FROM employee_demographics
WHERE age > 40 AND gender = 'Male'

UNION ALL

SELECT
    first_name,
    last_name,
    'Old Lady' AS Label
FROM employee_demographics
WHERE age > 40 AND gender = 'Female'

UNION ALL

SELECT
    first_name,
    last_name,
    'Highly Paid Employee' AS Label
FROM employee_salary
WHERE salary > 70000

ORDER BY first_name, last_name;


-- 14.7 UNION with CASE Statement
SELECT
    first_name,
    last_name,
    CASE
        WHEN age > 40 AND gender = 'Male' THEN 'Old Man'
        WHEN age > 40 AND gender = 'Female' THEN 'Old Lady'
        ELSE 'Not Old'
    END AS Label
FROM employee_demographics

UNION

SELECT
    first_name,
    last_name,
    CASE
        WHEN salary > 70000 THEN 'Highly Paid Employee'
        ELSE 'Regular Employee'
    END AS Label
FROM employee_salary

ORDER BY first_name, last_name;


-- 14.8 UNION with GROUP BY and HAVING
SELECT
    occupation,
    COUNT(*) AS total_employees,
    ROUND(AVG(salary), 0) AS avg_salary
FROM employee_salary
GROUP BY occupation
HAVING COUNT(*) > 1

UNION

SELECT
    occupation,
    COUNT(*) AS total_employees,
    ROUND(AVG(salary), 0) AS avg_salary
FROM employee_salary
GROUP BY occupation
HAVING AVG(salary) > 50000

ORDER BY avg_salary DESC;


-- 14.9 UNION ALL with WHERE and Alias
SELECT
    first_name,
    last_name,
    'Demographics' AS source
FROM employee_demographics
WHERE gender = 'Female'

UNION ALL

SELECT
    first_name,
    last_name,
    'Salary' AS source
FROM employee_salary
WHERE salary > 50000

ORDER BY last_name;


-- 14.10 UNION with Different Columns
SELECT
    employee_id,
    first_name,
    last_name,
    age,
    gender
FROM employee_demographics

UNION

SELECT
    employee_id,
    first_name,
    last_name,
    salary,
    NULL AS gender
FROM employee_salary

ORDER BY employee_id;