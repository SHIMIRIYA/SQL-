use company_db;
-- 1
 select upper(last_name) from employees;
 -- 2
 select lower (email) from employees;
 -- 3
 select concat(last_name,', ',first_name) from employees;
 -- 4
 select first_name,length(first_name)from employees where length(first_name)=4;
 -- 5
 select job_title,substring(job_title,1,2) from employees;
 -- 6
 select first_name,year(hire_date) from employees where year(hire_date)=2022;
 -- 7
 select first_name,date_format(hire_date,'%d-%m-%y') from employees;
 -- 8
 select first_name,hire_date,datediff('2025-12-31',hire_date) from employees;
 