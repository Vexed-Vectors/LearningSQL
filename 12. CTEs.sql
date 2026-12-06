-- CTEs ( Common Table Expressions ) 
WITH CTE_Example AS
(
SELECT gender, AVG(salary) avg_sal , MAX(salary) max_sal, MIN(salary) min_sal , COUNT(salary) count_sal
FROM employee_demographics as dem
JOIN employee_salary sal
	on dem.employee_id = sal.employee_id
GROUP BY gender 
)
SELECT avg(avg_sal)
FROM CTE_Example
;


-- Subqueries are a little difficult to read
SELECT avg(avg_sal)
FROM
(SELECT gender, AVG(salary) avg_sal , MAX(salary) max_sal, MIN(salary) min_sal , COUNT(salary) count_sal
FROM employee_demographics as dem
JOIN employee_salary sal
	on dem.employee_id = sal.employee_id
GROUP BY gender 
) AS example_subquery
;