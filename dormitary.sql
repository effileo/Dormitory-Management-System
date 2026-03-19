-- DROP TABLES IF THEY EXIST TO ENSURE A CLEAN RUN
DROP TABLE IF EXISTS Clearance;
DROP TABLE IF EXISTS Proctor;
DROP TABLE IF EXISTS Cleaning_Service;
DROP TABLE IF EXISTS Maintenance_Request;
DROP TABLE IF EXISTS Payment;
DROP TABLE IF EXISTS Assignment;
DROP TABLE IF EXISTS Room;
DROP TABLE IF EXISTS Dormitory;
DROP TABLE IF EXISTS Student;

-- ==========================================
-- 1. Student Table
-- ==========================================
CREATE TABLE Student (
    Student_ID INT PRIMARY KEY,
    Full_Name VARCHAR(100) NOT NULL,
    Department VARCHAR(50),
    Year INT,
    Gender VARCHAR(10) CHECK (Gender IN ('Male', 'Female')),
    Phone_Number VARCHAR(20),
    Sponsorship_Type VARCHAR(30)
);

-- Insert data into Student Table
INSERT INTO Student (Student_ID, Full_Name, Department, Year, Gender, Phone_Number, Sponsorship_Type) VALUES
(1, 'Yohannes Tesfaye Gebre', 'Computer Science', 3, 'Male', '0911223344', 'Government'),
(2, 'Mikias Abebe Demissie', 'Electrical Engineering', 2, 'Male', '0912345678', 'Private'),
(3, 'Dawit Solomon Hailu', 'Mechanical Engineering', 4, 'Male', '0913456789', 'Government'),
(4, 'Elias Getachew Mekonnen', 'Civil Engineering', 1, 'Male', '0914567890', 'Private'),
(5, 'Tewodros Asrat Lemma', 'Software Engineering', 3, 'Male', '0915678901', 'Government'),
(6, 'Samuel Girma Tadesse', 'Information Technology', 2, 'Male', '0916789012', 'Private'),
(7, 'Natnael Berhanu Worku', 'Chemical Engineering', 4, 'Male', '0917890123', 'Government'),
(8, 'Daniel Fikru Yohannes', 'Biomedical Engineering', 1, 'Male', '0918901234', 'Private'),
(9, 'Bereket Tadesse Abate', 'Architecture', 3, 'Male', '0919012345', 'Government'),
(10, 'Habtamu Kebede Teshome', 'Urban Planning', 2, 'Male', '0920123456', 'Private'),
(11, 'Abel Mulugeta Assefa', 'Mathematics', 4, 'Male', '0921234567', 'Government'),
(12, 'Eyob Tekle Gebreyes', 'Physics', 1, 'Male', '0922345678', 'Private'),
(13, 'Girma Bekele Hassen', 'Statistics', 3, 'Male', '0923456789', 'Government'),
(14, 'Kaleb Dawit Mekuria', 'Economics', 2, 'Male', '0924567890', 'Private'),
(15, 'Mulugeta Wendimu Alemu', 'Management', 4, 'Male', '0925678901', 'Government'),
(16, 'Solomon Addisu Debebe', 'Accounting', 1, 'Male', '0926789012', 'Private'),
(17, 'Zerihun Asnake Negussie', 'Marketing', 3, 'Male', '0927890123', 'Government'),
(18, 'Yared Mekonnen Fisseha', 'Finance', 2, 'Male', '0928901234', 'Private'),
(19, 'Ashenafi Tadesse Wolde', 'Sociology', 4, 'Male', '0929012345', 'Government'),
(20, 'Temesgen Abiy Zeleke', 'Psychology', 1, 'Male', '0930123456', 'Private'),
(21, 'Biniyam Getnet Desta', 'Political Science', 3, 'Male', '0931234567', 'Government'),
(22, 'Henok Tesfaye Kebede', 'History', 2, 'Male', '0932345678', 'Private'),
(23, 'Robel Hailu Gebremedhin', 'Geography', 4, 'Male', '0933456789', 'Government'),
(24, 'Sisay Dereje Mulatu', 'Journalism', 1, 'Male', '0934567890', 'Private'),
(25, 'Yonas Alemayehu Tadesse', 'Law', 3, 'Male', '0935678901', 'Government'),
(26, 'Selamawit Abebe Tesfaye', 'Nursing', 2, 'Female', '0936789012', 'Private'),
(27, 'Mekdes Hailu Girma', 'Medicine', 4, 'Female', '0937890123', 'Government'),
(28, 'Frehiwot Solomon Lemma', 'Pharmacy', 1, 'Female', '0938901234', 'Private'),
(29, 'Eyerusalem Getachew Demissie', 'Public Health', 3, 'Female', '0939012345', 'Government'),
(30, 'Tigist Asrat Bekele', 'Midwifery', 2, 'Female', '0940123456', 'Private'),
(31, 'Birtukan Tadesse Worku', 'Medical Laboratory', 4, 'Female', '0941234567', 'Government'),
(32, 'Mahlet Berhanu Yohannes', 'Radiology', 1, 'Female', '0942345678', 'Private'),
(33, 'Rahel Fikru Abate', 'Anesthesia', 3, 'Female', '0943456789', 'Government'),
(34, 'Hiwot Mulugeta Kebede', 'Physiotherapy', 2, 'Female', '0944567890', 'Private'),
(35, 'Aster Dawit Teshome', 'Occupational Therapy', 4, 'Female', '0945678901', 'Government'),
(36, 'Zufan Tekle Assefa', 'Dentistry', 1, 'Female', '0946789012', 'Private'),
(37, 'Mihret Girma Gebreyes', 'Veterinary Medicine', 3, 'Female', '0947890123', 'Government'),
(38, 'Senait Bekele Hassen', 'Environmental Science', 2, 'Female', '0948901234', 'Private'),
(39, 'Wudase Addisu Mekuria', 'Food Science', 4, 'Female', '0949012345', 'Government'),
(40, 'Elshadai Wendimu Alemu', 'Nutrition', 1, 'Female', '0950123456', 'Private'),
(41, 'Azeb Tadesse Debebe', 'Biotechnology', 3, 'Female', '0951234567', 'Government'),
(42, 'Meskerem Asnake Negussie', 'Plant Science', 2, 'Female', '0952345678', 'Private'),
(43, 'Lemlem Mekonnen Fisseha', 'Animal Science', 4, 'Female', '0953456789', 'Government'),
(44, 'Saron Abiy Wolde', 'Horticulture', 1, 'Female', '0954567890', 'Private'),
(45, 'Genet Tesfaye Zeleke', 'Forestry', 3, 'Female', '0955678901', 'Government'),
(46, 'Fana Getnet Desta', 'Tourism Management', 2, 'Female', '0956789012', 'Private'),
(47, 'Ruth Hailu Kebede', 'Hotel Management', 4, 'Female', '0957890123', 'Government'),
(48, 'Emebet Dereje Gebremedhin', 'Linguistics', 1, 'Female', '0958901234', 'Private'),
(49, 'Hana Alemayehu Mulatu', 'Literature', 3, 'Female', '0959012345', 'Government'),
(50, 'Yordanos Yared Tadesse', 'Philosophy', 2, 'Female', '0960123456', 'Private');






