use company_db;
 select first_name,salary,commission,
 salary+commission as total_pay from employees;
 select * from employees;
 -- if null replace null value
 select commission ,ifnull(commission,0) from employees;
  select first_name,salary,commission,
 salary+ ifnull(commission,0)as total_pay from employees;
 select first_name,ifnull(manager_id,'no manager') as manager  from employees;
  select first_name,ifnull(department_id,'no id') as department from employees;
   select first_name,coalesce(department_id,'no id') as department from employees;
   select * from employees;
   select avg(commission)from employees;
   select avg(ifnull(commission,0))from employees;
   select first_name,mobile,home_phone,office_phone,email from employees;
   
   select first_name,mobile, home_phone,office_phone,email,
   ifnull(mobile,home_phone) from employees;
   
    select first_name,mobile, home_phone,office_phone,email,
   coalesce(mobile,home_phone,office_phone,'no phone') from employees;
       select first_name,mobile, home_phone,office_phone,email,
   coalesce(office_phone,mobile,home_phone,'no phone')as contact from employees;
   
   select first_name,mobile,home_phone,office_phone from employees
    where coalesce (office_phone,mobile,home_phone) is null;
    select first_name,mobile,
    coalesce(office_phone,mobile,home_phone,'null') as contact from employees where coalesce(office_phone,mobile,home_phone,'null') ='null';