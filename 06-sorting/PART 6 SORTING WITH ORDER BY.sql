-- 6.1 Single column sorting
-- Youngest to oldest (ascending - default)
SELECT *
FROM employee_demographics
ORDER BY age;

-- Oldest to youngest (descending)
SELECT *
FROM employee_demographics
ORDER BY age DESC;

-- Highest salary first
SELECT *
FROM employee_salary
ORDER BY salary DESC;

-- 6.2 Multiple column sorting
-- Sort by gender (ascending), then by age (descending)
SELECT *
FROM employee_demographics
ORDER BY gender ASC, age DESC;

-- Sort by gender (female first), then by age (oldest first)
SELECT *
FROM employee_demographics
ORDER BY gender ASC, age DESC;

-- 6.3 Sorting with aliases
SELECT 
    first_name,
    last_name,
    salary,
    salary * 1.10 AS salary_with_bonus
FROM employee_salary
ORDER BY salary_with_bonus DESC;

-- 6.4 Sorting by column position
SELECT first_name, last_name, age
FROM employee_demographics
ORDER BY 3 DESC;  -- Sorts by age (3rd column)