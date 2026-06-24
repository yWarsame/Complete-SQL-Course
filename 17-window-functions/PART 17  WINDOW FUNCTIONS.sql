-- ================================================================
-- PART 17 – WINDOW FUNCTIONS
-- ================================================================

-- 1. ROW_NUMBER – Assign sequential number to each row
SELECT
    employee_id,
    first_name,
    last_name,
    salary,
    ROW_NUMBER() OVER (ORDER BY salary DESC) AS row_num
FROM employee_salary;


-- 2. RANK – Rank with gaps
SELECT
    employee_id,
    first_name,
    last_name,
    salary,
    RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM employee_salary;


-- 3. DENSE_RANK – Rank without gaps
SELECT
    employee_id,
    first_name,
    last_name,
    salary,
    DENSE_RANK() OVER (ORDER BY salary DESC) AS dense_salary_rank
FROM employee_salary;


-- 4. ROW_NUMBER, RANK, DENSE_RANK together
SELECT
    employee_id,
    first_name,
    last_name,
    salary,
    ROW_NUMBER() OVER (ORDER BY salary DESC) AS row_num,
    RANK() OVER (ORDER BY salary DESC) AS salary_rank,
    DENSE_RANK() OVER (ORDER BY salary DESC) AS dense_salary_rank
FROM employee_salary;


-- 5. PARTITION BY – Rank within each group
SELECT
    employee_id,
    first_name,
    last_name,
    dept_id,
    salary,
    RANK() OVER (PARTITION BY dept_id ORDER BY salary DESC) AS rank_in_dept
FROM employee_salary
WHERE dept_id IS NOT NULL
ORDER BY dept_id, salary DESC;


-- 6. PARTITION BY with multiple groups
SELECT
    s.employee_id,
    s.first_name,
    s.last_name,
    s.dept_id,
    d.gender,
    s.salary,
    ROW_NUMBER() OVER (PARTITION BY s.dept_id, d.gender ORDER BY s.salary DESC) AS rank_in_group
FROM employee_salary s
JOIN employee_demographics d ON s.employee_id = d.employee_id
WHERE s.dept_id IS NOT NULL
ORDER BY s.dept_id, d.gender, s.salary DESC;


-- 7. LAG – Get previous row value 
-- LAG retrieves the value from the previous row in the same column.
SELECT
    employee_id,
    first_name,
    salary,
    LAG(salary) OVER (ORDER BY salary) AS previous_salary
FROM employee_salary;


-- 8. LAG with offset
SELECT
    employee_id,
    first_name,
    salary,
    LAG(salary, 2) OVER (ORDER BY salary) AS two_rows_back
FROM employee_salary;


-- 9. LEAD – Get next row value
-- LEAD retrieves the value from the next row in the same column.
SELECT
    employee_id,
    first_name,
    salary,
    LEAD(salary) OVER (ORDER BY salary) AS next_salary
FROM employee_salary;


-- 10. LEAD with offset
SELECT
    employee_id,
    first_name,
    salary,
    LEAD(salary, 2) OVER (ORDER BY salary) AS two_rows_forward
FROM employee_salary;


-- 11. LAG and LEAD with PARTITION BY
SELECT
    employee_id,
    first_name,
    dept_id,
    salary,
    LAG(salary) OVER (PARTITION BY dept_id ORDER BY salary) AS previous_dept_salary,
    LEAD(salary) OVER (PARTITION BY dept_id ORDER BY salary) AS next_dept_salary
FROM employee_salary
WHERE dept_id IS NOT NULL
ORDER BY dept_id, salary;


-- 12. FIRST_VALUE – First value in window
-- FIRST_VALUE returns the first value in a sorted window (group).
SELECT
    employee_id,
    first_name,
    dept_id,
    salary,
    FIRST_VALUE(salary) OVER (PARTITION BY dept_id ORDER BY salary) AS lowest_in_dept
FROM employee_salary
WHERE dept_id IS NOT NULL
ORDER BY dept_id, salary;


-- 13. LAST_VALUE – Last value in window
-- LAST_VALUE only sees rows up to the current row
SELECT
    employee_id,
    first_name,
    dept_id,
    salary,
    LAST_VALUE(salary) OVER (PARTITION BY dept_id ORDER BY salary ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS highest_in_dept
FROM employee_salary
WHERE dept_id IS NOT NULL
ORDER BY dept_id, salary;


-- 14. SUM with OVER – Running total
SELECT
    employee_id,
    first_name,
    salary,
    SUM(salary) OVER (ORDER BY employee_id) AS running_total
FROM employee_salary;


-- 15. SUM with PARTITION BY – Running total per group
SELECT
    employee_id,
    first_name,
    dept_id,
    salary,
    SUM(salary) OVER (PARTITION BY dept_id ORDER BY employee_id) AS running_total_dept
FROM employee_salary
WHERE dept_id IS NOT NULL
ORDER BY dept_id, employee_id;


-- 16. AVG with OVER – Moving average
SELECT
    employee_id,
    first_name,
    salary,
    AVG(salary) OVER (ORDER BY employee_id ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING) AS moving_avg_3
FROM employee_salary;


-- 17. COUNT with OVER
SELECT
    employee_id,
    first_name,
    dept_id,
    salary,
    COUNT(*) OVER (PARTITION BY dept_id) AS total_in_dept
FROM employee_salary
WHERE dept_id IS NOT NULL
ORDER BY dept_id, employee_id;


-- 18. NTILE – Divide into buckets
-- NTILE divides the rows into equal groups (buckets) and assigns a bucket number to each row.
SELECT
    employee_id,
    first_name,
    salary,
    NTILE(4) OVER (ORDER BY salary DESC) AS salary_quartile
FROM employee_salary;


-- 19. NTILE with PARTITION BY
SELECT
    employee_id,
    first_name,
    dept_id,
    salary,
    NTILE(2) OVER (PARTITION BY dept_id ORDER BY salary) AS salary_half
FROM employee_salary
WHERE dept_id IS NOT NULL
ORDER BY dept_id, salary;


-- 20. Combined Window Functions
SELECT
    employee_id,
    first_name,
    last_name,
    salary,
    dept_id,
    RANK() OVER (PARTITION BY dept_id ORDER BY salary DESC) AS rank_in_dept,
    LAG(salary) OVER (PARTITION BY dept_id ORDER BY salary) AS prev_salary,
    LEAD(salary) OVER (PARTITION BY dept_id ORDER BY salary) AS next_salary,
    SUM(salary) OVER (PARTITION BY dept_id) AS total_dept_salary,
    ROUND(AVG(salary) OVER (PARTITION BY dept_id), 0) AS avg_dept_salary,
    ROUND(100.0 * salary / SUM(salary) OVER (PARTITION BY dept_id), 1) AS percentage_of_dept
FROM employee_salary
WHERE dept_id IS NOT NULL
ORDER BY dept_id, salary DESC;