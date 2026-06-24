-- 8.1 Group by gender
SELECT
    gender,
    COUNT(*) AS total_employees,
    ROUND(AVG(age), 1) AS avg_age,
    MAX(age) AS oldest,
    MIN(age) AS youngest,
    ROUND(AVG(age), 1) AS average_age
FROM employee_demographics
GROUP BY gender;

-- 8.2 Group by occupation
SELECT
    occupation,
    COUNT(*) AS total_employees,
    ROUND(AVG(salary), 0) AS avg_salary,
    MAX(salary) AS highest_salary,
    MIN(salary) AS lowest_salary,
    SUM(salary) AS total_salary
FROM employee_salary
GROUP BY occupation
ORDER BY avg_salary DESC;

-- 8.3 Group by department
SELECT
    dept_id,
    COUNT(*) AS total_employees,
    ROUND(AVG(salary), 0) AS avg_salary,
    MAX(salary) AS highest_salary,
    MIN(salary) AS lowest_salary
FROM employee_salary
WHERE dept_id IS NOT NULL
GROUP BY dept_id
ORDER BY avg_salary DESC;

-- 8.4 Group by gender with salary stats (requires JOIN)
SELECT
    d.gender,
    COUNT(*) AS total_employees,
    ROUND(AVG(s.salary), 0) AS avg_salary,
    MAX(s.salary) AS highest_salary,
    MIN(s.salary) AS lowest_salary,
    ROUND(AVG(d.age), 1) AS avg_age
FROM employee_demographics d
JOIN employee_salary s ON d.employee_id = s.employee_id
GROUP BY d.gender;