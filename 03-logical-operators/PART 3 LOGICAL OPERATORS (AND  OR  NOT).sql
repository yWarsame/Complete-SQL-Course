-- 3.1 AND operator
-- Male employees born after 1985
SELECT *
FROM employee_demographics
WHERE gender = 'Male'
  AND birth_date > '1985-01-01';

-- Female employees with salary > 60,000 (with JOIN)
SELECT 
    d.employee_id,
    d.first_name,
    d.last_name,
    d.gender,
    s.salary,
    s.occupation
FROM employee_demographics d
JOIN employee_salary s ON d.employee_id = s.employee_id
WHERE d.gender = 'Female'
  AND s.salary > 60000;

-- 3.2 OR operator
-- Employees born after 1985 OR older than 40
SELECT *
FROM employee_demographics
WHERE birth_date > '1985-01-01'
   OR age > 40;

-- Employees with salary < 40,000 OR > 80,000
SELECT *
FROM employee_salary
WHERE salary < 40000
   OR salary > 80000;

-- 3.3 NOT operator
-- Employees NOT born after 1985
SELECT *
FROM employee_demographics
WHERE NOT birth_date > '1985-01-01';

-- Employees NOT in Sales occupation
SELECT *
FROM employee_salary
WHERE NOT occupation = 'Sales';

-- 3.4 Combined logical operators
-- Female employees born after 1985 OR Male employees older than 40
SELECT *
FROM employee_demographics
WHERE (gender = 'Female' AND birth_date > '1985-01-01')
   OR (gender = 'Male' AND age > 40);