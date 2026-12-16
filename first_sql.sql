create database SCHOOL1;

create table students(
id serial primary key,
name varchar(20) not null,
class int,
marks int check(marks between 0 and 100),
city varchar(50),
gender char(1) check (gender in ('M','F')),
created_at timestamp default current_timestamp
);
drop table students;

insert into students(name, class, marks, city, gender)
values('Asha', 10, 88, 'Delhi', 'F');

select null = 2;

create table students(
id serial primary key,
name varchar(100) not null,
marks int check(marks between 0 and 100),
created_at timestamp default current_timestamp
);

insert into students(id, name, marks)
values(1, 'Amir',23);

insert into students(name, marks)
values('piyush', 96);

insert into students(name, marks)
values('Riya', 86);

insert into students(name, marks)
values('Ram', 56),
('Shyam', 45),
('Preti', 57);

insert into students(name)
values('Priya');
insert into students(name, marks)
values('Asha', 88),
('Karan', 76),
('Neha', 76),
('Ravi', 65);
update students
set name = 'Piyush'
where id = 2;

update students
set name = 'sita', marks = 100
where id = 3;

update students 
set marks = marks + 5
where marks < 60;

update students 
set marks = 56
where id = 6;

delete from students;

delete from students
where id in (
select id from students order by id limit 2
)

explain analyze
select * from students;

select * from students 
where marks = 88;

select * from students
where marks <= 76;

insert into students(name, class, marks, city, gender)
values('Neha', 12, 95, 'Mumbai', 'F'),
('Amit', 12, 64, 'Mumbai', 'M'),
('Pooja', 9, 81, 'Pune', 'F'),
('Karan', 11, 76, 'Delhi','M'),
('Simran', 11, 90, 'Pune', 'F'),
('Rahul', 8, 55, 'Mumbai', 'M'),
('Sneha', 8, 68, 'Delhi', 'F'),
('Arjun', 9, 92, 'Pune', 'M'),
('Priya', 10, 60, 'Mumbai', 'F'),
('Vikash', 12, 78, 'Delhi', 'M'),
('Anjali', 11, 85, 'Mumbai', 'F');

select * from students
where not city = 'Delhi';

select * from students
order by marks desc;

select * from students
order by class asc, marks desc;

select name, class, marks  from students
order by 1
limit 5;

select * from students
limit 5 offset 5;


drop table students;

create table students(
id serial primary key,
name varchar(100) not null,
marks int,
created_at timestamp default current_timestamp
);

insert into students(id,name, marks)
values(1,'Piyush', 23);

drop table students;

create table users(
id serial primary key,
email varchar(100) unique not null
);

insert into users(id, email)
values(2,'p@g');

create table students(
id serial primary key,
name varchar(100) not null,
marks int check (marks between 0 and 100),
created_at timestamp default current_timestamp
);

create table departments(
id serial primary key,
name varchar(50)
);

create table employees(
id serial primary key,
name varchar(100),
department_id int references departments(id)
);

select * from students;



insert into students(id, name, marks)
values(1, 'A', 101);

drop table students;

create table students(
id serial primary key,
name varchar(100),
email varchar(150) not null,
city varchar(50),
course varchar(50),
created_at timestamp default current_timestamp
);

insert into students(name, email, city, course)
values('Asha Sharma', 'asha@gmail.com', 'Delhi', 'Computer Science');

insert into students(name, email, city, course)
values('Amit Kumar', 'amit@yahoo.com', 'Mumbai', 'Information Technology'),
('Neha Varma', 'neha123@gmail.com','Pune','Computer Science'),
('Karan Singh','karan_sing@gmail.com','Delhi','Mechanical'),
('Anjoli Mehta','anjali@outlook.com','Ahmedabad','Civil'),
('Rohit Jain','rohit@gmail.com','Jaipur', 'Computer Science'),
('Sneha Patil','sneha.patil@gmail.com','Pune','Electronics'),
('Manish Gupta','manish@company.com','Delhi','Information Technology'),
('Priya Malhotra','priya.m@gmail.com', 'Mumbai', 'Computer Science');