SELECT
	*
FROM
	Student ;

-- ==========================================
-- 2. Dormitory Table
-- ==========================================
CREATE TABLE Dormitory (
    Dorm_ID INT PRIMARY KEY,
    Dorm_Name VARCHAR(100) NOT NULL,
    Location VARCHAR(100),
    Total_Rooms INT,
    Gender VARCHAR(10) CHECK (Gender IN ('Male', 'Female'))
);
INSERT INTO Dormitory (Dorm_ID, Dorm_Name, Location, Total_Rooms, Gender) VALUES
(101, 'Unity Hall', 'Main Campus', 150, 'Male'),
(102, 'Peace Residence', 'Main Campus', 120, 'Female'),
(103, 'Harmony House', 'East Campus', 100, 'Male'),
(104, 'Friendship Dorm', 'West Campus', 90, 'Female'),
(105, 'Liberty Hall', 'Main Campus', 130, 'Male'),
(106, 'Tranquil Quarters', 'East Campus', 110, 'Female'),
(107, 'Solidarity House', 'West Campus', 80, 'Male'),
(108, 'Hope Haven', 'Main Campus', 140, 'Female'),
(109, 'Vision Villa', 'East Campus', 95, 'Male'),
(110, 'Grace Gardens', 'West Campus', 105, 'Female');

