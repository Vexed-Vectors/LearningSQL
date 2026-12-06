-- WINDOW FUNCTIONS 


SELECT gender , AVG(salary)  as avg_Salary 
FROM employee_demographics dem
JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id
GROUP BY gender
;


-- GROUP BY rolls everything up into one row 
SELECT dem.first_name, dem.last_name,  gender , AVG(salary) OVER(partition by gender)
FROM employee_demographics dem
JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id
;


-- Implementing a Rolling Total using Window functions
SELECT dem.first_name, dem.last_name,  gender ,
SUM(salary) OVER(partition by gender ORDER BY dem.employee_id) as Rolling_Total
FROM employee_demographics dem
JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id
;


-- Rank and Dense Rank
SELECT dem.employee_id , dem.first_name, dem.last_name,  gender , salary,
ROW_NUMBER() OVER(partition by gender ORDER BY salary DESC) AS row_num,
RANK() OVER(partition by gender ORDER BY salary DESC) AS rank_num,
DENSE_RANK() OVER(partition by gender ORDER BY salary DESC) AS dense_rank_num
FROM employee_demographics dem
JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id
;

