-- 1.1 Select all columns
SELECT * FROM employee_demographics;
SELECT * FROM employee_salary;

-- 1.2 Select specific columns
SELECT 
    employee_id,
    first_name,
    last_name,
    age,
    gender
FROM employee_demographics;

-- 1.3 Select with column aliases (renaming columns for display)
SELECT 
    employee_id AS "ID",
    first_name AS "First Name",
    last_name AS "Last Name",
    age AS "Age",
    gender AS "Gender"
FROM employee_demographics;

-- 1.4 Select distinct values
SELECT DISTINCT gender FROM employee_demographics;
SELECT DISTINCT occupation FROM employee_salary;
SELECT DISTINCT dept_id FROM employee_salary;