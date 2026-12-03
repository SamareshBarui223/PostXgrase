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

insert into students(name)
values('Priya');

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

delete from students
where marks = 96;

delete from students
where id in (
select id from students order by id limit 2
)



select * from students order by id;