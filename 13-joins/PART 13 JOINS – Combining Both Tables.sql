-- ================================================================
-- ALL JOIN TYPES (OHNE UNION)
-- Based on: employee_demographics (d) & employee_salary (s)
-- ================================================================

-- ================================================================
-- 1. INNER JOIN (Only matching records)
-- ================================================================

-- Returns only employees who exist in BOTH tables
SELECT
    d.employee_id,
    d.first_name,
    d.last_name,
    d.age,
    d.gender,
    d.birth_date,
    s.occupation,
    s.salary,
    s.dept_id
FROM employee_demographics d
INNER JOIN employee_salary s ON d.employee_id = s.employee_id;

-- Shorter syntax (JOIN = INNER JOIN)
SELECT
    d.employee_id,
    d.first_name,
    d.last_name,
    d.age,
    d.gender,
    s.occupation,
    s.salary,
    s.dept_id
FROM employee_demographics d
JOIN employee_salary s ON d.employee_id = s.employee_id;


-- ================================================================
-- 2. LEFT JOIN (All left table + matching right table)
-- ================================================================

-- Returns ALL employees from demographics + salary info if available
-- Employees without salary will show NULL
SELECT
    d.employee_id,
    d.first_name,
    d.last_name,
    d.age,
    d.gender,
    s.occupation,
    s.salary,
    s.dept_id
FROM employee_demographics d
LEFT JOIN employee_salary s ON d.employee_id = s.employee_id;

-- LEFT JOIN with WHERE to find employees with NO salary
SELECT
    d.employee_id,
    d.first_name,
    d.last_name
FROM employee_demographics d
LEFT JOIN employee_salary s ON d.employee_id = s.employee_id
WHERE s.employee_id IS NULL;


-- ================================================================
-- 3. RIGHT JOIN (All right table + matching left table)
-- ================================================================

-- Returns ALL salary records + demographics info if available
-- Employees without demographics will show NULL
SELECT
    d.employee_id,
    d.first_name,
    d.last_name,
    d.age,
    d.gender,
    s.occupation,
    s.salary,
    s.dept_id
FROM employee_demographics d
RIGHT JOIN employee_salary s ON d.employee_id = s.employee_id;

-- RIGHT JOIN with WHERE to find salary records with NO demographics
SELECT
    s.employee_id,
    s.first_name,
    s.last_name,
    s.occupation,
    s.salary
FROM employee_demographics d
RIGHT JOIN employee_salary s ON d.employee_id = s.employee_id
WHERE d.employee_id IS NULL;


-- ================================================================
-- 4. CROSS JOIN (Cartesian Product)
-- ================================================================

-- Returns every combination of rows from both tables
-- WARNING: Can produce huge result sets!
-- If demographics has 10 rows and salary has 10 rows, result = 100 rows

SELECT
    d.employee_id AS demo_id,
    d.first_name,
    d.last_name,
    s.employee_id AS salary_id,
    s.occupation,
    s.salary
FROM employee_demographics d
CROSS JOIN employee_salary s;

-- Alternative syntax (no ON clause)
SELECT
    d.employee_id AS demo_id,
    d.first_name,
    d.last_name,
    s.employee_id AS salary_id,
    s.occupation,
    s.salary
FROM employee_demographics d, employee_salary s;


-- ================================================================
-- 5. NATURAL JOIN (Automatic join on same column names)
-- ================================================================

-- Automatically joins on columns with the same name
-- Caution: Can be dangerous if you have unintended matching columns
SELECT
    employee_id,
    first_name,
    last_name,
    age,
    gender,
    occupation,
    salary,
    dept_id
FROM employee_demographics
NATURAL JOIN employee_salary;


-- ================================================================
-- 6. SELF JOIN (Join table to itself)
-- ================================================================

-- 6.1 Find employees with the same occupation
SELECT
    a.employee_id AS emp1_id,
    a.first_name AS emp1_first,
    a.last_name AS emp1_last,
    b.employee_id AS emp2_id,
    b.first_name AS emp2_first,
    b.last_name AS emp2_last,
    a.occupation
