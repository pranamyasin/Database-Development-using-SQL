CREATE database clinic;
use clinic;
CREATE Table Details(
Patient_Id int NOT NULL AUTO_INCREMENT,
Patient_Name varchar(100) NOT NULL,
Age int,
Gender varchar(50),
Contact_No varchar(10),
EmailId varchar(100),
PRIMARY KEY (Patient_Id));

ALTER Table Details AUTO_INCREMENT =100;

INSERT INTO Details(Patient_Name,Age,Gender,Contact_No,EmailId)
VALUES('Yogita',22, 'Female','9967899231','yogita@gmail.com'),
('Rishabh',40, 'Male','9898882129','rishabh@yahoo.com'),
('Rohan',33,'Male','9542235189','rohan1@outlook.com');

select * from Details;

INSERT INTO Details(Patient_Name,Gender,Contact_No)
VALUES('Preet', 'Female', '7764869899');

INSERT INTO Details(Patient_Name,Age, Gender,Contact_No)
VALUES('Roshni', 32,'Female', '8892356689');

INSERT INTO Details(Patient_Name,Age,Gender,Contact_No,EmailId)
VALUES('Sahiba',35, 'Female','9963456723','sahiba@outlook.com');

INSERT INTO Details(Patient_Name,Age, Gender,Contact_No)
VALUES('Vedang', 23,'Male', '7777232312'),
('Jannat',28,'Female','9222331354');


select *from details;

CREATE Table Cardio_dept(
dept2Id int NOT NULL,
Patient_Id int,
test varchar(100),
PRIMARY KEY (dept2Id),
FOREIGN KEY (Patient_Id) REFERENCES Details(Patient_Id));

CREATE Table Endo_dept(
dept1Id int NOT NULL,
Patient_Id int,
test varchar(100),
PRIMARY KEY (dept1Id),
FOREIGN KEY (Patient_Id) REFERENCES Details(Patient_Id));

INSERT INTO Endo_dept(dept1Id, Patient_Id, test)
VALUES(15, 106, 'TSH'),
(16, 100, 'HbA1c'),
(17, 103,'PET');

INSERT INTO Cardio_dept(dept2Id, Patient_Id, test)
VALUES(15, 101, 'hs-CRP'),
(16, 102, 'Lipid Profile'),
(17, 104,'Troponin'),
(18, 105,'hs-CRP'),
(19,106,'hs-CRP'),
(20,107,'Lipid Profile');

CREATE Table Lab(
Lab_Id int AUTO_INCREMENT PRIMARY KEY,
Patient_Id int,
Test_Result varchar(100),
FOREIGN KEY (Patient_Id) REFERENCES Details(Patient_Id));

INSERT INTO Lab(Patient_Id,Test_Result)
VALUES(101, 'Negative'),
(102, 'Positive'),
(103,'Negative'),
(104,'Positive'),
(105,'Positive'),
(106,'Positive'),
(107,'Positive');

INSERT INTO Lab(Patient_Id,Test_Result)
VALUES(100, 'Negative');

Create Table Endo_Diagnosis(
dept1_Id int NOT NULL,
Diagnosis varchar(100),
Medication varchar (100),
FOREIGN KEY(dept1_Id) REFERENCES Endo_dept(dept1Id));

INSERT INTO Endo_Diagnosis(dept1_Id, Diagnosis, Medication)
VALUES(15,'Hypothyroid','Levothyroxine'),
(16, 'No Diabates', 'NA'),
(17, 'No area of high uptake','NA');

Create Table Cardio_Diagnosis(
dept2_Id int NOT NULL,
Diagnosis varchar(100),
Medication varchar (100),
FOREIGN KEY(dept2_Id) REFERENCES Cardio_dept(dept2Id));

INSERT INTO Cardio_Diagnosis(dept2_Id, Diagnosis, Medication)
VALUES(15,'No Liver Inflammation','NA'),
(16, 'High Cholestrol','Statins'),
(17, 'Cardiac Injury', 'Anticogulants'),
(18,'Cardiac Inflammation', 'Asprin'),
(19,'Cardiac Inflammation', 'Asprin'),
(20, 'High Cholestrol','Statins');

CREATE VIEW Pharmacy_Endo AS
SELECT d.Patient_Id,d.Patient_Name,e.dept1Id,e.test, l.test_result,ed.diagnosis, ed.medication
FROM Details d
JOIN Endo_dept e ON e.Patient_Id = d.Patient_Id
JOIN Lab l ON l.Patient_Id = d.Patient_Id
JOIN Endo_Diagnosis ed ON ed.dept1_Id = e.dept1Id;

CREATE VIEW Pharmacy_Cardio AS
SELECT d.Patient_Id,d.Patient_Name,c.dept2Id,c.test, l.test_result,cd.diagnosis, cd.medication
FROM Details d
JOIN Cardio_dept c ON c.Patient_Id = d.Patient_Id
JOIN Lab l ON l.Patient_Id = d.Patient_Id
JOIN Cardio_Diagnosis cd ON cd.dept2_Id = c.dept2Id;