select * from students
where name like 'A%';

select * from students
where name like '%a';

select * from students
where name ilike '%a%';

select * from students
where name ilike '_a%'

select * from students
where name ~'^A';

select * from students
where name ~* 'a$'

select * from users
order by id
limit 5 offset 5;

select * from users
order by id
limit 5;

select * from users
where id > 5
order by id
limit 5;

select * from users
where id > 10-5
order by id desc
limit 5;
drop table students;

create table students(
id serial primary key,
name varchar(15),
marks int,
city varchar(50)
);

insert into students(name, marks, city)
values('Aarav', 85, 'Delhi'),
('Diya', 92, 'Mumbai'),
('Rohan', 76, 'Delhi'),
('Isha', 89, 'Pune'),
('kabir', null, 'Mumbai');

select count(marks) from students

select sum(marks) from students;

select avg(marks) from students;
select min(marks) from students;

select max(marks) from students;


select city , avg(marks)
from students 
group by city


select city, avg(marks)
from students
group by city
having avg(marks) > 85;

create table sales(
order_id int,
customer_name varchar(50),
city varchar(50),
product varchar(50),
quantity int,
price int
);

insert into sales
values(1, 'Amit', 'Delhi', 'Laptop', 1, 50000),
(2, 'Amit', 'Delhi', 'Mouse', 2, 500),
(3, 'Rahul', 'Mumbai', 'Laptop', 1, 52000),
(4, 'Rahul', 'Mumbai', 'Keyboard', 1, 1500),
(5, 'Neha', 'Delhi', 'Laptop', 1, 51000),
(6, 'Neha', 'Delhi', 'Mouse', 1, 500),
(7, 'Amit', 'Delhi', 'Keyboard', 1, 1500),
(8, 'Rahul', 'Mumbai', 'Mouse', 3, 500);

select city, count(*)
from sales
group by city;


select city, sum(quantity*price) as total_sales
from sales
group by city;

select customer_name, city, sum(quantity) as total_qty
from sales
group by customer_name, city;

select customer_name, sum(quantity)
from sales 
where city= 'Delhi'
group by customer_name;


select city, sum(quantity * price) as total_sales
from sales
group by city
having sum(quantity * price) >= 100000

create table customers(
customer_id int,
customer_name varchar(50),
city varchar(50)
);

insert into customers values
(1, 'Amit', 'Delhi'),
(2, 'Rahul', 'Mumbai'),
(3, 'Neha', 'Delhi'),
(4, 'Karan', 'Pune');

create table orders(
order_id int,
customer_id int,
product varchar(50),
amount int
);

insert into orders values
(101, 1, 'laptop', 50000),
(102, 1, 'Mouse', 1000),
(103, 2, 'Laptop', 52000),
(104, 3, 'Keyboard', 1500),
(105, 5, 'Monitor', 12000);

select c.customer_name, o.product, o.amount from customers c
inner join orders o 
on c.customer_id = o.customer_id



select * from customers;
select * from orders;
drop table employees;

create table employees(
emp_id int,
emp_name varchar(50),
department varchar(50),
salary int
)


select 
e.emp_name as employee,
m.emp_name as manager,
from employees e
inner join
employee m
on e.manager_id = m.emp_id;


insert into employees values
(1, 'Amit', 'IT', 80000),
(2, 'Rahul', 'IT', 60000),
(3, 'Neha', 'HR', 55000),
(4, 'Karan','HR', 50000),
(5, 'Pooja','Sales',45000),
(6,'Rohit','Sales', 70000);

select emp_name, salary
from employees 
where salary > (
select avg(salary) from employees
)

select emp_name, salary,(select avg(salary) from employees) as avg_salary
from employees;

with high_salary_expression as (
select emp_id, emp_name, salary
from employees
where  salary > 60000
)

select * from high_salary_expression

select emp_name, salary, row_number() over(order by salary desc ) as row_num
from employees


select * from employees;
select * from students order by id;