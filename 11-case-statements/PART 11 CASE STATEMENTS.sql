-- 11.1 Simple CASE - Age groups
SELECT
    employee_id,
    first_name,
    last_name,
    age,
    CASE 
        WHEN age < 25 THEN 'Young Adult'
        WHEN age BETWEEN 25 AND 35 THEN 'Adult'
        WHEN age BETWEEN 36 AND 50 THEN 'Middle Age'
        ELSE 'Senior'
    END AS age_group
FROM employee_demographics;

-- 11.2 CASE with salary bands
SELECT
    first_name,
    last_name,
    salary,
    CASE 
        WHEN salary < 40000 THEN 'Low Income'
        WHEN salary BETWEEN 40000 AND 60000 THEN 'Middle Income'
        WHEN salary BETWEEN 60001 AND 80000 THEN 'High Income'
        ELSE 'Top Earner'
    END AS income_bracket
FROM employee_salary;

-- 11.3 CASE with salary increase calculation
SELECT
    first_name,
    last_name,
    occupation,
    salary,
    CASE
        WHEN occupation = 'Finance' THEN salary * 1.10
        WHEN salary < 50000 THEN salary * 1.05
    -- or WHEN salary < 50000 THEN salary+(salary*0.05)
        WHEN salary > 50000 THEN salary * 1.07
        ELSE salary
    END AS new_salary,
    CASE
        WHEN dept_id =6 THEN salary*.10
        ELSE '0%'
    END AS Bonus
FROM employee_salary;