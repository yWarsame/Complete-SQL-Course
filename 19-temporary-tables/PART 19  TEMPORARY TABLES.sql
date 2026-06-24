-- ================================================================
-- PART 19 – TEMPORARY TABLES
-- ================================================================

-- ================================================================
-- 1. Create Temporary Table with Columns
-- ================================================================

CREATE TEMPORARY TABLE temp_table
(
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    favorite_movie VARCHAR(100)
);

-- Insert data into temporary table
INSERT INTO temp_table
VALUES ('Yasin', 'Warsame', 'The Black List');

-- View temporary table
SELECT *
FROM temp_table;


-- ================================================================
-- 2. View Salary Table
-- ================================================================

SELECT *
FROM employee_salary;


-- ================================================================
-- 3. Create Temporary Table from SELECT
-- ================================================================

CREATE TEMPORARY TABLE salary_over_50k AS
SELECT *
FROM employee_salary
WHERE salary >= 50000;

-- View temporary table
SELECT *
FROM salary_over_50k;


-- ================================================================
-- 4. Drop Temporary Table (Optional)
-- ================================================================

DROP TEMPORARY TABLE temp_table;
DROP TEMPORARY TABLE salary_over_50k;


-- ================================================================
-- 5. Multiple Temporary Tables
-- ================================================================

-- Create temp table for high earners
CREATE TEMPORARY TABLE high_earners AS
SELECT
    employee_id,
    first_name,
    last_name,
    salary
FROM employee_salary
WHERE salary > 70000;

-- Create temp table for female employees
CREATE TEMPORARY TABLE female_employees AS
SELECT
    employee_id,
    first_name,
    last_name,
    gender
FROM employee_demographics
WHERE gender = 'Female';

-- Join both temp tables
SELECT
    h.first_name,
    h.last_name,
    h.salary,
    f.gender
FROM high_earners h
JOIN female_employees f ON h.employee_id = f.employee_id
ORDER BY h.salary DESC;


-- ================================================================
-- 6. Temporary Table with Aggregation
-- ================================================================

CREATE TEMPORARY TABLE dept_avg_salary AS
SELECT
    dept_id,
    ROUND(AVG(salary), 2) AS avg_salary,
    COUNT(*) AS total_employees
FROM employee_salary
WHERE dept_id IS NOT NULL
GROUP BY dept_id;

SELECT *
FROM dept_avg_salary
ORDER BY avg_salary DESC;


-- ================================================================
-- 7. Temporary Table with CTE (Combination)
-- ================================================================

CREATE TEMPORARY TABLE employee_report AS
WITH department_stats AS (
    SELECT
        dept_id,
        ROUND(AVG(salary), 0) AS dept_avg
    FROM employee_salary
    WHERE dept_id IS NOT NULL
    GROUP BY dept_id
)
SELECT
    d.employee_id,
    d.first_name,
    d.last_name,
    d.age,
    d.gender,
    s.salary,
    s.occupation,
    s.dept_id,
    ds.dept_avg
FROM employee_demographics d
JOIN employee_salary s ON d.employee_id = s.employee_id
LEFT JOIN department_stats ds ON s.dept_id = ds.dept_id;

SELECT *
FROM employee_report
ORDER BY salary DESC;


-- ================================================================
-- 8. Temporary Table with Data Types
-- ================================================================

CREATE TEMPORARY TABLE temp_data_types
(
    id INT,
    name VARCHAR(50),
    age INT,
    salary DECIMAL(10, 2),
    birth_date DATE,
    is_active BOOLEAN
);

INSERT INTO temp_data_types
VALUES
(1, 'John Doe', 30, 55000.00, '1994-01-01', TRUE),
(2, 'Jane Smith', 25, 48000.00, '1999-02-15', FALSE);

SELECT *
FROM temp_data_types;


-- ================================================================
-- 9. Check Temporary Tables (View Structure)
-- ================================================================

-- Shows all temporary tables (MySQL)
SHOW TABLES;

-- Show table structure
DESCRIBE temp_table;
DESCRIBE salary_over_50k;


-- ================================================================
-- 10. Clean Up – Drop All Temporary Tables
-- ================================================================

DROP TEMPORARY TABLE IF EXISTS temp_table;
DROP TEMPORARY TABLE IF EXISTS salary_over_50k;
DROP TEMPORARY TABLE IF EXISTS high_earners;
DROP TEMPORARY TABLE IF EXISTS female_employees;
DROP TEMPORARY TABLE IF EXISTS dept_avg_salary;
DROP TEMPORARY TABLE IF EXISTS employee_report;
DROP TEMPORARY TABLE IF EXISTS temp_data_types;