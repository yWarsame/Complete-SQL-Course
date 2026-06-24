-- ================================================================
-- PART 20 – STORED PROCEDURES
-- ================================================================

-- ================================================================
-- Use Database
-- ================================================================

USE parks_and_recreation;


-- ================================================================
-- 1. Simple Stored Procedure
-- ================================================================

DROP PROCEDURE IF EXISTS larg_salaries;

DELIMITER $$

CREATE PROCEDURE larg_salaries()
BEGIN
    SELECT *
    FROM employee_salary
    WHERE salary >= 50000
    ORDER BY salary DESC;
END $$

DELIMITER ;

CALL larg_salaries();


-- ================================================================
-- 2. Stored Procedure with Multiple Statements
-- ================================================================

DROP PROCEDURE IF EXISTS larg_salaries3;

DELIMITER $$

CREATE PROCEDURE larg_salaries3()
BEGIN
    SELECT *
    FROM employee_salary
    WHERE salary >= 50000
    ORDER BY salary DESC;
    
    SELECT *
    FROM employee_salary
    WHERE salary >= 10000
    ORDER BY salary DESC;
END $$

DELIMITER ;

CALL larg_salaries3();


-- ================================================================
-- 3. Stored Procedure with IN Parameter
-- ================================================================

DROP PROCEDURE IF EXISTS get_employee_by_salary;

DELIMITER $$

CREATE PROCEDURE get_employee_by_salary(
    IN min_salary INT
)
BEGIN
    SELECT *
    FROM employee_salary
    WHERE salary >= min_salary
    ORDER BY salary DESC;
END $$

DELIMITER ;

CALL get_employee_by_salary(60000);
CALL get_employee_by_salary(70000);


-- ================================================================
-- 4. Stored Procedure with Multiple IN Parameters
-- ================================================================

DROP PROCEDURE IF EXISTS get_employee_by_dept_salary;

DELIMITER $$

CREATE PROCEDURE get_employee_by_dept_salary(
    IN dept_id_param INT,
    IN min_salary_param INT
)
BEGIN
    SELECT *
    FROM employee_salary
    WHERE dept_id = dept_id_param
    AND salary >= min_salary_param
    ORDER BY salary DESC;
END $$

DELIMITER ;

CALL get_employee_by_dept_salary(1, 50000);
CALL get_employee_by_dept_salary(3, 60000);


-- ================================================================
-- 5. Stored Procedure with OUT Parameter
-- ================================================================

DROP PROCEDURE IF EXISTS get_avg_salary;

DELIMITER $$

CREATE PROCEDURE get_avg_salary(
    IN dept_id_param INT,
    OUT avg_salary_param DECIMAL(10, 2)
)
BEGIN
    SELECT AVG(salary) INTO avg_salary_param
    FROM employee_salary
    WHERE dept_id = dept_id_param;
END $$

DELIMITER ;

CALL get_avg_salary(1, @avg_salary);
SELECT @avg_salary AS avg_salary;


-- ================================================================
-- 6. Stored Procedure with JOIN
-- ================================================================

DROP PROCEDURE IF EXISTS get_employee_details;

DELIMITER $$

CREATE PROCEDURE get_employee_details()
BEGIN
    SELECT
        d.employee_id,
        d.first_name,
        d.last_name,
        d.age,
        d.gender,
        s.occupation,
        s.salary,
        p.department_name
    FROM employee_demographics d
    JOIN employee_salary s ON d.employee_id = s.employee_id
    LEFT JOIN parks_departments p ON s.dept_id = p.department_id
    ORDER BY s.salary DESC;
END $$

DELIMITER ;

CALL get_employee_details();


-- ================================================================
-- 7. Stored Procedure with IF Condition
-- ================================================================

DROP PROCEDURE IF EXISTS get_employee_by_gender_salary;

DELIMITER $$

CREATE PROCEDURE get_employee_by_gender_salary(
    IN gender_param VARCHAR(10),
    IN min_salary_param INT
)
BEGIN
    IF gender_param = 'Male' THEN
        SELECT *
        FROM employee_demographics d
        JOIN employee_salary s ON d.employee_id = s.employee_id
        WHERE d.gender = 'Male'
        AND s.salary >= min_salary_param
        ORDER BY s.salary DESC;
        
    ELSEIF gender_param = 'Female' THEN
        SELECT *
        FROM employee_demographics d
        JOIN employee_salary s ON d.employee_id = s.employee_id
        WHERE d.gender = 'Female'
        AND s.salary >= min_salary_param
        ORDER BY s.salary DESC;
        
    ELSE
        SELECT 'Invalid gender parameter. Use Male or Female.' AS Message;
    END IF;
