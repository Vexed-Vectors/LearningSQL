-- Temporary Tables

CREATE TEMPORARY TABLE temp_table
(first_name varchar(50),
last_name varchar(50),
favorite_movie varchar(100)

);
INSERT INTO temp_table
VALUES ('Vedant' , 'Singh' , 'Lord of the Rings: The Two Towers')
;
SELECT *
FROM temp_table
;


-- The other way to create temp tables, based off an existing 
-- table

SELECT * 
FROM employee_salary;

CREATE temporary table salary_over_50k
SELECT * 
FROM employee_salary
where salary >= 50000
;