FROM employee_salary a
JOIN employee_salary b ON a.occupation = b.occupation
                       AND a.employee_id != b.employee_id
ORDER BY a.occupation;

-- 6.2 Find employees with the same occupation (each pair once)
SELECT
    a.employee_id AS emp1_id,
    a.first_name AS emp1_first,
    b.employee_id AS emp2_id,
    b.first_name AS emp2_first,
    a.occupation
FROM employee_salary a
JOIN employee_salary b ON a.occupation = b.occupation
                       AND a.employee_id < b.employee_id
ORDER BY a.occupation;

-- 6.3 Find employees with the same salary (each pair once)
SELECT
    a.first_name AS employee1,
    b.first_name AS employee2,
    a.salary
FROM employee_salary a
JOIN employee_salary b ON a.salary = b.salary
                       AND a.employee_id < b.employee_id
ORDER BY a.salary;


-- ================================================================
-- 7. NON-EQUI JOIN (Join on non-equality conditions)
-- ================================================================

-- 7.1 Find employees with salaries between each other
SELECT
    a.first_name AS employee1,
    a.salary AS salary1,
    b.first_name AS employee2,
    b.salary AS salary2
FROM employee_salary a
JOIN employee_salary b ON a.salary BETWEEN b.salary - 5000 AND b.salary + 5000
                       AND a.employee_id < b.employee_id
ORDER BY a.salary;

-- 7.2 Find employees with salary higher than another
SELECT
    a.first_name AS employee1,
    a.salary AS salary1,
    b.first_name AS employee2,
    b.salary AS salary2
FROM employee_salary a
JOIN employee_salary b ON a.salary > b.salary
                       AND a.employee_id < b.employee_id
ORDER BY a.salary;


-- ================================================================
-- 8. ANTI JOIN (Find records NOT in the other table)
-- ================================================================

-- 8.1 Employees in demographics but NOT in salary
SELECT
    d.employee_id,
    d.first_name,
    d.last_name
FROM employee_demographics d
LEFT JOIN employee_salary s ON d.employee_id = s.employee_id
WHERE s.employee_id IS NULL;

-- 8.2 Employees in salary but NOT in demographics
SELECT
    s.employee_id,
    s.first_name,
    s.last_name,
    s.occupation,
    s.salary
FROM employee_salary s
LEFT JOIN employee_demographics d ON s.employee_id = d.employee_id
WHERE d.employee_id IS NULL;

-- 8.3 Using NOT EXISTS (alternative for Anti Join)
SELECT
    d.employee_id,
    d.first_name,
    d.last_name
FROM employee_demographics d
WHERE NOT EXISTS (
    SELECT 1
    FROM employee_salary s
    WHERE s.employee_id = d.employee_id
);


-- ================================================================
-- 9. SEMI JOIN (Find records that exist in the other table)
-- ================================================================

-- 9.1 Employees who have a salary record
SELECT
    d.employee_id,
    d.first_name,
    d.last_name
FROM employee_demographics d
WHERE EXISTS (
    SELECT 1
    FROM employee_salary s
    WHERE s.employee_id = d.employee_id
);

-- 9.2 Using IN (alternative for Semi Join)
SELECT
    d.employee_id,
    d.first_name,
    d.last_name
FROM employee_demographics d
WHERE d.employee_id IN (
    SELECT s.employee_id
    FROM employee_salary s
);


-- ================================================================
-- 10. JOIN with Additional Conditions
-- ================================================================

-- 10.1 JOIN with WHERE clause
SELECT
    d.first_name,
    d.last_name,
    d.age,
    d.gender,
    s.occupation,
    s.salary
FROM employee_demographics d
JOIN employee_salary s ON d.employee_id = s.employee_id
WHERE d.age > 30
  AND s.salary > 50000;

-- 10.2 JOIN with AND in ON clause
SELECT
    d.first_name,
    d.last_name,
    d.age,
    s.occupation,
    s.salary