END $$

DELIMITER ;

CALL get_employee_by_gender_salary('Male', 50000);
CALL get_employee_by_gender_salary('Female', 50000);
CALL get_employee_by_gender_salary('Invalid', 50000);


-- ================================================================
-- 8. Stored Procedure with CASE Statement
-- ================================================================

DROP PROCEDURE IF EXISTS get_employee_with_salary_level;

DELIMITER $$

CREATE PROCEDURE get_employee_with_salary_level()
BEGIN
    SELECT
        employee_id,
        first_name,
        last_name,
        salary,
        CASE
            WHEN salary >= 70000 THEN 'High'
            WHEN salary BETWEEN 50000 AND 69999 THEN 'Medium'
            ELSE 'Low'
        END AS salary_level
    FROM employee_salary
    ORDER BY salary DESC;
END $$

DELIMITER ;

CALL get_employee_with_salary_level();


-- ================================================================
-- 9. Stored Procedure with Age Range
-- ================================================================

DROP PROCEDURE IF EXISTS get_employees_by_age_range;

DELIMITER $$

CREATE PROCEDURE get_employees_by_age_range(
    IN min_age INT,
    IN max_age INT
)
BEGIN
    SELECT
        d.employee_id,
        d.first_name,
        d.last_name,
        d.age,
        d.gender,
        s.occupation,
        s.salary
    FROM employee_demographics d
    JOIN employee_salary s ON d.employee_id = s.employee_id
    WHERE d.age BETWEEN min_age AND max_age
    ORDER BY d.age DESC;
END $$

DELIMITER ;

CALL get_employees_by_age_range(30, 45);
CALL get_employees_by_age_range(20, 30);


-- ================================================================
-- 10. Stored Procedure with Department Statistics
-- ================================================================

DROP PROCEDURE IF EXISTS get_department_stats;

DELIMITER $$

CREATE PROCEDURE get_department_stats()
BEGIN
    SELECT
        p.department_name,
        COUNT(s.employee_id) AS total_employees,
        ROUND(AVG(s.salary), 0) AS avg_salary,
        MAX(s.salary) AS highest_salary,
        MIN(s.salary) AS lowest_salary,
        SUM(s.salary) AS total_salary_budget
    FROM parks_departments p
    LEFT JOIN employee_salary s ON p.department_id = s.dept_id
    GROUP BY p.department_id
    ORDER BY avg_salary DESC;
END $$

DELIMITER ;

CALL get_department_stats();


-- ================================================================
-- 11. Stored Procedure with Two OUT Parameters
-- ================================================================

DROP PROCEDURE IF EXISTS get_dept_min_max_salary;

DELIMITER $$

CREATE PROCEDURE get_dept_min_max_salary(
    IN dept_id_param INT,
    OUT min_salary_param DECIMAL(10, 2),
    OUT max_salary_param DECIMAL(10, 2)
)
BEGIN
    SELECT
        MIN(salary),
        MAX(salary)
    INTO
        min_salary_param,
        max_salary_param
    FROM employee_salary
    WHERE dept_id = dept_id_param;
END $$

DELIMITER ;

CALL get_dept_min_max_salary(1, @min_sal, @max_sal);
SELECT @min_sal AS min_salary, @max_sal AS max_salary;


-- ================================================================
-- 12. Stored Procedure with Transaction
-- ================================================================

DROP PROCEDURE IF EXISTS update_employee_salary;

DELIMITER $$

CREATE PROCEDURE update_employee_salary(
    IN emp_id INT,
    IN new_salary DECIMAL(10, 2)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Error occurred. Transaction rolled back.' AS Message;
    END;

    START TRANSACTION;
    
    UPDATE employee_salary
    SET salary = new_salary
    WHERE employee_id = emp_id;
    
    COMMIT;
    SELECT CONCAT('Salary updated for employee ID: ', emp_id) AS Message;
END $$

DELIMITER ;

CALL update_employee_salary(1, 80000);
CALL update_employee_salary(1, 75000);
