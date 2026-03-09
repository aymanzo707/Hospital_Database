--1.	Display all patients
SELECT *
FROM dbo.Patients;


--2.	Display all doctors
SELECT *
FROM dbo.Doctors;

--3.	Show patient names only
SELECT PatientName
FROM dbo.Patients;

--4.	Show doctor names and salaries
SELECT DoctorName, Salary
FROM dbo.Doctors;

--5.	Display all departments
SELECT *
FROM dbo.Departments;


--6.	Show all female patients
select PatientName, Gender
from Patients
where Gender = 'Female'

--7.	Show all male patients
select PatientName, Gender
from Patients
where Gender = 'Male'


--8.	Display patients from Cairo
SELECT *
FROM Patients
WHERE City = 'Cairo'


--9.	Display patients from Giza
SELECT *
FROM Patients
WHERE City = 'Giza'


--10.	Display patients older than 40
SELECT *
FROM Patients
WHERE Age > 40


--11.	Display doctors with salary > 13000
SELECT *
FROM Doctors
WHERE Salary > 13000


--12.	Show appointments with fees > 400
SELECT *
FROM Appointments
WHERE Fees > 400


--13.	Display doctors hired after 2020
SELECT DoctorName, HireDate
FROM Doctors
WHERE YEAR(Hiredate) > 2020


--14.	Show appointments for DoctorID = 1
select *
from Appointments
where DoctorID = 1

--15.	Patients from Cairo AND age > 30
select *
from Patients
where city = 'Cairo' and age > 30

--16.	Patients from Alex OR Giza
select *
from Patients
where city IN ('Cair', 'Giza')

--17.	Female patients older than 25
select *
from Patients
where Gender = 'Female' and age > 25


--18.	Male patients from Cairo
select *
from Patients
where Gender = 'Male' and City = 'Cairo'


--19.	Doctors with salary > 12000 AND DepartmentID = 1
select * 
from Doctors
where Salary > 12000 and DepartmentID = 1


--20.	Patients age between 30 and 40
select *
from Patients
--where age between 30 and 40
where age >= 30 and age <= 40

--21.	Appointments fees between 300 and 500
select *
from Appointments
where Fees between 300 and 500


--22.	Doctors from Cardiology OR Pediatrics
select Dr.DoctorName, Dp.DepartmentName
from Doctors Dr
inner join Departments Dp 
on Dp.DepartmentID = Dr.DepartmentID
where Dp.DepartmentName in ('Cardiology', 'Pediatrics')


--23.	Patients age < 25
select *
from Patients
where age <25



--24.	Doctors salary >= 15000
select *
from Doctors
where Salary >= 15000


--25.	Appointments with fees < 350
select *
from Appointments
where fees < 350


--	26.	Patients age IN (25,30,35)
select *
from Patients
where Age in (25, 30, 35)


--	27.	Doctors ID IN (1,3,5)
select *
from Doctors
where DoctorID in (1, 3, 5)


--	28.	Patients city IN ('Cairo','Alex')
select *
from Patients
where City in ('Cairo', 'Alex')


--	29.	Doctors name LIKE 'Dr. A%'
select *
from Doctors
where DoctorName like 'Dr. A%'


--	30.	Patients name LIKE '%Ali%'
select *
from Patients
where PatientName like '%Ali%'


--	31.	Doctors name contains 'Mohamed'
select *
from Doctors
where DoctorName like '%Mohamed%'


--	32.	Patients name starts with 'M'
select *
from Patients
where PatientName like 'M%'


--	33.	Patients name ends with 'a'
select *
from Patients
where PatientName like '%a'


--	34.	Order patients by age ASC
select *
from Patients
order by age asc


--	35.	Order patients by age DESC
select *
from Patients
order by age desc


--	36.	Order doctors by salary DESC
select *
from Doctors
order by Salary desc


--	37.	Order appointments by fees
select *
from Appointments
order by Fees


--	38.	Show DISTINCT cities
select distinct City
from Patients


--	39.	Count total patients
select COUNT (PatientName) as TotalPatients
from Patients

--	40.	Count total doctors
select COUNT (DoctorName) as TotalDoctors
from Doctors

--	41.	Average patient age
select AVG (Age) as AverageAge
from Patients

--	42.	Minimum and maximum fees
select min(Fees) as MinimumFees, MAX(Fees) as MaximumFees
from Appointments

--	43.	Total appointment fees
select COUNT (Fees) as TotalFees
from Appointments

--	44.	Count patients per city
SELECT City, COUNT(PatientName) as PatientCount
FROM Patients
group by City


--	45.	Count patients per gender
select Gender, COUNT(PatientName) as PatientCount
from Patients
group by Gender


--	46.	Doctors count per department

select COUNT(DoctorName) as DoctorCount, Dp.DepartmentName
from Doctors Dr
inner join Departments Dp on Dp.DepartmentID = Dr.DepartmentID
group by Dp.DepartmentName

--	47.	Cities having more than 10 patients
select City, COUNT(PatientName) as PatientCount
from Patients
group by City


--	48.	Display doctor name with department name
select Dr.DoctorName, Dp.DepartmentName
from Doctors Dr
inner join Departments Dp on Dp.DepartmentID = Dr.DepartmentID

--	49.	Display appointment date with patient name
select A.AppointmentDate, P.PatientName
from Appointments A
inner join Patients P on P.PatientID = A.PatientID

--	50.	Display appointment fees with doctor name
select A.Fees, D.DoctorName
from Appointments A
inner join Doctors D on D.DoctorID = A.DoctorID

--	51.	Display patient name, doctor name, and appointment date
select P.PatientName, D.DoctorName, A.AppointmentDate
from Appointments A
inner join Patients P on P.PatientID = A.PatientID
inner join Doctors D on D.DoctorID = A.DoctorID


--	52.	Display all doctors even if they have no appointments
select D.DoctorName, A.AppointmentDate
from Doctors D
left join Appointments A on A.DoctorID = D.DoctorID

--	53.	Display all patients and their appointments if available
select P.PatientName, A.AppointmentDate
from Patients P
inner join Appointments A on A.PatientID = P.PatientID