SELECT
	* FROM Dormitory 

-- ==========================================
-- 3. Room Table
-- ==========================================
CREATE TABLE Room (
    Room_ID INT PRIMARY KEY,
    Dorm_ID INT REFERENCES Dormitory(Dorm_ID),
    Room_Number VARCHAR(10) NOT NULL,
    Capacity INT,
    Type VARCHAR(20),
    Floor INT,
    Availability_Status VARCHAR(20) DEFAULT 'Available'
);
INSERT INTO Room (Room_ID, Dorm_ID, Room_Number, Capacity, Type, Floor, Availability_Status) VALUES
(201, 101, 'A-101', 4, 'Standard', 1, 'Occupied'),
(202, 101, 'A-102', 4, 'Standard', 1, 'Occupied'),
(203, 102, 'B-101', 2, 'Suite', 1, 'Occupied'),
(204, 102, 'B-102', 2, 'Suite', 1, 'Available'),
(205, 103, 'C-201', 3, 'Standard', 2, 'Occupied'),
(206, 103, 'C-202', 3, 'Standard', 2, 'Available'),
(207, 104, 'D-201', 2, 'Standard', 2, 'Occupied'),
(208, 104, 'D-202', 2, 'Standard', 2, 'Available'),
(209, 105, 'E-301', 4, 'Standard', 3, 'Occupied'),
(210, 105, 'E-302', 4, 'Standard', 3, 'Available');

SELECT * FROM  Room;


-- ==========================================
-- 4. Assignment Table
-- ==========================================
CREATE TABLE Assignment (
    Assignment_ID INT PRIMARY KEY,
    Student_ID INT REFERENCES Student(Student_ID),
    Room_ID INT REFERENCES Room(Room_ID),
    Date_Assigned DATE NOT NULL,
    Date_Released DATE
);

-- Insert data into Assignment Table
INSERT INTO Assignment (Assignment_ID, Student_ID, Room_ID, Date_Assigned, Date_Released) VALUES
(301, 1, 201, '2024-09-01', NULL),
(302, 2, 201, '2024-09-01', NULL),
(303, 26, 203, '2024-09-01', NULL),
(304, 27, 203, '2024-09-01', NULL),
(305, 3, 205, '2024-09-01', NULL),
(306, 4, 205, '2024-09-01', NULL),
(307, 28, 207, '2024-09-01', '2025-05-15'),
(308, 29, 207, '2024-09-01', NULL),
(309, 5, 209, '2024-09-01', NULL),
(310, 6, 209, '2024-09-01', NULL);

Select  * from Assignment

