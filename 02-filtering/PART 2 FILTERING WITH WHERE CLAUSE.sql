-- 2.1 Comparison operators
-- Employees older than 30
SELECT *
FROM employee_demographics
WHERE age > 30;

-- Employees younger than 25
SELECT *
FROM employee_demographics
WHERE age < 25;

-- Employees with salary >= 60,000
SELECT *
FROM employee_salary
WHERE salary >= 60000;

-- Employees with salary between 40,000 and 70,000
SELECT *
FROM employee_salary
WHERE salary BETWEEN 40000 AND 70000;

-- 2.2 Equality and inequality
-- Female employees
SELECT *
FROM employee_demographics
WHERE gender = 'Female';

-- Male employees
SELECT *
FROM employee_demographics
WHERE gender = 'Male';

-- Non-male employees (!= or <>)
SELECT *
FROM employee_demographics
WHERE gender != 'Male';

SELECT *
FROM employee_demographics
WHERE gender <> 'Male';

-- 2.3 Date filtering
-- Employees born after 1985
SELECT *
FROM employee_demographics
WHERE birth_date > '1985-01-01';

-- Employees born before 1985
SELECT *
FROM employee_demographics
WHERE birth_date < '1985-01-01';

-- Employees born between 1980 and 1990
SELECT *
FROM employee_demographics
WHERE birth_date BETWEEN '1980-01-01' AND '1990-12-31';

-- 2.4 NULL handling
-- Check for NULL values (if any)
SELECT *
FROM employee_salary
WHERE salary IS NULL;

SELECT *
FROM employee_salary
WHERE salary IS NOT NULL;