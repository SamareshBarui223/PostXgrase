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




select * from students order by id;