-- Limit & Aliasing

SELECT *
FROM employee_demographics
ORDER BY age DESC
LIMIT 2 , 1 -- i start postion 2 and take one after 
;

-- Aliasing

SELECT 
	gender, 
    AVG (age) AS avg_age
FROM  employee_demographics
GROUP BY gender 
HAVING avg_age > 40
;