-- ==========================================
-- 5. Payment Table
-- ==========================================
CREATE TABLE Payment (
    Payment_ID INT PRIMARY KEY,
    Student_ID INT REFERENCES Student(Student_ID),
    Amount DECIMAL(10,2) NOT NULL,
    Payment_Date DATE NOT NULL,
    Payment_Type VARCHAR(30),
    Payment_Status VARCHAR(20) DEFAULT 'Pending'
);
INSERT INTO Payment (Payment_ID, Student_ID, Amount, Payment_Date, Payment_Type, Payment_Status) VALUES
(401, 1, 1500.00, '2025-01-15', 'Semester Fee', 'Paid'),
(402, 2, 1500.00, '2025-01-20', 'Semester Fee', 'Paid'),
(403, 26, 1800.00, '2025-01-10', 'Semester Fee', 'Paid'),
(404, 27, 1800.00, '2025-01-25', 'Semester Fee', 'Paid'),
(405, 3, 1500.00, '2025-02-01', 'Semester Fee', 'Paid'),
(406, 4, 1500.00, '2025-02-05', 'Semester Fee', 'Pending'),
(407, 28, 1800.00, '2025-02-10', 'Semester Fee', 'Paid'),
(408, 29, 1800.00, '2025-02-15', 'Semester Fee', 'Paid'),
(409, 5, 1500.00, '2025-02-20', 'Semester Fee', 'Paid'),
(410, 6, 1500.00, '2025-02-25', 'Semester Fee', 'Paid');


-- select * from Payment;

-- ==========================================
-- 6. Maintenance_Request Table
-- ==========================================
CREATE TABLE Maintenance_Request (
    Request_ID INT PRIMARY KEY,
    Room_ID INT REFERENCES Room(Room_ID),
    Request_Date DATE NOT NULL,
    Description TEXT,
    Status VARCHAR(20) DEFAULT 'Pending'
);
INSERT INTO Maintenance_Request (Request_ID, Room_ID, Request_Date, Description, Status) VALUES
(501, 201, '2025-03-01', 'Leaky faucet in bathroom', 'Pending'),
(502, 203, '2025-03-05', 'Broken window latch', 'In Progress'),
(503, 205, '2025-03-10', 'Light bulb needs replacement', 'Completed'),
(504, 207, '2025-03-15', 'Door hinge is loose', 'Pending'),
(505, 209, '2025-03-20', 'Blocked sink drain', 'Completed'),
(506, 202, '2025-04-01', 'Cracked wall', 'Pending'),
(507, 204, '2025-04-05', 'Faulty electrical outlet', 'In Progress'),
(508, 206, '2025-04-10', 'Broken chair', 'Completed'),
(509, 208, '2025-04-15', 'Running toilet', 'Pending'),
(510, 210, '2025-04-20', 'Loose floor tile', 'Completed');

select *from Maintenance_Request
-- ==========================================
-- 7. Cleaning_Service Table
-- ==========================================
CREATE TABLE Cleaning_Service (
    Cleaning_ID INT PRIMARY KEY,
    Room_ID INT REFERENCES Room(Room_ID),
    Scheduled_Date DATE NOT NULL,
    Performed_Date DATE,
    Cleaner_Name VARCHAR(100),
    Status VARCHAR(20) DEFAULT 'Scheduled',
    Description TEXT
);

INSERT INTO Cleaning_Service (Cleaning_ID, Room_ID, Scheduled_Date, Performed_Date, Cleaner_Name, Status, Description) VALUES
(601, 201, '2025-03-03', '2025-03-03', 'Abebe Lemma', 'Completed', 'General cleaning'),
(602, 203, '2025-03-07', '2025-03-07', 'Fatuma Ali', 'Completed', 'Detailed cleaning'),
(603, 205, '2025-03-12', '2025-03-12', 'Kebede Girma', 'Completed', 'Standard cleaning'),
(604, 207, '2025-03-17', NULL, 'Selam Tesfaye', 'Scheduled', 'General cleaning'),
(605, 209, '2025-03-22', '2025-03-22', 'Tesfaye Asrat', 'Completed', 'Detailed cleaning'),
(606, 202, '2025-04-03', '2025-04-03', 'Hana Mulugeta', 'Completed', 'Standard cleaning'),
(607, 204, '2025-04-07', NULL, 'Daniel Fikru', 'Scheduled', 'General cleaning'),
(608, 206, '2025-04-12', '2025-04-12', 'Rahel Berhanu', 'Completed', 'Detailed cleaning'),
(609, 208, '2025-04-17', NULL, 'Yonas Solomon', 'Scheduled', 'Standard cleaning');