FROM employee_demographics d
JOIN employee_salary s ON d.employee_id = s.employee_id
                       AND d.age > 30
                       AND s.salary > 50000;

-- 10.3 JOIN with GROUP BY
SELECT
    d.gender,
    COUNT(*) AS total_employees,
    ROUND(AVG(s.salary), 0) AS avg_salary,
    MAX(s.salary) AS highest_salary,
    MIN(s.salary) AS lowest_salary
FROM employee_demographics d
JOIN employee_salary s ON d.employee_id = s.employee_id
GROUP BY d.gender;

-- 10.4 JOIN with GROUP BY and HAVING
SELECT
    d.gender,
    COUNT(*) AS total_employees,
    ROUND(AVG(s.salary), 0) AS avg_salary,
    MAX(s.salary) AS highest_salary
FROM employee_demographics d
JOIN employee_salary s ON d.employee_id = s.employee_id
GROUP BY d.gender
HAVING AVG(s.salary) > 50000;

-- 10.5 JOIN with ORDER BY
SELECT
    d.first_name,
    d.last_name,
    d.age,
    s.occupation,
    s.salary
FROM employee_demographics d
JOIN employee_salary s ON d.employee_id = s.employee_id
ORDER BY s.salary DESC;


-- ================================================================
-- 11. MULTI-TABLE JOIN (3 Tables)
-- ================================================================

-- 11.1 INNER JOIN with 3 tables
SELECT
    d.employee_id,
    d.first_name,
    d.last_name,
    d.age,
    d.gender,
    s.occupation,
    s.salary,
    p.department_name
FROM employee_demographics d
INNER JOIN employee_salary s ON d.employee_id = s.employee_id
INNER JOIN parks_departments p ON s.dept_id = p.department_id
ORDER BY p.department_name, s.salary DESC;

-- 11.2 LEFT JOIN with 3 tables (all employees + department if available)
SELECT
    d.employee_id,
    d.first_name,
    d.last_name,
    d.age,
    d.gender,
    s.occupation,
    s.salary,
    p.department_name
FROM employee_demographics d
INNER JOIN employee_salary s ON d.employee_id = s.employee_id
LEFT JOIN parks_departments p ON s.dept_id = p.department_id
ORDER BY d.employee_id;

-- 11.3 All departments + employees (even empty departments)
SELECT
    p.department_name,
    d.first_name,
    d.last_name,
    s.salary
FROM parks_departments p
LEFT JOIN employee_salary s ON p.department_id = s.dept_id
LEFT JOIN employee_demographics d ON s.employee_id = d.employee_id
ORDER BY p.department_name;

-- 11.4 With GROUP BY on 3 tables
SELECT
    p.department_name,
    COUNT(*) AS total_employees,
    ROUND(AVG(s.salary), 0) AS avg_salary,
    MAX(s.salary) AS highest_salary,
    MIN(s.salary) AS lowest_salary
FROM employee_demographics d
INNER JOIN employee_salary s ON d.employee_id = s.employee_id
INNER JOIN parks_departments p ON s.dept_id = p.department_id
GROUP BY p.department_name
ORDER BY avg_salary DESC;


-- ================================================================
-- SUMMARY: ALL JOIN TYPES
-- ================================================================

-- INNER JOIN    - Only matching records from both tables
-- LEFT JOIN     - All records from left table + matching from right
-- RIGHT JOIN    - All records from right table + matching from left
-- CROSS JOIN    - Cartesian product (all combinations)
-- NATURAL JOIN  - Automatic join on same column names
-- SELF JOIN     - Join table to itself (requires aliases)
-- ANTI JOIN     - Records NOT in the other table (LEFT JOIN + WHERE ... IS NULL)
-- SEMI JOIN     - Records that EXIST in the other table (EXISTS or IN)
-- NON-EQUI JOIN - Join on non-equality conditions (>, <, BETWEEN)
-- MULTI-JOIN    - Joining 3 or more tables together