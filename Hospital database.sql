create database Hospital_DB;
use Hospital_DB;
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100)
);

INSERT INTO Departments VALUES
(1,'Cardiology'),
(2,'Neurology'),
(3,'Orthopedics'),
(4,'Pediatrics'),
(5,'Dermatology');


CREATE TABLE Doctors (
    DoctorID INT PRIMARY KEY,
    DoctorName VARCHAR(100),
    DepartmentID INT,
    Salary INT,
    HireDate DATE
);

INSERT INTO Doctors VALUES
(1,'Dr. Ahmed Hassan',1,15000,'2018-03-10'),
(2,'Dr. Mona Ali',2,14000,'2019-06-15'),
(3,'Dr. Karim Adel',3,13000,'2020-01-20'),
(4,'Dr. Sara Mohamed',4,12000,'2021-09-01'),
(5,'Dr. Omar Fathy',1,16000,'2017-11-25'),
(6,'Dr. Nour Khaled',5,11000,'2022-02-14');

CREATE TABLE Patients (
    PatientID INT PRIMARY KEY,
    PatientName VARCHAR(100),
    Gender VARCHAR(10),
    Age INT,
    City VARCHAR(50),
    RegistrationDate DATE
);

INSERT INTO Patients VALUES
(1,'Ali Hassan','Male',30,'Cairo','2023-01-10'),
(2,'Mona Ahmed','Female',25,'Giza','2023-01-12'),
(3,'Youssef Adel','Male',40,'Alex','2023-02-01'),
(4,'Sara Ali','Female',35,'Cairo','2023-02-05'),
(5,'Omar Khaled','Male',50,'Giza','2023-02-10'),
(6,'Nour Ahmed','Female',28,'Cairo','2023-02-12'),
(7,'Hassan Mahmoud','Male',45,'Alex','2023-02-15'),
(8,'Reem Salah','Female',22,'Giza','2023-02-18'),
(9,'Khaled Samir','Male',60,'Cairo','2023-02-20'),
(10,'Aya Mostafa','Female',33,'Alex','2023-02-22'),
(11,'Mohamed Ali','Male',38,'Cairo','2023-03-01'),
(12,'Salma Nabil','Female',27,'Giza','2023-03-02'),
(13,'Adel Hussein','Male',55,'Alex','2023-03-05'),
(14,'Mariam Said','Female',29,'Cairo','2023-03-06'),
(15,'Tamer Youssef','Male',42,'Giza','2023-03-08'),
(16,'Laila Hassan','Female',31,'Cairo','2023-03-10'),
(17,'Mostafa Kamal','Male',36,'Alex','2023-03-12'),
(18,'Heba Ali','Female',24,'Giza','2023-03-14'),
(19,'Sameh Fathy','Male',48,'Cairo','2023-03-15'),
(20,'Dina Adel','Female',34,'Alex','2023-03-16'),
(21,'Mahmoud Saber','Male',41,'Giza','2023-03-18'),
(22,'Rana Hossam','Female',26,'Cairo','2023-03-20'),
(23,'Eslam Tarek','Male',39,'Alex','2023-03-22'),
(24,'Nada Samy','Female',32,'Giza','2023-03-24'),
(25,'Sherif Ahmed','Male',52,'Cairo','2023-03-26'),
(26,'Farah Mohamed','Female',21,'Alex','2023-03-28'),
(27,'Wael Hassan','Male',46,'Giza','2023-03-30'),
(28,'Menna Ali','Female',23,'Cairo','2023-04-01'),
(29,'Ashraf Nabil','Male',58,'Alex','2023-04-03'),
(30,'Yara Khaled','Female',37,'Giza','2023-04-05'),
(31,'Hany Adel','Male',44,'Cairo','2023-04-07'),
(32,'Noha Samir','Female',28,'Alex','2023-04-09'),
(33,'Islam Magdy','Male',35,'Giza','2023-04-11'),
(34,'Huda Salah','Female',31,'Cairo','2023-04-13'),
(35,'Fady Youssef','Male',49,'Alex','2023-04-15'),
(36,'Riham Hassan','Female',27,'Giza','2023-04-17'),
(37,'Amr Tamer','Male',34,'Cairo','2023-04-19'),
(38,'Nermin Ali','Female',29,'Alex','2023-04-21'),
(39,'Sayed Mahmoud','Male',53,'Giza','2023-04-23'),
(40,'Mai Adel','Female',26,'Cairo','2023-04-25');
CREATE TABLE Appointments (
    AppointmentID INT PRIMARY KEY,
    PatientID INT,
    DoctorID INT,
    AppointmentDate DATE,
    Fees INT
);

INSERT INTO Appointments VALUES
(1,1,1,'2023-03-01',500),
(2,2,4,'2023-03-02',300),
(3,3,2,'2023-03-03',400),
(4,4,3,'2023-03-04',450),
(5,5,1,'2023-03-05',600),
(6,6,5,'2023-03-06',550),
(7,7,2,'2023-03-07',420),
(8,8,4,'2023-03-08',320),
(9,9,1,'2023-03-09',650),
(10,10,6,'2023-03-10',280);


