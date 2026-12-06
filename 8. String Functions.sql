-- String Functions



SELECT LENGTH('skyfall') ;


SELECT first_name , LENGTH(first_name)
FROM employee_demographics
ORDER BY 2 DESC;

SELECT UPPER('sky');
SELECT LOWER('sky');

SELECT LTRIM('                 sky        ');
SELECT RTRIM('                 sky        ');

SELECT first_name , SUBSTRING(first_name , 3,2)
FROM employee_demographics
;

SELECT first_name , REPLACE(first_name , 'a' , 'z')
FROM employee_demographics
;

SELECT first_name , LOCATE('An' ,first_name)
FROM employee_demographics
;

SELECT first_name , last_name,
CONCAT(first_name ,' ', last_name ) AS full_name
FROM employee_demographics
;