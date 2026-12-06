SELECT dem.first_name , dem.last_name
FROM employee_demographics as dem 
UNION ALL 
SELECT first_name , last_name 
FROM employee_salary;

-- Labeling old and highly paid employees  to fire and also distinguishing them by gender so as to maintain the workplace sex ratio.
-- ORDER BY first_name , last_name to understand which employees are both highly paid and Old !
SELECT dem.first_name , dem.last_name , 'Old Male' AS Label
FROM employee_demographics as dem 
WHERE dem.age > 40 AND dem.gender = 'Male'
UNION
SELECT first_name , last_name , 'Old Female' AS Label
FROM employee_demographics 
WHERE age > 40 AND gender = 'Female'
UNION  
SELECT first_name , last_name , 'Hihgly Paid Employee' AS  Label
FROM employee_salary
WHERE salary > 70000
;
