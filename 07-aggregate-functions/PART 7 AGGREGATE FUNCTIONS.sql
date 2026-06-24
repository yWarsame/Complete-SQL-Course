-- 7.1 All aggregates on demographics
SELECT
    COUNT(*) AS total_employees,
    COUNT(DISTINCT gender) AS gender_count,
    ROUND(AVG(age), 1) AS average_age,
    MAX(age) AS oldest_age,
    MIN(age) AS youngest_age,
    SUM(age) AS total_age_years,
    MAX(age) - MIN(age) AS age_range
FROM employee_demographics;

-- 7.2 All aggregates on salary
SELECT
    COUNT(*) AS total_employees,
    ROUND(AVG(salary), 0) AS average_salary,
    MAX(salary) AS highest_salary,
    MIN(salary) AS lowest_salary,
    SUM(salary) AS total_salary_paid,
    MAX(salary) - MIN(salary) AS salary_range
FROM employee_salary;