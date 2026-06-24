-- 5.1 % wildcard (any number of characters)
-- First name starts with 'A'
SELECT *
FROM employee_demographics
WHERE first_name LIKE 'A%';

-- First name ends with 'a'
SELECT *
FROM employee_demographics
WHERE first_name LIKE '%a';

-- Last name ends with 'son'
SELECT *
FROM employee_demographics
WHERE first_name LIKE '%om';

-- Occupation contains 'Man'
SELECT *
FROM employee_salary
WHERE occupation LIKE '%Man%';

-- 5.2 _ wildcard (exactly one character)
-- First name with exactly 3 letters starting with 'a'
SELECT *
FROM employee_demographics
WHERE first_name LIKE 'a__';

-- First name with exactly 4 letters
SELECT *
FROM employee_demographics
WHERE first_name LIKE '____';

-- 5.3 Combined % and _
-- First name starts with 'a' and has at least 3 characters
SELECT *
FROM employee_demographics
WHERE first_name LIKE 'a__%';

-- First name starts with 'J' and has exactly 4 characters
SELECT *
FROM employee_demographics
WHERE first_name LIKE 'J____';

-- 5.4 Pattern matching on dates
-- Born in 1989
SELECT *
FROM employee_demographics
WHERE birth_date LIKE '1989%';

-- Born on the 15th of any month
SELECT *
FROM employee_demographics
WHERE birth_date LIKE '%-11';