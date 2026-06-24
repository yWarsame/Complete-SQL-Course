-- ================================================================
-- PART 15 – STRING FUNCTIONS
-- ================================================================

-- 1. LENGTH – Returns the length of a string
SELECT
    first_name,
    LENGTH(first_name) AS name_length
FROM employee_demographics;


-- 2. UPPER – Converts a string to uppercase
SELECT
    first_name,
    UPPER(first_name) AS upper_case
FROM employee_demographics;


-- 3. LOWER – Converts a string to lowercase
SELECT
    first_name,
    LOWER(first_name) AS lower_case
FROM employee_demographics;


-- 4. CONCAT – Joins two or more strings together
SELECT
    first_name,
    last_name,
    CONCAT(first_name, ' ', last_name) AS full_name
FROM employee_demographics;


-- 5. SUBSTRING – Extracts a portion of a string
SELECT
    first_name,
    SUBSTRING(first_name, 1, 3) AS first_three_letters
FROM employee_demographics;


-- 6. LEFT – Extracts characters from the left side
SELECT
    first_name,
    LEFT(first_name, 3) AS first_three_letters
FROM employee_demographics;


-- 7. RIGHT – Extracts characters from the right side
SELECT
    first_name,
    RIGHT(first_name, 3) AS last_three_letters
FROM employee_demographics;


-- 8. POSITION – Returns the position of a substring
SELECT
    first_name,
    POSITION('e' IN first_name) AS position_of_e
FROM employee_demographics;


-- 9. LOCATE – Returns the position of a substring (alternative)
SELECT
    first_name,
    LOCATE('e', first_name) AS position_of_e
FROM employee_demographics;


-- 10. TRIM – Removes leading and trailing spaces
SELECT
    '   Hello World   ' AS original,
    TRIM('   Hello World   ') AS trimmed;


-- 11. LTRIM – Removes leading spaces (left side)
SELECT
    '   Hello World   ' AS original,
    LTRIM('   Hello World   ') AS left_trimmed;


-- 12. RTRIM – Removes trailing spaces (right side)
SELECT
    '   Hello World   ' AS original,
    RTRIM('   Hello World   ') AS right_trimmed;


-- 13. REPLACE – Replaces occurrences of a substring
SELECT
    first_name,
    REPLACE(first_name, 'a', 'o') AS replaced_name
FROM employee_demographics;


-- 14. REVERSE – Reverses a string
SELECT
    first_name,
    REVERSE(first_name) AS reversed_name
FROM employee_demographics;


-- 15. COALESCE – Returns the first non-NULL value
SELECT
    first_name,
    last_name,
    COALESCE(NULL, 'Default') AS result
FROM employee_demographics;


-- 16. NULLIF – Returns NULL if two values are equal
SELECT
    first_name,
    NULLIF(first_name, 'Leslie') AS result
FROM employee_demographics;


-- 17. CONCAT_WS – Concatenates with a separator
SELECT
    CONCAT_WS(' | ', first_name, last_name, age) AS combined_data
FROM employee_demographics;


-- 18. INSTR – Returns the position of a substring
SELECT
    first_name,
    INSTR(first_name, 'e') AS position_of_e
FROM employee_demographics;


-- 19. SUBSTRING_INDEX – Extracts substring before a delimiter
SELECT
    first_name,
    SUBSTRING_INDEX(first_name, 'e', 1) AS before_e
FROM employee_demographics;


-- 20. LPAD – Left pads a string with a character
SELECT
    first_name,
    LPAD(first_name, 10, '*') AS left_padded
FROM employee_demographics;


-- 21. RPAD – Right pads a string with a character
SELECT
    first_name,
    RPAD(first_name, 10, '*') AS right_padded
FROM employee_demographics;


-- 22. Combined String Functions
SELECT
    first_name,
    last_name,
    CONCAT(UPPER(first_name), ' ', LOWER(last_name)) AS formatted_name,
    LENGTH(CONCAT(first_name, ' ', last_name)) AS full_name_length,
    SUBSTRING(CONCAT(first_name, ' ', last_name), 1, 10) AS first_10_chars
FROM employee_demographics;

-- 23. Extract birth month, day, or year from birth date.
-- 23b. birth year
SELECT
    first_name,
    last_name,
    birth_date,
    substring(birth_date,1,4) AS birth_year
FROM employee_demographics;
-- 23a. birth month
SELECT
    first_name,
    last_name,
    birth_date,
    substring(birth_date,6,2) AS birth_month
FROM employee_demographics;

-- 23c. birth day
SELECT
    first_name,
    last_name,
    birth_date,
    substring(birth_date,9,2) AS birth_day
FROM employee_demographics;
