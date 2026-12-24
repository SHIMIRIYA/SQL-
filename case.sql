use company_db;
-- logical function
select first_name, salary ,
case 
when salary >=100000 then 'grade A'
when salary >=60000 then 'grade B'
else 
'grade C'
end as salary_category 
from employees;

select 
case 
when salary >=100000 then 'grade A'
when salary >=60000 then 'grade B'
else 
'grade C'
end as salary_category, count(*)
from employees group by salary_category;

select first_name,hire_date,
case 
when year(hire_date)>=2021 then 'New'
else 'Experienced'
end as status
from employees;

alter table employees add column Region varchar(20);
select * from employees;
select city,
case
when city in('kochi','chennai','bengaluru') then 'south'
when city in('delhi','mumbai') then 'north'
end as region 
from employees;

update employees set region= case when city in('kochi','chennai','bengaluru') then 'south'
when city in('delhi','mumbai') then 'north'
end ;

set sql_safe_updates =0;
select * from employees; 
