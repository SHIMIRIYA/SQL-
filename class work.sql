use company_db;
select * from employees;
select avg(salary) from employees;
select first_name,salary, avg(salary) over() as company_average from employees ;
select first_name,department_id,salary,avg(salary) over(partition by department_id) as department_average from employees;
select  first_name,department_id,count(employee_id) over(partition by department_id) as department_count from employees;
select first_name, department_id ,salary,max(salary) over(partition by department_id) as maximum_salary from employees;
select first_name,employee_id,city ,count(*) over (partition by city) as count_city from employees;
 
 select first_name,salary , 
 row_number() over (order by salary desc) as row_no,
 rank() over(order by salary desc) as rank_no,
 dense_rank() over( order by salary desc) as dense_rank_no 
 from employees;
 select first_name,salary,department_id ,
 rank() over(partition by department_id order by salary desc) as department_rank from employees;
 select first_name,city, hire_date,
 rank() over (partition by city order by hire_date asc) as city_hire_date from employees;
 -- lead and lag
 select * from  monthly_sales;
 select sale_month,amount from monthly_sales where employee_id=20;
 select sale_month,amount ,
 lag(amount) over (order by sale_month) as previous_month from monthly_sales where employee_id=20;
 select sale_month,amount , lead (amount) over ( order by sale_month)  as next_month  from monthly_sales where  employee_id=20;
 select employee_id ,sale_month ,amount ,
 lead (amount) over (partition by employee_id order by sale_month) as  next_month,
 lag (amount)over (partition by employee_id order by sale_month) as  pervious_month from monthly_sales
 ;
 -- 1 
 select first_name,salary,department_id,
 min(salary) over (partition by department_id) as lowest_salary from employees;
 -- 2
 select first_name ,hire_date ,
 row_number () over (order by hire_date asc)as employee_no from employees;
 -- 3
 select first_name,city,salary ,
 rank() over(partition by city order by salary desc) as salary_rank from employees;
 -- 4
 select employee_id ,sale_month,amount,
 lead(amount) over (partition by employee_id order by sale_month) as next_month_sales from monthly_sales where employee_id=21;
 -- 5
select employee_id ,sale_month,amount,
 lag(amount) over (partition by employee_id order by sale_month) as pervious_month_amount from monthly_sales; 
 
