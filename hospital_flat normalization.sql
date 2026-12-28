create database Hospital_normalization_demo;
use Hospital_normalization_demo;

create table Hospital_flat(
Appoinment_id varchar(15),
Patient_id int,
Patient_name varchar(50),
Phone varchar(15),
Doctor_id int,
Doctor_name varchar(50),
Specislization varchar(50),
Appointment_date date,
fees decimal(10,2)
);

INSERT INTO hospital_flat VALUES
('A101',1,'Rahul','9876543210',101,'Dr. Arun','Cardiology','2026-01-01',500),
('A102',2,'Anu','9876543211',102,'Dr. Meera','Dermatology','2026-01-02',400),
('A103',3,'Vishnu','9876543212',103,'Dr. Raj','Orthopedics','2026-01-03',600),
('A104',1,'Rahul','9876543210',102,'Dr. Meera','Dermatology','2026-01-05',400),
('A105',4,'Sneha','9876543213',101,'Dr. Arun','Cardiology','2026-01-06',500),
('A106',2,'Anu','9876543211',103,'Dr. Raj','Orthopedics','2026-01-07',600),
('A107',5,'Akhil','9876543214',101,'Dr. Arun','Cardiology','2026-01-08',500),
('A108',3,'Vishnu','9876543212',102,'Dr. Meera','Dermatology','2026-01-09',400);

SELECT * FROM hospital_flat;