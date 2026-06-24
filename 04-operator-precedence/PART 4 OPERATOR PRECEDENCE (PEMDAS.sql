-- Without parentheses - ambiguous evaluation
SELECT *
FROM employee_demographics
WHERE gender = 'Female'
   OR gender = 'Male'
  AND age > 30;

-- With parentheses - clear intention
-- Female employees OR (Male employees older than 30)
SELECT *
FROM employee_demographics
WHERE gender = 'Female'
   OR (gender = 'Male' AND age > 30);

-- (Female OR Male) AND age > 30
SELECT *
FROM employee_demographics
WHERE (gender = 'Female' OR gender = 'Male')
  AND age > 30;