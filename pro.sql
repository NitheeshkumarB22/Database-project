create database Employee;
use Employee;
create table Employee_Emp_Id(Emp_id int,First_Name varchar(100),Last_Name varchar(100),salary bigint(12),Joining_Date varchar(100),Department varchar(100),primary key(Emp_Id));
insert into Employee_Emp_Id(Emp_id,First_Name,Last_Name,salary,Joining_Date,Department)values(1,'Venkatesh','S',100000,'08/28/2015','BANKING'),
(2,'Ragavi','P',75000,'08/28/2015','BUSINESS'),
(3,'Gopinath','C',50000,'03/02/2016','PHARMA'),
(4,'Dinesh','G',50000,'03/02/2016','INSURANCE'),
(5,'Saibabu','E',40000,'07/08/2017','SOFTWARE'),
(6,'Hasan','S',29000,'07/08/2017','MANUFACTURING'),
(7,'Divya','P',33000,'07/08/2017','HEALTHCARE'),
(8,'Aravindan','R',40000,'07/08/2017','HEALTHCARE'),
(9,'Sathish','MD',45000,'03/02/2016','AUTOMOBILE'),
(10,'Prasanth','PKP',34000,'03/02/2016','INSURANCE'),
(11,'Vijay','R',25684,'03/02/2016','BUSINESS'),
(12,'Sivakumr','K',54789,'03/02/2016','SOFTWARE');
select*from Employee_Emp_Id;
drop table Employee_Emp_Id;
use Employee;
create table Incentives(EMPLOYEE_REF_ID INT,INCENTIVE_DATE VARCHAR(100),INCENTIVE_AMOUNT BIGINT(16),foreign key(EMPLOYEE_REF_ID) references Employee_Emp_Id(Emp_Id));
insert into Incentives(EMPLOYEE_REF_ID,INCENTIVE_DATE,INCENTIVE_AMOUNT)values
(1,'01-FEB-16',5000),
(2,'01-FEB-16',5000),
(3,'01-FEB-17',4000),
(1,'01-JAN-17',4500),
(2,'01-JAN-17',3500);
-- 1)get all employee deetails from the employee table:
select*from Employee_Emp_Id;
-- 2)get First_Name,Last_name from employee table:
select First_Name,Last_Name from Employee_Emp_Id;
-- 3)get first_name from employee table using alias"Employee Name";
select First_Name as Employee_Name from Employee_Emp_Id;
-- 4)get first_Name from employee table in upper case;
select upper(First_Name) from Employee_Emp_Id;
-- 5)get first_Name from employee table in lower case;
select lower(First_Name) from Employee_Emp_Id;
-- 6)get unique department from employee table:
select Department from Employee_Emp_Id;
-- 7)select first 3 characters of first_name from employee:
select substring(First_Name,1,3) from Employee_Emp_Id;
-- 8)get position of 'a' in name'ragavi'from employee table:
select position('a' in 'Ragavi');
-- 9)get first_name from employee table after removing while spaces from right side:
select rtrim(First_Name) from Employee_Emp_Id;
-- 10)get first_name employee table after removing white spaces from left side:
select ltrim(First_Name) from Employee_Emp_Id;
-- 11)get length of first_name from employee table:
select length(First_Name) as length from Employee_Emp_Id;
-- 12)get first_name from employee table after replacing 'a' with'$':
select replace(First_Name,'a','$') as After_Replacing from Employee_Emp_Id;
-- 13)get firstname and lastname as single column from employee table separated by a'_':
select concat(First_Name,'_',Last_Name) as single_column from Employee_Emp_Id;
-- 14)get firstname,joining year,joining month and joining date from employee table:
select First_Name,substring(Joining_Date,4,2) as Date,substring(Joining_Date,1,2) as Month,substring(Joining_Date,7,4) as year from Employee_Emp_Id;
-- 15)get all employee details from the employee table order by first_name Ascending:
select * from Employee_Emp_Id order by First_Name asc;
-- 16)get all employee details from the employee table order by firstname descending:
select * from Employee_Emp_Id order by First_Name desc;
-- 17)get all employee details from the employee table order by firstname ascending and salary desending:'
select First_Name,Salary from Employee_Emp_Id order by First_Name asc,salary desc;
-- 18) get employee details from employee table whose employee name is"Dinesh":
Select * from Employee_Emp_Id where First_Name = "Dinesh";
-- 19) get employee details from employee table whose name are "Dinesh" and "Roy":
Select * from Employee_Emp_Id where First_Name = "Dinesh" or First_Name = "Roy";
-- 20) get employee details from employee table whose employee name are not "Dinesh" and "Roy":
Select * from Employee_Emp_Id where First_Name <> "Dinesh" and First_Name <> "Roy";
-- 21) get employee details from employee table whose firstname starts with 's':
Select*from Employee_Emp_Id  where First_name like "%s";
-- 22) get employee details from employee table whose first name contains 'v':
Select*from Employee_Emp_Id  where First_name like "%v%";
-- 23) get employee details from employee tables whose firstname ends with'n':
Select*from Employee_Emp_Id  where First_name like "%n";
-- 24) get employee details from table whose first name endswith 'n' and name contains 4 letters:
select*from Employee_Emp_Id where First_Name like '___n%';
-- 25) get employee details from table whose first name Startswith 'j' and name contains 4 letters:
select*from Employee_Emp_Id where First_Name like']___%';
-- 26) get employee details from table who's Salaray greater than 60000:
select*from Employee_Emp_Id where salary>60000;
-- 27) get employee details from table who's Salaray less than 80000;
select*from Employee_Emp_Id where salary<80000;
-- 28) get employee details from table who's Salaray between 50000 and 80000;
 select*from Employee_Emp_Id where salary>50000 and 80000;