SELECT * FROM Cleaning_Service

-- ==========================================
-- 8. Proctor Table
-- ==========================================
CREATE TABLE Proctor (
    Proctor_ID INT PRIMARY KEY,
    Full_Name VARCHAR(100) NOT NULL,
    Phone_Number VARCHAR(20),
    Email VARCHAR(100),
    Assigned_Dorm_ID INT REFERENCES Dormitory(Dorm_ID),
    Floor_Assigned INT,
    Shift VARCHAR(20)
);
INSERT INTO Proctor (Proctor_ID, Full_Name, Phone_Number, Email, Assigned_Dorm_ID, Floor_Assigned, Shift) VALUES
(701, 'Amanuel Lemma', '0911111111', 'amanuel.lemma@dorm.edu.et', 101, 1, 'Morning'),
(702, 'Sara Kebede', '0922222222', 'sara.kebede@dorm.edu.et', 102, 2, 'Evening'),
(703, 'Tesfaye Girma', '0933333333', 'tesfaye.girma@dorm.edu.et', 103, 1, 'Night'),
(704, 'Hanna Bekele', '0944444444', 'hanna.bekele@dorm.edu.et', 104, 2, 'Morning'),
(705, 'Dereje Asrat', '0955555555', 'dereje.asrat@dorm.edu.et', 105, 3, 'Evening'),
(706, 'Marta Solomon', '0966666666', 'marta.solomon@dorm.edu.et', 106, 1, 'Night'),
(707, 'Yosef Tadesse', '0977777777', 'yosef.tadesse@dorm.edu.et', 107, 2, 'Morning'),
(708, 'Rahel Getachew', '0988888888', 'rahel.getachew@dorm.edu.et', 108, 3, 'Evening'),
-- (709, 'Biruk Abate', '0999999999', 'biruk.abate@dorm.edu.et', 109, 1, 'Night'),
(710, 'Selamawit Fikru', '0900000000', 'selamawit.fikru@dorm.edu.et', 110, 2, 'Morning');
 SELECT
	* FROM Proctor

-- ==========================================
-- 9. Clearance Table
-- ==========================================
CREATE TABLE Clearance (
    Clearance_ID INT PRIMARY KEY,
    Student_ID INT REFERENCES Student(Student_ID),
    Room_ID INT REFERENCES Room(Room_ID),
    Handled_By_Proctor_ID INT REFERENCES Proctor(Proctor_ID),
    Clearance_Date DATE NOT NULL,
    Is_Cleared BOOLEAN DEFAULT FALSE,
    Reason_For_Hold TEXT,
    Remarks TEXT
);
-- Insert data into Clearance Table
INSERT INTO Clearance (Clearance_ID, Student_ID, Room_ID, Handled_By_Proctor_ID, Clearance_Date, Is_Cleared, Reason_For_Hold, Remarks) VALUES
 (801, 1, 201, 701, '2025-05-10', TRUE, NULL, 'Student moved out after semester end.'),
(802, 28, 207, 704, '2025-05-15', TRUE, NULL, 'Completed clearance process.'),
 (803, 7, 201, 701, '2025-05-20', FALSE, 'Outstanding library fines.', 'Needs to clear fines before full clearance.'),
 (804, 30, 207, 704, '2025-05-25', TRUE, NULL, 'Standard check-out.'),
 (805, 15, 205, 703, '2025-06-01', TRUE, NULL, 'Moving to off-campus housing.'),
(806, 35, 208, 704, '2025-06-05', FALSE, 'Damage to room furniture.', 'Will be charged for repairs.'),
(807, 22, 202, 702, '2025-06-10', TRUE, NULL, 'End of academic year clearance.'),
 (808, 40, 204, 702, '2025-06-12', TRUE, NULL, 'Summer program departure.'),
