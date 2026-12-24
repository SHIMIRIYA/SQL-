DROP DATABASE IF EXISTS route_corp;
CREATE DATABASE route_corp;
USE route_corp;
CREATE TABLE departments (
dept_id INT PRIMARY KEY,
dept_name VARCHAR(30) NOT NULL UNIQUE,
location VARCHAR(30) NOT NULL
);
CREATE TABLE employees (
emp_id INT PRIMARY KEY AUTO_INCREMENT,
first_name VARCHAR(30) NOT NULL,
last_name VARCHAR(30) NOT NULL,
email VARCHAR(60) NOT NULL UNIQUE,
phone CHAR(10) NOT NULL,
city VARCHAR(30) NOT NULL,
dept_id INT NOT NULL,
job_title VARCHAR(40) NOT NULL,
salary DECIMAL(10,2) NOT NULL CHECK (salary > 0),
bonus_pct DECIMAL(4,2) DEFAULT 0,
join_date DATE NOT NULL,
status ENUM('Active','On Leave','Resigned') DEFAULT 'Active',
FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);
INSERT INTO departments VALUES
(1, 'IT', 'Trivandrum'),
(2, 'HR', 'Kochi'),
(3, 'Sales', 'Kochi'),
(4, 'Finance', 'Kottayam'),
(5, 'Marketing', 'Bengaluru');
INSERT INTO employees
(first_name, last_name, email, phone, city, dept_id, job_title, salary, bonus_pct, join_date, status) VALUES
('Arun','Kumar','arun.kumar@routecorp.com','9847012345','Trivandrum',1,'Software Developer',62000,5.00,'2021-06-14','Active'),
('Meera','Nair','meera.nair@routecorp.com','9895123456','Kochi',2,'HR Executive',38000,2.50,'2022-01-10','Active'),
('Rahul','Menon','rahul.menon@gmail.com','9446234567','Kochi',3,'Sales Manager',75000,10.00,'2019-03-25','Active'),
('Sneha','Pillai','sneha.pillai@routecorp.com','9961345678','Trivandrum',4,'Accountant',45000,3.00,'2020-08-01','Active'),
('Vishnu','Prasad','vishnu.p@yahoo.com','9744456789','Kozhikode',1,'Data Analyst',52000,4.00,'2022-07-18','Active'),
('Anjali','Das','anjali.das@routecorp.com','9633567890','Trivandrum',5,'Content Strategist',41000,2.00,'2023-02-06','On Leave'),
('Farhan','Ali','farhan.ali@routecorp.com','9540678901','Bengaluru',1,'Senior Developer',95000,8.00,'2018-11-12','Active'),
('Divya','Raj','divya.raj@gmail.com','9388789012','Kochi',3,'Sales Executive',33000,6.00,'2023-09-04','Active'),
('Joseph','Thomas','joseph.thomas@routecorp.com','9072890123','Kottayam',4,'Finance Manager',82000,7.50,'2017-05-22','Active'),
('Lakshmi','Menon','lakshmi.menon@routecorp.com','9846901234','Trivandrum',2,'HR Manager',68000,5.00,'2019-10-14','Active'),
('Kiran','Babu','kiran.babu@outlook.com','9567012398','Kozhikode',5,'Marketing Manager',72000,6.00,'2020-01-20','Resigned'),
('Neha','Sharma','neha.sharma@routecorp.com','9811123450','Bengaluru',1,'QA Engineer',48000,3.50,'2022-04-11','Active'),
('Sajith','Kumar','sajith.kumar@routecorp.com','9745234501','Kochi',3,'Sales Executive',35000,5.50,'2024-01-08','Active'),
('Reshma','Joy','reshma.joy@gmail.com','9496345012','Kottayam',4,'Accountant',43000,3.00,'2021-12-03','Active'),
('Anand','Krishnan','anand.k@routecorp.com','9809456123','Trivandrum',1,'DevOps Engineer',78000,6.50,'2019-07-29','On Leave'),
('Pooja','Varma','pooja.varma@routecorp.com','9387567234','Kochi',5,'Graphic Designer',36000,0,'2024-03-18','Active'),
('Gokul','Raj','gokul.raj@yahoo.com','9072678345','Trivandrum',3,'Sales Executive',31000,4.50,'2024-06-24','Resigned'),
('Teena','Mathew','teena.mathew@routecorp.com','9846789456','Kottayam',2,'Recruiter',37000,2.50,'2023-05-15','Active'),
('Imran','Khan','imran.khan@routecorp.com','9633890567','Bengaluru',3,'Regional Sales Head',98000,12.00,'2016-09-05','Active'),
('Sreya','Nambiar','sreya.nambiar@routecorp.com','9744901678','Kochi',1,'Data Analyst',54000,4.00,'2021-02-22','Active');
