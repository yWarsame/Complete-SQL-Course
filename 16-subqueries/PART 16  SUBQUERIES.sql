-- ================================================================
-- PART 16 – SUBQUERIES
-- ================================================================

-- ================================================================
-- 1. SUBQUERY IN WHERE (IN)
-- ================================================================

-- 1.1 Employees who work in department 1
SELECT *
FROM employee_demographics
WHERE employee_id IN (
    SELECT employee_id
    FROM employee_salary
    WHERE dept_id = 1
);

-- 1.2 Employees with salary greater than 50000
SELECT *
FROM employee_demographics
WHERE employee_id IN (
    SELECT employee_id
    FROM employee_salary
    WHERE salary > 50000
);

-- 1.3 Employees NOT working in department 1
SELECT *
FROM employee_demographics
WHERE employee_id NOT IN (
    SELECT employee_id
    FROM employee_salary
    WHERE dept_id = 1
);
-- check data. 
SELECT DISTINCT occupation
FROM employee_salary
ORDER BY occupation;
-- 1.4 Employees with specific occupations
SELECT *
FROM employee_demographics
WHERE employee_id IN (
    SELECT employee_id
    FROM employee_salary
    WHERE occupation IN (
        'Deputy Director of Parks and Recreation',
        'Entrepreneur',
        'City Manager'
    )
);

-- 1.5 Employees from department 1 sorted by age
SELECT *
FROM employee_demographics
WHERE employee_id IN (
    SELECT employee_id
    FROM employee_salary
    WHERE dept_id = 1
)
ORDER BY age DESC;

-- ================================================================
-- 2. SUBQUERY IN WHERE (SCALAR)
-- ================================================================

-- 2.1 Employees with salary above company average
SELECT *
FROM employee_demographics
WHERE employee_id IN (
    SELECT employee_id
    FROM employee_salary
    WHERE salary > (SELECT AVG(salary) FROM employee_salary) -- 57750 
);

-- 2.2 Employees with salary above department average (Correlated)
SELECT *
FROM employee_demographics d
WHERE employee_id IN (
    SELECT s1.employee_id
    FROM employee_salary s1
    WHERE s1.salary > (
        SELECT AVG(s2.salary)
        FROM employee_salary s2
        WHERE s2.dept_id = s1.dept_id
    )
);

-- ================================================================
-- 3. SUBQUERY IN SELECT (SCALAR)
-- ================================================================

-- 3.1 Show salary and company average
SELECT
    first_name,
    salary,
    (SELECT AVG(salary) FROM employee_salary) AS company_avg_salary
FROM employee_salary;

-- 3.2 Show salary, company average, and difference
SELECT
    first_name,
    salary,
    (SELECT ROUND(AVG(salary), 0) FROM employee_salary) AS company_avg,
    salary - (SELECT ROUND(AVG(salary), 0) FROM employee_salary) AS salary_difference
FROM employee_salary
ORDER BY salary_difference DESC;

-- 3.3 Show salary and department average (Correlated)
SELECT
    first_name,
    salary,
    dept_id,
    (SELECT ROUND(AVG(s2.salary), 0)
     FROM employee_salary s2
     WHERE s2.dept_id = s1.dept_id) AS dept_avg_salary
FROM employee_salary s1
ORDER BY dept_id;

-- ================================================================
-- 4. SUBQUERY IN FROM (DERIVED TABLE)
-- ================================================================

-- 4.1 Gender statistics from subquery
SELECT
    gender,
    avg_age,
    max_age,
    min_age,
    total_count
FROM (
    SELECT
        gender,
        ROUND(AVG(age), 1) AS avg_age,
        MAX(age) AS max_age,
        MIN(age) AS min_age,
        COUNT(age) AS total_count
    FROM employee_demographics
    GROUP BY gender
) AS agg_table;

-- 4.2 Filter derived table with WHERE
SELECT
    gender,
    avg_age,
    max_age,
    min_age
FROM (
    SELECT
        gender,
        ROUND(AVG(age), 1) AS avg_age,
        MAX(age) AS max_age,
        MIN(age) AS min_age,
        COUNT(age) AS total_count
    FROM employee_demographics
    GROUP BY gender
) AS agg_table
WHERE avg_age > 30;

-- 4.3 Average of max_age from derived table
SELECT AVG(max_age) AS avg_of_max_age
FROM (
    SELECT
        gender,
        ROUND(AVG(age), 1) AS avg_age,
        MAX(age) AS max_age,
        MIN(age) AS min_age,
        COUNT(age) AS total_count
    FROM employee_demographics
    GROUP BY gender
) AS agg_table;

-- ================================================================
-- 5. SUBQUERY WITH EXISTS (SEMI JOIN)
-- ================================================================

-- 5.1 Employees who have a salary record
SELECT *
FROM employee_demographics d
WHERE EXISTS (
    SELECT 1
    FROM employee_salary s
    WHERE s.employee_id = d.employee_id
);

