-- ================================================================
-- PART 21 TRIGGERS AND EVENTS
-- ================================================================

-- ================================================================
-- Use Database
-- ================================================================

USE parks_and_recreation;


-- ================================================================
-- Check Tables
-- ================================================================

SELECT *
FROM employee_demographics;

SELECT *
FROM employee_salary;


-- ================================================================
-- SECTION 1 – TRIGGER
-- ================================================================

-- Drop trigger if exists
DROP TRIGGER IF EXISTS employee_inster;

DELIMITER $$

CREATE TRIGGER employee_inster
AFTER INSERT ON employee_salary
FOR EACH ROW 
BEGIN
    INSERT INTO employee_demographics (employee_id, first_name, last_name)
    VALUES (NEW.employee_id, NEW.first_name, NEW.last_name);
END $$

DELIMITER ;


-- ================================================================
-- Test Trigger
-- ================================================================

INSERT INTO employee_salary (employee_id, first_name, last_name, occupation, salary, dept_id)
VALUES (14, 'Jean-Ralphio', 'Saperstin', 'Entertainment 720 CEO', 1000000, NULL);

-- Check both tables
SELECT * FROM employee_salary WHERE employee_id = 14;
SELECT * FROM employee_demographics WHERE employee_id = 14;


-- ================================================================
-- SECTION 2 – EVENTS
-- ================================================================

-- Check if Event Scheduler is ON
SHOW VARIABLES LIKE 'event%';

-- Turn Event Scheduler ON (if OFF)
SET GLOBAL event_scheduler = ON;


-- ================================================================
-- Create Event: Delete Retirees (age >= 60)
-- ================================================================

DROP EVENT IF EXISTS delete_retirees;

DELIMITER $$

CREATE EVENT delete_retirees
ON SCHEDULE EVERY 30 SECOND
DO
BEGIN
    DELETE FROM employee_demographics
    WHERE age >= 60;
END $$

DELIMITER ;


-- ================================================================
-- Check Events
-- ================================================================

SHOW EVENTS;


-- ================================================================
-- Check Event Scheduler Status
-- ================================================================

SHOW VARIABLES LIKE 'event%';


-- ================================================================
-- Clean Up
-- ================================================================

-- Drop trigger
DROP TRIGGER IF EXISTS employee_inster;

-- Drop event
DROP EVENT IF EXISTS delete_retirees;

-- Delete test data
DELETE FROM employee_salary WHERE employee_id = 14;
DELETE FROM employee_demographics WHERE employee_id = 14;