-- 9.1 Group by gender and occupation
SELECT
    d.gender,
    s.occupation,
    COUNT(*) AS total_employees,
    ROUND(AVG(s.salary), 0) AS avg_salary,
    ROUND(AVG(d.age), 1) AS avg_age
FROM employee_demographics d
JOIN employee_salary s ON d.employee_id = s.employee_id
GROUP BY d.gender, s.occupation
ORDER BY d.gender, avg_salary DESC;

-- 9.2 Group by department and gender
SELECT
    s.dept_id,
    d.gender,
    COUNT(*) AS total_employees,
    ROUND(AVG(s.salary), 0) AS avg_salary,
    ROUND(AVG(d.age), 1) AS avg_age
FROM employee_salary s
JOIN employee_demographics d ON s.employee_id = d.employee_id
WHERE s.dept_id IS NOT NULL
GROUP BY s.dept_id, d.gender
ORDER BY s.dept_id, d.gender;