(809, 9, 209, 705, '2025-06-15', FALSE, 'Missing room key.', 'Needs to return the key.'),
 (810, 45, 210, 706, '2025-06-18', TRUE, NULL, 'Completed all requirements.');


SELECT * FROM Clearance;
 
 -- 1. Retrieve all students and the rooms they are assigned to (INNER JOIN)
 
SELECT s.Full_Name AS StudentName, r.Room_Number, d.Dorm_Name
FROM Student s
INNER JOIN Assignment a ON s.Student_ID = a.Student_ID
INNER JOIN Room r ON a.Room_ID = r.Room_ID
INNER JOIN Dormitory d ON r.Dorm_ID = d.Dorm_ID;

-- 2. Find all students and their payment information (LEFT JOIN - to include students who haven't made payments yet)

SELECT s.Full_Name AS StudentName, p.Amount, p.Payment_Date, p.Payment_Status
FROM Student s
LEFT JOIN Payment p ON s.Student_ID = p.Student_ID;

-- 3. List all rooms and any maintenance requests associated with them (LEFT JOIN - to include rooms with no requests)
SELECT r.Room_Number, d.Dorm_Name, mr.Request_Date, mr.Description AS MaintenanceDescription, mr.Status AS MaintenanceStatus
FROM Room r
INNER JOIN Dormitory d ON r.Dorm_ID = d.Dorm_ID
LEFT JOIN Maintenance_Request mr ON r.Room_ID = mr.Room_ID;

-- 4. Find all proctors and the dormitories they are assigned to (INNER JOIN)
SELECT p.Full_Name AS ProctorName, d.Dorm_Name, p.Floor_Assigned, p.Shift
FROM Proctor p
INNER JOIN Dormitory d ON p.Assigned_Dorm_ID = d.Dorm_ID;

-- 5. Retrieve all students and their clearance information (LEFT JOIN - to include students who haven't been cleared yet)
SELECT s.Full_Name AS StudentName, c.Clearance_Date, c.Is_Cleared, c.Reason_For_Hold
FROM Student s
LEFT JOIN Clearance c ON s.Student_ID = c.Student_ID;

-- 6. Find all rooms and the cleaning service records for them (LEFT JOIN - to include rooms that haven't been cleaned yet or have no records)
SELECT r.Room_Number, d.Dorm_Name, cs.Scheduled_Date, cs.Performed_Date, cs.Status AS CleaningStatus
FROM Room r
INNER JOIN Dormitory d ON r.Dorm_ID = d.Dorm_ID
LEFT JOIN Cleaning_Service cs ON r.Room_ID = cs.Room_ID;

-- 7. List all dormitories and the total number of students currently assigned to them (INNER JOIN and GROUP BY)
SELECT d.Dorm_Name, COUNT(a.Student_ID) AS TotalAssignedStudents
FROM Dormitory d
INNER JOIN Room r ON d.Dorm_ID = r.Dorm_ID
INNER JOIN Assignment a ON r.Room_ID = a.Room_ID
WHERE a.Date_Released IS NULL -- Consider only currently assigned students
GROUP BY d.Dorm_Name
ORDER BY TotalAssignedStudents DESC;

-- 8. Find all students who have made a payment (INNER JOIN and WHERE clause)
SELECT s.Full_Name AS StudentName, p.Amount, p.Payment_Date
FROM Student s
INNER JOIN Payment p ON s.Student_ID = p.Student_ID
WHERE p.Payment_Status = 'Paid';

-- 9. Update the availability status of a room (UPDATE)

UPDATE Room
SET Availability_Status = 'Occupied'
WHERE Room_ID = 204;

-- 10. Insert a new maintenance request (INSERT)
INSERT INTO Maintenance_Request (Request_ID, Room_ID, Request_Date, Description, Status) VALUES
(511, 202, '2025-05-18', 'Broken bed frame', 'Pending');

