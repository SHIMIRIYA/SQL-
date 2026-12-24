-- BEFORE NORMALIZATION
create database bank_db;
use bank_db;
create table bank_details(
customer_id int,
customer_name varchar(50),
phone varchar(15),
account_no int,
account_type varchar(30),
balance decimal(10,2)
);
insert into bank_details(customer_id,customer_name,phone,account_no,account_type,balance)
values
(1,'JAZIL','7541263987',101,'SAVINGS',10000),
(1,'JAZIL','7541263987',102,'CURRENT',20000),
(2,'Anjoom','8765412398',103,'SAVINGS',15000),
(3,'SINAN','6287451425',104,'CURRENT',25000);
select * from bank_details;
-- AFTER NORMALIZATION
create table customers(
customer_id int primary key,
customer_name varchar(50),
phone varchar(15)
);
drop table customers;
insert into customers(customer_id,customer_name,phone)
values
(1,'JAZIL','7541263987'),
(2,'Anjoom','8765412398');
select * from customers;
create table accounts(
account_no int primary key,
customer_id int,
balance decimal(10,2),
foreign key (customer_id) references customers (customer_id)
);
insert into accounts(account_no,customer_id,balance)
values
(101,1,10000),
(102,1,20000),
(103,2,15000);
drop table accounts;
select * from accounts;
select * from customers
inner join accounts 
on customers.customer_id=accounts.customer_id;
select * from customers;
select * from accounts;