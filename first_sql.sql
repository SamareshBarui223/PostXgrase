create database SCHOOL1;

create table students(
id serial primary key,
name varchar(20) not null,
age smallint,
email varchar(100) unique,
enroll_date date default current_date
);
drop table students;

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



select * from students;