-- 5.2 Employees with salary greater than 60000
SELECT *
FROM employee_demographics d
WHERE EXISTS (
    SELECT 1
    FROM employee_salary s
    WHERE s.employee_id = d.employee_id
    AND s.salary > 60000
);

-- 5.3 Employees in department 1
SELECT *
FROM employee_demographics d
WHERE EXISTS (
    SELECT 1
    FROM employee_salary s
    WHERE s.employee_id = d.employee_id
    AND s.dept_id = 1
);

-- ================================================================
-- 6. SUBQUERY WITH NOT EXISTS (ANTI JOIN)
-- ================================================================

-- 6.1 Employees with NO salary record
SELECT *
FROM employee_demographics d
WHERE NOT EXISTS (
    SELECT 1
    FROM employee_salary s
    WHERE s.employee_id = d.employee_id
);

-- 6.2 Employees with NO salary in department 1
SELECT *
FROM employee_demographics d
WHERE NOT EXISTS (
    SELECT 1
    FROM employee_salary s
    WHERE s.employee_id = d.employee_id
    AND s.dept_id = 1
);

-- ================================================================
-- 7. SUBQUERY WITH IN AND GROUP BY (NESTED)
-- ================================================================

-- 7.1 Employees in departments with average salary > 60000
SELECT *
FROM employee_demographics
WHERE employee_id IN (
    SELECT employee_id
    FROM employee_salary
    WHERE dept_id IN (
        SELECT dept_id
        FROM employee_salary
        GROUP BY dept_id
        HAVING AVG(salary) > 60000
    )
);

-- 7.2 Employees in departments with highest average salary
SELECT *
FROM employee_demographics
WHERE employee_id IN (
    SELECT employee_id
    FROM employee_salary
    WHERE dept_id = (
        SELECT dept_id
        FROM employee_salary
        GROUP BY dept_id
        ORDER BY AVG(salary) DESC
        LIMIT 1
    )
);

-- ================================================================
-- 8. SUBQUERY WITH JOIN
-- ================================================================

-- 8.1 Employees with salary > 60000 (with JOIN)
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
JOIN employee_salary s ON d.employee_id = s.employee_id
WHERE d.employee_id IN (
    SELECT employee_id
    FROM employee_salary
    WHERE salary > 60000
)
ORDER BY s.salary DESC;

-- 8.2 Full employee report with salary comparison (Correlated)
SELECT
    d.employee_id,
    d.first_name,
    d.last_name,
    d.age,
    d.gender,
    s.occupation,
    s.salary,
    s.dept_id,
    (SELECT ROUND(AVG(s2.salary), 0)
     FROM employee_salary s2
     WHERE s2.dept_id = s.dept_id) AS dept_avg_salary,
    CASE
        WHEN s.salary > (SELECT AVG(s2.salary)
                         FROM employee_salary s2
                         WHERE s2.dept_id = s.dept_id)
        THEN 'Above Dept Avg'
        WHEN s.salary < (SELECT AVG(s2.salary)
                         FROM employee_salary s2
                         WHERE s2.dept_id = s.dept_id)
        THEN 'Below Dept Avg'
        ELSE 'Dept Avg'
    END AS salary_status
FROM employee_demographics d
JOIN employee_salary s ON d.employee_id = s.employee_id
ORDER BY s.dept_id, s.salary DESC;

-- ================================================================
-- 9. SUBQUERY WITH ANY / ALL
-- ================================================================

-- 9.1 Employees with salary greater than ANY salary in department 1
SELECT
    first_name,
    last_name,
    salary
FROM employee_salary
WHERE salary > ANY (
    SELECT salary
    FROM employee_salary
    WHERE dept_id = 1
)
ORDER BY salary DESC;

-- 9.2 Employees with salary greater than ALL salaries in department 1
SELECT
    first_name,
    last_name,
    salary
FROM employee_salary
WHERE salary > ALL (
    SELECT salary
    FROM employee_salary
    WHERE dept_id = 1
)
ORDER BY salary DESC;

-- ================================================================
-- 10. SUBQUERY WITH EXISTS and JOIN
-- ================================================================

-- 10.1 Employees with salary record (using EXISTS)
SELECT
    d.employee_id,
    d.first_name,
    d.last_name,
    d.age,
    d.gender
FROM employee_demographics d
WHERE EXISTS (
    SELECT 1
    FROM employee_salary s
    WHERE s.employee_id = d.employee_id
    AND s.salary > 50000
)
ORDER BY d.age DESC;

-- 10.2 Employees with salary record and department info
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
JOIN employee_salary s ON d.employee_id = s.employee_id
WHERE EXISTS (
    SELECT 1
    FROM employee_salary s2
    WHERE s2.employee_id = d.employee_id
    AND s2.salary > 60000
)
ORDER BY s.salary DESC;