-- drop database companyDB;
-- create database companyDB;
-- use companyDB;

-- create table department(
-- dep_id int primary key,
-- dept_name varchar(100),
-- location varchar(100)
-- );

-- insert into department
-- values
-- (1,'IT','Bangalore'),
-- (2,'HR','Hyderabad'),
-- (3,'Finance','Chennai'),
-- (4,'Marketing','Mumbai'),
-- (5,'Sales','Delhi');

-- create table employee(
-- emp_id int primary key,
-- emp_name varchar(100),
-- salary int,
-- age int,
-- dep_id int,
-- manager_id int,
-- city varchar(100),
-- FOREIGN KEY(dep_id) REFERENCES department(dep_id)
-- );

-- insert into employee
-- values
-- (101,'Rahul',60000,25,1,null,'Bengalore'),
-- (102,'Priya',75000,28,1,101,'Bengalore'),
-- (103,'Kiran',45000,24,2,101,'Hyderabad'),
-- (104,'Sneha',90000,30,3,null,'Chennai'),
-- (105,'Arjun',55000,26,2,103,'Hyderabad'),
-- (106,'Meena',80000,29,3,104,'Chennai'),
-- (107,'Vijay',40000,23,4,null,'Mumbai'),
-- (108,'Ananya',95000,32,1,102,'Bengaluru'),
-- (109,'Ravi',50000,27,5,null,'Delhi'),
-- (110,'Divya',70000,28,5,109,'Delhi');

-- select dep_id, count(*) AS total_employees
-- from employee
-- group by dep_id
-- Having count(*)>2;

-- select * from employee
-- order by salary asc;

-- select * from employee
-- order by salary desc;

-- select Distinct city from employee;

-- select emp_name ,salary,
-- case
--   when salary >=80000 then 'High Salary'
--   when salary>=50000 then 'medium salary'
--   else 'Low salary'
-- end as salary_category
-- from employee;

-- select emp_name,salary
-- from employee
-- order by salary desc
-- limit 3;

-- select 
--    count(*) AS total_employee,
--    Sum(salary) AS total_Salary,
--    avg(salary) AS average_salary,
--    min(salary) AS minimum_salary,
--    max(salary) AS maximum_salary
-- from employee;

-- select 
--   emp_name, salary,
--   ROW_NUMBER() over (order by salary) as row_num
--   from employee;

-- select 
--   emp_name, salary,
--   RANK() over (order by salary) as rank_num
--   from employee;
-- use companyDB;
-- select 
--   emp_name,dep_id,salary,
--   RANK() over (
--     partition by dep_id
--     order by salary desc
--   ) as dep_rank
--   from employee;

-- select 
--   e.emp_id,
--   e.emp_name,
--   d.dep_id
-- FROM employee e
-- INNER JOIN department d
-- ON e.dep_id = d.dep_id;

-- select 
--   e.emp_name,
--   d.dept_name
-- from employee e
-- Left join department d
-- on e.dep_id = d.dep_id; 