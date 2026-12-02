CREATE DATABASE IF NOT EXISTS join_practice;
USE join_practice;
CREATE TABLE departments (
department_id INT PRIMARY KEY,
department_name VARCHAR(50),
location VARCHAR(50)
);
CREATE TABLE employees (
employee_id INT PRIMARY KEY,
employee_name VARCHAR(50),
department_id INT,
salary DECIMAL(10,2),
manager_id INT,
FOREIGN KEY (department_id)
REFERENCES departments(department_id),
FOREIGN KEY (manager_id)
REFERENCES employees(employee_id)
);
INSERT INTO departments (department_id, department_name, location) VALUES
(10, 'IT', 'Noida'),
(20, 'HR', 'Delhi'),
(30, 'Sales', 'Noida'),
(40, 'Finance', 'Delhi'),
(50, 'Marketing', 'Gurugram');

INSERT INTO employees VALUES
(101, 'Amit', 10, 65000, NULL),
(102, 'Neha', 10, 50000, 101),
(103, 'Ravi', 20, 45000, NULL),
(104, 'Priya', 20, 55000, 103),
(105, 'Karan', 30, 40000, NULL),
(106, 'Simran', NULL, 35000, 101),
(107, 'Anjali', 10, 65000, 101),
(108, 'Vikram', NULL, 42000, NULL);

select * from departments;
select* from employees;

-- #1
select e.employee_name,d.department_name 
from employees e
inner join departments d
on e.department_id=d.department_id;

-- #2
select e.employee_name,d.department_name 
from employees e
left join departments d
on e.department_id=d.department_id;

-- #3
select e.employee_name,d.department_name 
from employees e
Right join departments d
on e.department_id=d.department_id;

-- #4
SELECT employee_name
FROM employees
WHERE department_id IS NULL;

-- #5
select department_name
from departments
left join employees
on departments.department_id=employees.department_id
where employees.department_id is null;

-- #6
select e.employee_name,d.department_name 
from employees e
Inner join departments d
on e.department_id=d.department_id
where d.location='Noida';

-- #7
select e.employee_name,d.department_name 
from employees e
Inner join departments d
on e.department_id=d.department_id
where e.salary>55000;

-- #8
select e.employee_name,d.department_name,e.salary
from employees e
Inner join departments d
on e.department_id=d.department_id
order by salary desc;

-- #9
select e.employee_name,d.department_name 
from employees e
cross join departments d;

-- #10 -- Full outer join
select e.employee_name,d.department_name 
from employees e
Left join departments d
on e.department_id=d.department_id
UNION
select e.employee_name,d.department_name 
from employees e
Right join departments d
on e.department_id=d.department_id;

-- #11
select d.department_name,count(e.employee_id) as total
from departments d
left join employees e
on d.department_id=e.department_id
group by d.department_name;

-- #12
select d.department_name, sum(salary) as total_salary
from departments d
left join employees e
on d.department_id=e.department_id
group by d.department_name;

-- #13
select d.department_name,count(e.employee_id) as total
from departments d
left join employees e
on d.department_id=e.department_id
group by d.department_name
limit 2;

-- #14
select d.department_name,avg(salary) as avg_salary
from departments d
inner join employees e
on d.department_id=e.department_id
group by d.department_name;

-- #15
select e.employee_name,d.department_name,e.salary
from employees e
Inner join departments d
on e.department_id=d.department_id
where e.salary=(select max(e2.salary) 
                from employees e2 
                where e2.department_id=e.department_id);

-- #16
select e.employee_name,d.department_name,e.salary
from employees e
Inner join departments d
on e.department_id=d.department_id
where e.salary>(select avg(e2.salary) 
                from employees e2 
                where e2.department_id=e.department_id);
                
-- #17
select e.employee_name,m.employee_name as manager_name
from employees e
Left join employees m
on e.manager_id=m.employee_id;

-- #18
SELECT
    e1.employee_name,
    e2.employee_name,
    e1.department_id
FROM employees e1
JOIN employees e2
ON e1.department_id = e2.department_id
AND e1.employee_id < e2.employee_id;

-- #19
select d.department_name,e.employee_name, e.salary
from departments d
Left join employees e
on d.department_id=e.department_id and e.salary>50000;

-- #20
select m.employee_name, count(e.employee_id) as reports
from employees e
inner join employees m
on e.manager_id=m.employee_id
group by m.employee_name having reports>=2;