-- 29) get employee details from table who's name is venkatesh and ragavi;
select*from Employee_Emp_Id where First_Name = "Venkatesh" or First_name = "Ragavi";
-- 30) get names of employees from employee table who has '%' in lastName:
select * from Employee_Emp_Id where  Last_Name like '%!%%' escape '!';
-- 31) get lastname from employee table after replacing special character with white space:
select replace(Last_Name,' ','!') from Employee_Emp_Id;
-- 32) get department,total salary with respect to a department from employee table:
Select Department,SUM(salary) AS TOTAL_SALARY FROM Employee_Emp_Id GROUP BY Department;
-- 33). Get department, total salary with respect to a department from employce table order by total salary descending
select Department, sum(salary)  from Employee_Emp_Id group by Department order by sum(salary) desc;
-- 34) Get department,no of employees in a department, total salary with respect to a department from employee table order salary descending
select Department, count(*) , sum(salary) from Employee_Emp_Id group by Department order by sum(salary) desc;
-- 35) Get department wise average salary from employee table order by salary ascending
select Department, avg(salary) from Employee_Emp_Id group by Department order by avg(salary) asc;

-- 45. Get department wise maximum salary from employee table order by salary ascending

select DEPARTMENT, max(SALARY) from Employee group by DEPARTMENT order by max(SALARY) asc;

-- 46. Get department wise minimum salary from employee table order by salary ascending

select DEPARTMENT, min(SALARY) from Employee group by DEPARTMENT order by min(SALARY) asc;

-- 47. Select no of employees joined with respect to year and month from employee table

select year(str_to_date(JOINING_DATE, '%m/%d/%Y')) JOIN_YEAR,
month(str_to_date(JOINING_DATE, '%m/%d/%Y')) JOIN_MONTH, 
count(*) from employee group by JOIN_YEAR , JOIN_MONTH order by JOIN_YEAR, JOIN_MONTH;

-- 48. Select department, total salary with respect to a department from employee table where total salary greater than 800000 Total_Salary descending

select DEPARTMENT, sum(SALARY) from Employee group by DEPARTMENT having sum(SALARY) > 800000 order by sum(SALARY) desc;

-- SOL Queries Interview Questions and Answers on "SQL Joins" - Examples
-- 49. Select first_name, incentive amount from employee and incentives table for those employees who have incentives

select E.FIRST_NAME, I.INCENTIVE_AMOUNT
from EMPLOYEE E
inner join INCENTIVES I on E.EMPLOYEE_ID = I.EMP_REF_ID;

-- 50. Select first_name, incentive amount from employee and incentives table for those employees who have incentives and incentiv greater than 3000

select E.FIRST_NAME, I.INCENTIVE_AMOUNT
from EMPLOYEE E
inner join INCENTIVES I on E.EMPLOYEE_ID = I.EMP_REF_ID 
WHERE I.INCENTIVE_AMOUNT > 3000;

-- 51. Select first_name, incentive amount from employee and incentives table for all employes even if they didn't get incentives

select E.FIRST_NAME, I.INCENTIVE_AMOUNT
from EMPLOYEE E
left join INCENTIVES I on E.EMPLOYEE_ID = I.EMP_REF_ID ;

-- 52. Select first_name, incentive amount from employee and incentives table for all employees even if they didn't get incentiv incentive amount as O for those employees who didn't get incentives.
select E.FIRST_NAME, IFNULL(I.INCENTIVE_AMOUNT, 0)
from EMPLOYEE E
left join INCENTIVES I ON E.EMPLOYEE_ID = I.EMP_REF_ID;

-- 53. Select first_name, incentive amount from employee and incentives table for all employees who got incentives using left join.

SELECT EMPLOYEE.FIRST_NAME, INCENTIVES.INCENTIVE_AMOUNT
FROM EMPLOYEE LEFT JOIN INCENTIVES ON EMPLOYEE.EMPLOYEE_ID = INCENTIVES.EMP_REF_ID
WHERE INCENTIVES.INCENTIVE_AMOUNT IS NOT NULL
LIMIT 0, 1000;

-- 54. Select max incentive with respect to employee from employee and incentives table using subquery.

SELECT EMP_REF_ID, INCENTIVE_AMOUNT FROM INCENTIVES
WHERE INCENTIVE_AMOUNT = (SELECT MAX(INCENTIVE_AMOUNT) 
FROM INCENTIVES);


-- 55. Select TOP 2 salary from employee table

SELECT DISTINCT salary
FROM employee
ORDER BY salary DESC
LIMIT 2;

-- 56. Select TOP N salary from employee table
SELECT DISTINCT salary
FROM employee
ORDER BY salary DESC
LIMIT 5;

-- 57. Select 2nd Highest salary from employee table

SELECT DISTINCT salary
FROM employee
ORDER BY salary DESC
LIMIT 1 OFFSET 1;

-- 58. Select Nth Highest salary from employee table

SELECT DISTINCT salary
FROM employee ORDER BY salary DESC LIMIT 1 OFFSET 3;
 
 