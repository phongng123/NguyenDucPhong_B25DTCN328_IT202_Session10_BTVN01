USE nguyenphong;

CREATE TABLE Patients (
	Patient_ID int primary key,
    Full_Name varchar(50) not null,
    Age int not null,
    Room_Number int not null,
    HIV_status varchar(50) not null,
    Mental_health_history varchar(300) not null
);

INSERT INTO Patients (Patient_ID, Full_Name, Age, Room_number, HIV_status, Mental_health_history) VALUES
(1, 'Minh Thu', 30, 101, 'Negative', 'None'),
(2, 'Hồng Vân', 40, 102, 'Positive', 'Anxiety'),
(3, 'Cao Cường', 25, 103, 'Negative', 'None');

CREATE VIEW Reception_Patient_View AS
SELECT 
	Patient_ID,
    Full_Name,
    Age,
    Room_Number
FROM Patients
WHERE age = 0
WITH CHECK OPTION;

SELECT * FROM Reception_Patient_View;
SELECT * FROM Patients;

-- tuổi hợp lệ
UPDATE Reception_Patient_View
SET Age = 35
WHERE Patient_ID = 1;

-- tuổi không hợp lệ
UPDATE Reception_Patient_View
SET Age = -5
WHERE Patient_ID = 2;
