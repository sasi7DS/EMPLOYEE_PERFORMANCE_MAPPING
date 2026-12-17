create database employee;
use employee;

select EMP_ID, FIRST_NAME,LAST_NAME,GENDER,DEPT
FROM emp_record_table;

-- 3) query to fetch EMP_ID, FIRST_NAME, LAST_NAME, GENDER, DEPARTMENT, 
-- and EMP_RATING if the EMP_RATING is:  
-- ● less than two 
-- ● between two and four 
-- ● greater than four 
select EMP_ID, FIRST_NAME, LAST_NAME, GENDER, DEPT, 
EMP_RATING ,
case 
when EMP_RATING < 2 then 'Lower performance'
when EMP_RATING between 2 and 4 then ' Average performance'
when EMP_RATING > 4 then 'High performance'
end as Performance_category 
from emp_record_table;

 -- 4) query to retrieve the employee ID, first name, role, and department of 
-- employees who hold leadership positions (Manager, President, or CEO)
select ROLE from emp_record_table;

select EMP_ID,FIRST_NAME,ROLE,DEPT
from emp_record_table
where ROLE in ('Manager','President','CEO');

-- 5) list employee details, including EMP_ID, FIRST_NAME, LAST_NAME, 
-- ROLE, DEPARTMENT, and EMP_RATING, grouped by department. Also include the 
-- respective employee rating along with the max emp rating for the department 

select EMP_ID, FIRST_NAME, LAST_NAME, ROLE, DEPT,EMP_RATING,
max(EMP_RATING)
over(partition by DEPT ) as max_dept_rating  
from emp_record_table
order by DEPT;

-- 6) find the minimum and maximum salary for employees grouped by their 
-- role, using data from the employee record table

select ROLE, min(SALARY) as minimum_salary,
max(SALARY) as maximum_salary
FROM emp_record_table 
group by ROLE;

-- 7)to assign a rank to each employee based on their years of experience, 
-- using data from the employee record table 

select EMP_ID, FIRST_NAME,EXP AS EXPERIENCE,
dense_rank() over( ORDER BY EXP DESC) AS EXPERIENCE_RANK
FROM emp_record_table;

-- 8)to create a view that displays employees in various countries whose salary 
-- is more than six thousand, using data from the employee record table 

CREATE VIEW EMPLOYEE_SALARY_VIEW AS
SELECT EMP_ID,FIRST_NAME,LAST_NAME,ROLE,COUNTRY,DEPT AS DEPARTMENT,SALARY
FROM emp_record_table
where SALARY > 6000;

select* from EMPLOYEE_SALARY_VIEW;

-- 9)Create an index to improve the cost and performance of the query to find the employee 
-- whose FIRST_NAME is Eric in the employee table, after checking the execution plan 

SELECT *
FROM emp_record_table
WHERE FIRST_NAME = 'Eric';

EXPLAIN
SELECT *
FROM emp_record_table
WHERE FIRST_NAME = 'Eric';

DESCRIBE emp_record_table;

CREATE INDEX idx_first_name
ON emp_record_table(FIRST_NAME(50));

SELECT *
FROM emp_record_table
WHERE FIRST_NAME = 'Eric';


-- 10)Write a query to calculate the average salary distribution based on the continent and 
-- country. Take data from the employee record table 

SELECT
    CONTINENT,
    COUNTRY,
    AVG(SALARY) AS AVERAGE_SALARY
FROM emp_record_table
GROUP BY CONTINENT, COUNTRY
ORDER BY CONTINENT, COUNTRY;




