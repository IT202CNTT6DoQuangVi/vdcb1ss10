CREATE DATABASE user_db;
USE user_db;

CREATE TABLE Patients (
Patient_ID INT PRIMARY KEY,
Full_Name VARCHAR(100),
Age INT,
Room_Number INT,
HIV_Status VARCHAR(50),
Mental_Health_History VARCHAR(255)
);

INSERT INTO Patients (Patient_ID, Full_Name, Age, Room_Number, HIV_Status, Mental_Health_History)
VALUES
(1, 'Mình Thu', 30, 101, 'Negative', 'None'),
(2, 'Hồng Vân', 40, 102, 'Positive', 'Anxiety'),
(3, 'Cao Cường', 25, 103, 'Negative', 'None');

CREATE VIEW Reception_Patient_View AS 
SELECT Patient_ID, Full_Name, Age, Room_Number
FROM Patients
WHERE age > 0 WITH CHECK OPTION;

SELECT * FROM Reception_Patient_View;

UPDATE Reception_Patient_View
SET age = 5
WHERE Full_Name = 'Hồng Vân';

UPDATE Reception_Patient_View
SET age = -0
WHERE Full_Name = 'Hồng Vân';