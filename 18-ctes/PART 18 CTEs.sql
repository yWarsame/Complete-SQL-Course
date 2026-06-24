-- ================================================================
-- PART 18 – CTEs (Common Table Expressions)
-- ================================================================

-- ================================================================
-- 1. Basic CTE
-- ================================================================

WITH CTE_Example AS (
    SELECT 
        gender, 
        AVG(salary) AS avg_sal,
        MAX(salary) AS max_sal, 
        MIN(salary) AS min_sal, 
        COUNT(salary) AS count_sal
    FROM employee_demographics dem
    JOIN employee_salary sal
        ON dem.employee_id = sal.employee_id
    GROUP BY gender
)
SELECT *
FROM CTE_Example;


-- 2. CTE with Aggregation on CTE Result

WITH CTE_Example AS (
    SELECT 
        gender, 
        ROUND(AVG(salary), 2) AS avg_sal,
        ROUND(MAX(salary), 2) AS max_sal, 
        ROUND(MIN(salary), 2) AS min_sal, 
        COUNT(salary) AS count_sal
    FROM employee_demographics dem
    JOIN employee_salary sal
        ON dem.employee_id = sal.employee_id
    GROUP BY gender
)
SELECT
    ROUND(AVG(avg_sal), 2) AS overall_avg_salary
FROM CTE_Example;

-- ================================================================
-- 3. Same Result with Subquery (Less Professional)
-- ================================================================

SELECT ROUND(AVG(avg_sal),2) AS overall_avg_salary
FROM (
    SELECT
        gender, 
        AVG(salary) AS avg_sal,
        MAX(salary) AS max_sal, 
        MIN(salary) AS min_sal, 
        COUNT(salary) AS count_sal
    FROM employee_demographics dem
    JOIN employee_salary sal
        ON dem.employee_id = sal.employee_id
    GROUP BY gender
) AS example_subquery;


-- ================================================================
-- 4. Multiple CTEs
-- ================================================================

WITH CTE_Example AS (
    SELECT 
        employee_id,
        gender,
        birth_date
    FROM employee_demographics
    WHERE birth_date > '1985-01-01'
),
CTE_Example2 AS (
    SELECT 
        employee_id,
        salary
    FROM employee_salary
    WHERE salary > 50000
)
SELECT *
FROM CTE_Example
JOIN CTE_Example2
    ON CTE_Example.employee_id = CTE_Example2.employee_id;


-- ================================================================
-- 5. CTE with Column Aliases
-- ================================================================

WITH CTE_Example (Gender, AVG_Sal, Max_Sal, Min_Sal, Count_Sal) AS (
    SELECT 
        gender, 
        AVG(salary),
        MAX(salary), 
        MIN(salary), 
        COUNT(salary)
    FROM employee_demographics dem
    JOIN employee_salary sal
        ON dem.employee_id = sal.employee_id
    GROUP BY gender
)
SELECT *
FROM CTE_Example;


-- ================================================================
-- 6. CTE with WHERE Clause
-- ================================================================

WITH HighEarners AS (
    SELECT
        employee_id,
        first_name,
        last_name,
        salary
    FROM employee_salary
    WHERE salary > 60000
)
SELECT *
FROM HighEarners
ORDER BY salary DESC;


-- ================================================================
-- 7. CTE with JOIN
-- ================================================================

WITH FemaleEmployees AS (
    SELECT
        employee_id,
        first_name,
        last_name,
        gender
    FROM employee_demographics
    WHERE gender = 'Female'
)
SELECT
    f.first_name,
    f.last_name,
    s.salary,
    s.occupation
FROM FemaleEmployees f
JOIN employee_salary s ON f.employee_id = s.employee_id
ORDER BY s.salary DESC;


-- ================================================================
-- 8. CTE with Window Function
-- ================================================================

WITH RankedSalaries AS (
    SELECT
        employee_id,
        first_name,
        last_name,
        salary,
        RANK() OVER (ORDER BY salary DESC) AS salary_rank
    FROM employee_salary
)
SELECT *
FROM RankedSalaries
WHERE salary_rank <= 3;


-- ================================================================
-- 9. CTE with Multiple Aggregations
-- ================================================================

WITH DepartmentStats AS (
    SELECT
        dept_id,
        COUNT(*) AS total_employees,
        ROUND(AVG(salary), 0) AS avg_salary,
        MAX(salary) AS highest_salary,
        MIN(salary) AS lowest_salary
    FROM employee_salary
    WHERE dept_id IS NOT NULL
    GROUP BY dept_id
)
SELECT
    d.department_name,
    ds.total_employees,
    ds.avg_salary,
    ds.highest_salary,
    ds.lowest_salary
FROM DepartmentStats ds
JOIN parks_departments d ON ds.dept_id = d.department_id
ORDER BY ds.avg_salary DESC;


-- ================================================================
-- 10. CTE with UNION
-- ================================================================

WITH OldEmployees AS (
    SELECT
        employee_id,
        first_name,
        last_name,
        age,
        'Old' AS category
    FROM employee_demographics
    WHERE age > 40
),
YoungEmployees AS (
    SELECT
        employee_id,
        first_name,
        last_name,
        age,
        'Young' AS category
    FROM employee_demographics
    WHERE age <= 40
)
SELECT * FROM OldEmployees
UNION
SELECT * FROM YoungEmployees
ORDER BY age DESC;

-- ================================================================
-- 11. CTE with UPDATE, DELETE (Examples)
-- ================================================================

-- UPDATE with CTE
WITH HighEarners AS (
    SELECT employee_id
    FROM employee_salary
    WHERE salary > 70000
)
UPDATE employee_salary
SET salary = salary * 1.10
WHERE employee_id IN (SELECT employee_id FROM HighEarners);


-- DELETE with CTE
WITH LowEarners AS (
    SELECT employee_id
    FROM employee_salary
    WHERE salary < 30000
)
DELETE FROM employee_salary
WHERE employee_id IN (SELECT employee_id FROM LowEarners);