

SELECT * 
FROM employee_salary
WHERE salary < 50000
;

SELECT * 
FROM employee_demographics
WHERE birht_date > '1985-01-01'
;
-- AND OR NOT -- Logical Operators
## Where clause can be made complex using AND OR NOT Operators 


-- LIKE Statements
-- % -> ANything and _ --> specific value

SELECT * 
FROM employee_demographics
WHERE first_name LIKE '%er%'