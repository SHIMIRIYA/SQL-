-- after normalization
use hospital_normalization_demo;
-- 1
create table patients(
patient_id int primary key,
patient_name varchar(50),
phone varchar(15)
);

insert into Patients select distinct patient_id,patient_name,phone
from hospital_flat where patient_id is not null;

select * from patients;
-- 2
create table Doctors(
doctor_id int primary key,
doctor_name varchar(50),
Specislization varchar(50),
fees decimal(10,2)
);

insert into doctors select distinct doctor_id,doctor_name,Specislization ,fees
from hospital_flat where doctor_id is not null;

select * from doctors;
describe hospital_flat;

insert into Doctors select distinct doctor_id,doctor_name,specialization,fees
from hospital_flat where Doctor_id is not null;

-- 3
create table Appointments(
appoinment_id varchar(15) primary key,
patient_id int,
doctor_id int,
appointment_date date,
foreign key(patient_id) references patients(patient_id),
foreign key(doctor_id) references doctors(doctor_id)
);

insert into appointments select appoinment_id,patient_id,doctor_id,appointment_date
from hospital_flat where Appoinment_id is not null;
select * from appointments;
