select * from Department;

INSERT INTO Department values (
'D04','Neprologist'
);
select * from Department;
update  Department set Department_Name = 'Dentist' where department_id = 'D04';
select * from Department;

Delete from Department where Department_id = 'D04';
select * from Department;

select * from patient;
select * from visit;

select p.Patient_Id , Patient_Name, Address from Patient P
left join visit v on p.patient_Id = v.patient_Id where v.Visit_Date = '2026-01-10';

select * from Doctor;
select Doctor_Name from doctor where Department_ID = 'D01';

Rename table doctor to doctors;