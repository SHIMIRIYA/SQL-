create database Route;
use route;
create table students (
student_id  int,
student_name  Varchar(50),
course varchar(30),
city varchar(30),
course_fee Decimal(10,2),
joined_on date
);
select * from students;
describe students;
create table courses(
course_number int,
course_name Varchar(100),
trainer_name varchar(30),
Duration_week int,
course_fee Decimal(10,2),
course_on date
);
select * from courses;
describe courses;
insert into students (student_id,student_name,course,city, course_fee,joined_on)
values(1,'Anjali','Excel','calicut',5500.00,'2026-06-15');
insert into students (student_id,student_name,course,city,course_fee,joined_on)
values
(2,'Fathima','Power bi','vellamunda',6000.00,'2026-06-15'),
(3,'Appu','Tableau','mndy',7500.00,'2026-06-15');
insert into students (student_id,student_name,course,city)
values( 4,'femina','data analysts','kannur');
-- insert into courses
insert into courses(course_number,course_name,trainer_name,duration_week,course_fee,course_on)
values(1,'business','rajitha',4,15000.00,'2026-06-15');
select student_name,course from students;
select student_name,course,city from students;
-- as
select student_name as name, course_fee as fee
from students;
select student_name as 'student_name',joined_on as 'joining date'
from students;










