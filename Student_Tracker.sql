-- Creating DataBase:
CREATE DATABASE FinalProject;

-- Using DataBase:
USE FinalProject;

-- Creating Departments table:
CREATE TABLE Departments(      -- Creating Departments table first because we have to use it's primary key as a foreign key in another tables.
  department_id INT PRIMARY KEY,
  department_name VARCHAR(20) NOT NULL
);

-- Creating Students table:
CREATE TABLE Students(
  student_id INT PRIMARY KEY,
  name VARCHAR(20) NOT NULL,
  dob DATE,
  gender VARCHAR(10),
  email VARCHAR(100) UNIQUE,
  phone_number INT UNIQUE,
  address VARCHAR(100),
  admission_date DATE,
  department_id INT,
  FOREIGN KEY(department_id) REFERENCES Departments(department_id)
);

-- Creating Faculty table:
CREATE TABLE Faculty(
  faculty_id INT PRIMARY KEY,
  name VARCHAR(20) NOT NULL,
  email VARCHAR(100) UNIQUE,
  phone_number INT,
  department_id INT,
  FOREIGN KEY(department_id) REFERENCES Departments(department_id)
);

-- Creating Courses table:
CREATE TABLE Courses(
  course_id INT PRIMARY KEY,
  course_name VARCHAR(20) NOT NULL,
  faculty_id INT,
  FOREIGN KEY(faculty_id) REFERENCES Faculty(faculty_id)
);

-- Creating Enrollments table:
CREATE TABLE Enrollments(
  enrollment_id INT PRIMARY KEY,
  student_id INT,
  course_id INT,
  enrollment_date DATE,
  FOREIGN KEY(student_id) REFERENCES Students(student_id),
  FOREIGN KEY(course_id) REFERENCES Courses(course_id)
);

-- Creating Attendance table:
CREATE TABLE Attendance(
  attendance_id INT PRIMARY KEY,
  student_id INT,
  course_id INT,
  attendance_date DATE,
  status VARCHAR(10) NOT NULL,
  FOREIGN KEY(student_id) REFERENCES Students(student_id),
  FOREIGN KEY(course_id) REFERENCES Courses(course_id)
);

-- Creating Grades table:
CREATE TABLE Grades(
  grade_id INT PRIMARY KEY,
  student_id INT,
  course_id INT,
  marks_obtained INT NOT NULL,
  grade VARCHAR(5),
  FOREIGN KEY(student_id) REFERENCES Students(student_id),
  FOREIGN KEY(course_id) REFERENCES Courses(course_id)
);

-- Inserting records into Departments table:
INSERT INTO Departments VALUES
(1,'Computer Science'),
(2,'Information Tech'),
(3,'Mechanical'),
(4,'Civil'),
(5,'Electrical'),
(6,'Electronics'),
(7,'Management'),
(8,'Mathematics'),
(9,'Physics'),
(10,'Chemistry');

-- Inserting recordst into Students table:
INSERT INTO Students VALUES
(101,'Rahul Sharma','2002-01-15','Male', NULL,9876500001,'Surat Gujarat','2022-06-10',1),
(102,'    Priya Patel','2003-02-20','Female','priya@gmail.com',9876500002,'Ahmedabad Gujarat','2022-06-12',2),
(103,'Amit Shah    ','2001-05-10','Male','amit@gmail.com',9876500003,'Mumbai Maharashtra','2021-07-15',3),
(104,'Neha Verma','2002-07-25','Female','neha@gmail.com',9876500004,'Delhi India','2022-06-15',4),
(105,'  Rohan Mehta','2003-09-12','Male','rohan@gmail.com',9876500005,'Rajkot Gujarat','2023-06-10',5),
(106,'Sneha Joshi','2002-11-30','Female', NULL,9876500006,'Pune Maharashtra','2022-07-01',6),
(107,'   Karan Singh','2001-03-18','Male','karan@gmail.com',9876500007,'Jaipur Rajasthan','2021-06-20',7),
(108,'Pooja Gupta','2003-04-22','Female','pooja@gmail.com',9876500008,'Indore MP','2023-06-15',8),
(109,'Arjun Desai','2002-08-14','Male','arjun@gmail.com',9876500009,'Vadodara Gujarat','2022-06-18',9),
(110,'Kavya Rao     ','2001-12-05','Female','kavya@gmail.com',9876500010,'Bangalore Karnataka','2021-07-10',10),
(111,'Vikas Kumar','2002-01-11','Male','vikas@gmail.com',9876500011,'Surat Gujarat','2022-06-10',1),
(112,'Anjali Shah','2003-02-14','Female','anjali@gmail.com',9876500012,'Mumbai Maharashtra','2023-06-10',2),
(113,'Manish Patel','2001-03-16','Male','manish@gmail.com',9876500013,'Rajkot Gujarat','2021-07-15',3),
(114,'Divya Mehta','2002-04-19','Female','divya@gmail.com',9876500014,'Pune Maharashtra','2022-06-12',4),
(115,'Suresh Yadav','2003-05-21','Male','suresh@gmail.com',9876500015,'Delhi India','2023-06-15',5),
(116,'Riya Jain','2002-06-23','Female','riya@gmail.com',9876500016,'Surat Gujarat','2022-06-20',6),
(117,'Akash Shah','2001-07-25','Male','akash@gmail.com',9876500017,'Ahmedabad Gujarat','2021-07-10',7),
(118,'Meera Joshi','2003-08-27','Female','meera@gmail.com',9876500018,'Jaipur Rajasthan','2023-06-10',8),
(119,'Nikhil Rao','2002-09-29','Male','nikhil@gmail.com',9876500019,'Bangalore Karnataka','2022-06-15',9),
(120,'Simran Kaur','2001-10-31','Female','simran@gmail.com',9876500020,'Punjab India','2021-07-15',10),
(121,'Dev Patel','2002-11-12','Male','dev@gmail.com',9876500021,'Surat Gujarat','2022-06-10',1),
(122,'Isha Sharma','2003-12-14','Female','isha@gmail.com',9876500022,'Delhi India','2023-06-12',2),
(123,'Harsh Gupta','2001-01-16','Male','harsh@gmail.com',9876500023,'Indore MP','2021-07-10',3),
(124,'Tanya Verma','2002-02-18','Female','tanya@gmail.com',9876500024,'Mumbai Maharashtra','2022-06-15',4),
(125,'Yash Mehta','2003-03-20','Male','yash@gmail.com',9876500025,'Vadodara Gujarat','2023-06-20',5),
(126,'Ayesha Khan','2002-04-22','Female','ayesha@gmail.com',9876500026,'Hyderabad Telangana','2022-06-10',6),
(127,'Rajat Singh','2001-05-24','Male','rajat@gmail.com',9876500027,'Jaipur Rajasthan','2021-07-12',7),
(128,'Nisha Patel','2003-06-26','Female','nisha@gmail.com',9876500028,'Rajkot Gujarat','2023-06-15',8),
(129,'Varun Joshi','2002-07-28','Male','varun@gmail.com',9876500029,'Pune Maharashtra','2022-06-18',9),
(130,'Sakshi Rao','2001-08-30','Female','sakshi@gmail.com',9876500030,'Bangalore Karnataka','2021-07-20',10),
(131,'Aarav Shah','2002-09-10','Male','aarav@gmail.com',9876500031,'Surat Gujarat','2022-06-10',1),
(132,'Maya Patel','2003-10-12','Female','maya@gmail.com',9876500032,'Ahmedabad Gujarat','2023-06-15',2),
(133,'Rishi Kumar','2001-11-14','Male','rishi@gmail.com',9876500033,'Delhi India','2021-07-10',3),
(134,'Tina Desai','2002-12-16','Female','tina@gmail.com',9876500034,'Mumbai Maharashtra','2022-06-12',4),
(135,'Om Sharma','2003-01-18','Male','om@gmail.com',9876500035,'Surat Gujarat','2023-06-10',5),
(136,'Sara Khan','2002-02-20','Female','sara@gmail.com',9876500036,'Hyderabad Telangana','2022-06-15',6),
(137,'Jay Mehta','2001-03-22','Male','jay@gmail.com',9876500037,'Vadodara Gujarat','2021-07-10',7),
(138,'Diya Shah','2003-04-24','Female','diya@gmail.com',9876500038,'Rajkot Gujarat','2023-06-12',8),
(139,'Mihir Rao','2002-05-26','Male','mihir@gmail.com',9876500039,'Pune Maharashtra','2022-06-10',9),
(140,'Ritu Jain','2001-06-28','Female','ritu@gmail.com',9876500040,'Jaipur Rajasthan','2021-07-15',10);

-- Inserting records into Faculty table:
INSERT INTO Faculty VALUES
(201,'Amit Joshi','amitj@gmail.com',9876510001,1),
(202,'Neha Sharma','nehas@gmail.com',9876510002,2),
(203,'Rajesh Patel','rajeshp@gmail.com',9876510003,3),
(204,'Pooja Mehta','poojam@gmail.com',9876510004,4),
(205,'Vijay Singh','vijays@gmail.com',9876510005,5),
(206,'Kiran Rao','kiranr@gmail.com',9876510006,6),
(207,'Anil Gupta','anilg@gmail.com',9876510007,7),
(208,'Meena Shah','meenas@gmail.com',9876510008,8),
(209,'Sanjay Kumar','sanjayk@gmail.com',9876510009,9),
(210,'Rita Desai','ritad@gmail.com',9876510010,10),
(211,'Arun Verma','arunv@gmail.com',9876510011,1),
(212,'Kavita Jain','kavitaj@gmail.com',9876510012,2),
(213,'Deepak Joshi','deepakj@gmail.com',9876510013,3),
(214,'Nisha Rao','nishar@gmail.com',9876510014,4),
(215,'Rakesh Shah','rakeshs@gmail.com',9876510015,5),
(216,'Sunita Patel','sunitap@gmail.com',9876510016,6),
(217,'Manoj Gupta','manojg@gmail.com',9876510017,7),
(218,'Priya Kumar','priyak@gmail.com',9876510018,8),
(219,'Rahul Mehta','rahulm@gmail.com',9876510019,9),
(220,'Swati Singh','swatis@gmail.com',9876510020,10),
(221,'Kunal Desai','kunald@gmail.com',9876510021,1),
(222,'Alka Sharma','alkas@gmail.com',9876510022,2),
(223,'Nitin Patel','nitinp@gmail.com',9876510023,3),
(224,'Seema Verma','seemav@gmail.com',9876510024,4),
(225,'Gaurav Rao','gauravr@gmail.com',9876510025,5),
(226,'Rekha Jain','rekhaj@gmail.com',9876510026,6),
(227,'Mohit Shah','mohits@gmail.com',9876510027,7),
(228,'Pallavi Gupta','pallavig@gmail.com',9876510028,8),
(229,'Suresh Mehta','sureshm@gmail.com',9876510029,9),
(230,'Anita Desai','anitad@gmail.com',9876510030,10);

-- Inserting records into Courses table:
INSERT INTO Courses VALUES
(301,'DBMS',201),
(302,'Python',201),
(303,'Java',211),
(304,'C Programming',221),
(305,'Web Development',202),
(306,'Data Science',202),
(307,'Networking',212),
(308,'Cyber Security',222),
(309,'Machine Learning',201),
(310,'Software Testing',211),
(311,'Thermodynamics',203),
(312,'Engineering Maths',213),
(313,'Fluid Mechanics',223),
(314,'Structural Design',204),
(315,'Surveying',214),
(316,'AutoCAD',224),
(317,'Power Systems',205),
(318,'Electrical Machines',215),
(319,'Digital Electronics',206),
(320,'Microprocessors',216),
(321,'Business Studies',207),
(322,'Marketing',217),
(323,'Accounting',227),
(324,'Statistics',208),
(325,'Calculus',218),
(326,'Linear Algebra',228),
(327,'Quantum Physics',209),
(328,'Optics',219),
(329,'Mechanics',229),
(330,'Organic Chemistry',210),
(331,'Inorganic Chemistry',220),
(332,'Physical Chemistry',230),
(333,'Database Design',221),
(334,'Cloud Computing',202),
(335,'Operating Systems',211);

-- Inserting records into Enrollments table:
INSERT INTO Enrollments VALUES
(401,101,301,'2023-06-10'),
(402,101,302,'2023-06-11'),
(403,102,305,'2023-06-12'),
(404,103,311,'2023-06-13'),
(405,104,314,'2023-06-14'),
(406,105,317,'2023-06-15'),
(407,106,319,'2023-06-16'),
(408,107,321,'2023-06-17'),
(409,108,324,'2023-06-18'),
(410,109,327,'2023-06-19'),
(411,110,330,'2023-06-20'),
(412,111,303,'2023-06-21'),
(413,112,306,'2023-06-22'),
(414,113,313,'2023-06-23'),
(415,114,315,'2023-06-24'),
(416,115,318,'2023-06-25'),
(417,116,320,'2023-06-26'),
(418,117,322,'2023-06-27'),
(419,118,325,'2023-06-28'),
(420,119,328,'2023-06-29'),
(421,120,331,'2023-06-30'),
(422,121,301,'2023-07-01'),
(423,122,305,'2023-07-02'),
(424,123,312,'2023-07-03'),
(425,124,314,'2023-07-04'),
(426,125,317,'2023-07-05'),
(427,126,319,'2023-07-06'),
(428,127,323,'2023-07-07'),
(429,128,326,'2023-07-08'),
(430,129,329,'2023-07-09'),
(431,130,332,'2023-07-10'),
(432,131,304,'2023-07-11'),
(433,132,307,'2023-07-12'),
(434,133,311,'2023-07-13'),
(435,134,316,'2023-07-14'),
(436,135,318,'2023-07-15'),
(437,136,320,'2023-07-16'),
(438,137,321,'2023-07-17'),
(439,138,324,'2023-07-18'),
(440,139,327,'2023-07-19');

-- Inserting records into Grades table;
INSERT INTO Grades VALUES
(601,101,301,95,'A+'),
(602,101,302,85,'A'),
(603,102,305,75,'B'),
(604,103,311,65,'C'),
(605,104,314,55,'D'),
(606,105,317,45,'E'),
(607,106,319,35,'F'),
(608,107,321,98,'A+'),
(609,108,324,88,'A'),
(610,109,327,78,'B'),
(611,110,330,68,'C'),
(612,111,303,58,'D'),
(613,112,306,48,'E'),
(614,113,313,38,'F'),
(615,114,315,92,'A+'),
(616,115,318,83,'A'),
(617,116,320,73,'B'),
(618,117,322,63,'C'),
(619,118,325,53,'D'),
(620,119,328,43,'E'),
(621,120,331,33,'F'),
(622,121,301,97,'A+'),
(623,122,305,86,'A'),
(624,123,312,76,'B'),
(625,124,314,66,'C'),
(626,125,317,56,'D'),
(627,126,319,46,'E'),
(628,127,323,36,'F'),
(629,128,326,91,'A+'),
(630,129,329,81,'A'),
(631,130,332,71,'B'),
(632,131,304,61,'C'),
(633,132,307,51,'D'),
(634,133,311,41,'E'),
(635,134,316,31,'F'),
(636,135,318,94,'A+'),
(637,136,320,84,'A'),
(638,137,321,74,'B'),
(639,138,324,64,'C'),
(640,139,327,54,'D');

-- Inserting records into Attendance table:
INSERT INTO Attendance
(attendance_id, student_id, course_id, attendance_date, status)
VALUES
-- Student 101
(501,101,301,'2023-07-01','Present'),
(502,101,301,'2023-07-02','Present'),
(503,101,301,'2023-07-03','Absent'),
(504,101,301,'2023-07-04','Present'),
(505,101,301,'2023-07-05','Late'),
(506,101,301,'2023-07-06','Present'),
(507,101,301,'2023-07-07','Present'),
(508,101,301,'2023-07-08','Present'),
(509,101,301,'2023-07-09','Absent'),
(510,101,301,'2023-07-10','Present'),

-- Student 102
(511,102,305,'2023-07-01','Present'),
(512,102,305,'2023-07-02','Absent'),
(513,102,305,'2023-07-03','Absent'),
(514,102,305,'2023-07-04','Present'),
(515,102,305,'2023-07-05','Late'),
(516,102,305,'2023-07-06','Absent'),
(517,102,305,'2023-07-07','Present'),
(518,102,305,'2023-07-08','Absent'),
(519,102,305,'2023-07-09','Present'),
(520,102,305,'2023-07-10','Absent'),

-- Student 103
(521,103,311,'2023-07-01','Present'),
(522,103,311,'2023-07-02','Present'),
(523,103,311,'2023-07-03','Present'),
(524,103,311,'2023-07-04','Present'),
(525,103,311,'2023-07-05','Late'),
(526,103,311,'2023-07-06','Present'),
(527,103,311,'2023-07-07','Present'),
(528,103,311,'2023-07-08','Absent'),
(529,103,311,'2023-07-09','Present'),
(530,103,311,'2023-07-10','Present'),

-- Student 104
(531,104,314,'2023-07-01','Absent'),
(532,104,314,'2023-07-02','Present'),
(533,104,314,'2023-07-03','Absent'),
(534,104,314,'2023-07-04','Late'),
(535,104,314,'2023-07-05','Present'),
(536,104,314,'2023-07-06','Absent'),
(537,104,314,'2023-07-07','Present'),
(538,104,314,'2023-07-08','Absent'),
(539,104,314,'2023-07-09','Present'),
(540,104,314,'2023-07-10','Absent'),

-- Student 105
(541,105,317,'2023-07-01','Present'),
(542,105,317,'2023-07-02','Present'),
(543,105,317,'2023-07-03','Present'),
(544,105,317,'2023-07-04','Present'),
(545,105,317,'2023-07-05','Present'),
(546,105,317,'2023-07-06','Late'),
(547,105,317,'2023-07-07','Present'),
(548,105,317,'2023-07-08','Present'),
(549,105,317,'2023-07-09','Present'),
(550,105,317,'2023-07-10','Present'),

-- Student 106
(551,106,319,'2023-07-01','Present'),
(552,106,319,'2023-07-02','Absent'),
(553,106,319,'2023-07-03','Present'),
(554,106,319,'2023-07-04','Absent'),
(555,106,319,'2023-07-05','Absent'),
(556,106,319,'2023-07-06','Present'),
(557,106,319,'2023-07-07','Late'),
(558,106,319,'2023-07-08','Absent'),
(559,106,319,'2023-07-09','Present'),
(560,106,319,'2023-07-10','Absent'),

-- Student 107
(561,107,321,'2023-07-01','Present'),
(562,107,321,'2023-07-02','Present'),
(563,107,321,'2023-07-03','Absent'),
(564,107,321,'2023-07-04','Present'),
(565,107,321,'2023-07-05','Present'),
(566,107,321,'2023-07-06','Present'),
(567,107,321,'2023-07-07','Late'),
(568,107,321,'2023-07-08','Present'),
(569,107,321,'2023-07-09','Present'),
(570,107,321,'2023-07-10','Present'),

-- Student 108
(571,108,324,'2023-07-01','Absent'),
(572,108,324,'2023-07-02','Absent'),
(573,108,324,'2023-07-03','Present'),
(574,108,324,'2023-07-04','Absent'),
(575,108,324,'2023-07-05','Late'),
(576,108,324,'2023-07-06','Absent'),
(577,108,324,'2023-07-07','Present'),
(578,108,324,'2023-07-08','Absent'),
(579,108,324,'2023-07-09','Absent'),
(580,108,324,'2023-07-10','Present'),

-- Student 109
(581,109,327,'2023-07-01','Present'),
(582,109,327,'2023-07-02','Present'),
(583,109,327,'2023-07-03','Present'),
(584,109,327,'2023-07-04','Present'),
(585,109,327,'2023-07-05','Late'),
(586,109,327,'2023-07-06','Present'),
(587,109,327,'2023-07-07','Present'),
(588,109,327,'2023-07-08','Present'),
(589,109,327,'2023-07-09','Present'),
(590,109,327,'2023-07-10','Present'),

-- Student 110
(591,110,330,'2023-07-01','Absent'),
(592,110,330,'2023-07-02','Absent'),
(593,110,330,'2023-07-03','Absent'),
(594,110,330,'2023-07-04','Present'),
(595,110,330,'2023-07-05','Absent'),
(596,110,330,'2023-07-06','Late'),
(597,110,330,'2023-07-07','Absent'),
(598,110,330,'2023-07-08','Present'),
(599,110,330,'2023-07-09','Absent'),
(600,110,330,'2023-07-10','Absent'),

-- Student 111
(601,111,303,'2023-07-01','Present'),
(602,111,303,'2023-07-02','Present'),
(603,111,303,'2023-07-03','Present'),
(604,111,303,'2023-07-04','Present'),
(605,111,303,'2023-07-05','Present'),
(606,111,303,'2023-07-06','Present'),
(607,111,303,'2023-07-07','Present'),
(608,111,303,'2023-07-08','Late'),
(609,111,303,'2023-07-09','Present'),
(610,111,303,'2023-07-10','Present'),

-- Student 112
(611,112,306,'2023-07-01','Absent'),
(612,112,306,'2023-07-02','Present'),
(613,112,306,'2023-07-03','Absent'),
(614,112,306,'2023-07-04','Absent'),
(615,112,306,'2023-07-05','Absent'),
(616,112,306,'2023-07-06','Present'),
(617,112,306,'2023-07-07','Absent'),
(618,112,306,'2023-07-08','Late'),
(619,112,306,'2023-07-09','Absent'),
(620,112,306,'2023-07-10','Present'),

-- Student 113
(621,113,313,'2023-07-01','Present'),
(622,113,313,'2023-07-02','Present'),
(623,113,313,'2023-07-03','Present'),
(624,113,313,'2023-07-04','Present'),
(625,113,313,'2023-07-05','Present'),
(626,113,313,'2023-07-06','Late'),
(627,113,313,'2023-07-07','Present'),
(628,113,313,'2023-07-08','Present'),
(629,113,313,'2023-07-09','Present'),
(630,113,313,'2023-07-10','Present'),

-- Student 114
(631,114,315,'2023-07-01','Absent'),
(632,114,315,'2023-07-02','Absent'),
(633,114,315,'2023-07-03','Present'),
(634,114,315,'2023-07-04','Absent'),
(635,114,315,'2023-07-05','Absent'),
(636,114,315,'2023-07-06','Absent'),
(637,114,315,'2023-07-07','Present'),
(638,114,315,'2023-07-08','Absent'),
(639,114,315,'2023-07-09','Late'),
(640,114,315,'2023-07-10','Present'),

-- Student 115
(641,115,318,'2023-07-01','Present'),
(642,115,318,'2023-07-02','Present'),
(643,115,318,'2023-07-03','Present'),
(644,115,318,'2023-07-04','Present'),
(645,115,318,'2023-07-05','Present'),
(646,115,318,'2023-07-06','Present'),
(647,115,318,'2023-07-07','Late'),
(648,115,318,'2023-07-08','Present'),
(649,115,318,'2023-07-09','Present'),
(650,115,318,'2023-07-10','Present'),

-- Student 116
(651,116,320,'2023-07-01','Absent'),
(652,116,320,'2023-07-02','Absent'),
(653,116,320,'2023-07-03','Absent'),
(654,116,320,'2023-07-04','Absent'),
(655,116,320,'2023-07-05','Present'),
(656,116,320,'2023-07-06','Absent'),
(657,116,320,'2023-07-07','Late'),
(658,116,320,'2023-07-08','Absent'),
(659,116,320,'2023-07-09','Absent'),
(660,116,320,'2023-07-10','Present'),

-- Student 117
(661,117,322,'2023-07-01','Present'),
(662,117,322,'2023-07-02','Present'),
(663,117,322,'2023-07-03','Present'),
(664,117,322,'2023-07-04','Present'),
(665,117,322,'2023-07-05','Present'),
(666,117,322,'2023-07-06','Present'),
(667,117,322,'2023-07-07','Present'),
(668,117,322,'2023-07-08','Present'),
(669,117,322,'2023-07-09','Late'),
(670,117,322,'2023-07-10','Present'),

-- Student 118
(671,118,325,'2023-07-01','Absent'),
(672,118,325,'2023-07-02','Absent'),
(673,118,325,'2023-07-03','Absent'),
(674,118,325,'2023-07-04','Present'),
(675,118,325,'2023-07-05','Absent'),
(676,118,325,'2023-07-06','Absent'),
(677,118,325,'2023-07-07','Absent'),
(678,118,325,'2023-07-08','Late'),
(679,118,325,'2023-07-09','Absent'),
(680,118,325,'2023-07-10','Present'),

-- Student 119
(681,119,328,'2023-07-01','Present'),
(682,119,328,'2023-07-02','Present'),
(683,119,328,'2023-07-03','Present'),
(684,119,328,'2023-07-04','Present'),
(685,119,328,'2023-07-05','Present'),
(686,119,328,'2023-07-06','Present'),
(687,119,328,'2023-07-07','Present'),
(688,119,328,'2023-07-08','Late'),
(689,119,328,'2023-07-09','Present'),
(690,119,328,'2023-07-10','Present'),

-- Student 120
(691,120,331,'2023-07-01','Absent'),
(692,120,331,'2023-07-02','Absent'),
(693,120,331,'2023-07-03','Absent'),
(694,120,331,'2023-07-04','Absent'),
(695,120,331,'2023-07-05','Absent'),
(696,120,331,'2023-07-06','Present'),
(697,120,331,'2023-07-07','Absent'),
(698,120,331,'2023-07-08','Absent'),
(699,120,331,'2023-07-09','Late'),
(700,120,331,'2023-07-10','Present'),

-- Student 121
(701,121,301,'2023-07-01','Present'),
(702,121,301,'2023-07-02','Present'),
(703,121,301,'2023-07-03','Present'),
(704,121,301,'2023-07-04','Present'),
(705,121,301,'2023-07-05','Present'),
(706,121,301,'2023-07-06','Present'),
(707,121,301,'2023-07-07','Present'),
(708,121,301,'2023-07-08','Present'),
(709,121,301,'2023-07-09','Present'),
(710,121,301,'2023-07-10','Late'),

-- Student 122
(711,122,305,'2023-07-01','Absent'),
(712,122,305,'2023-07-02','Present'),
(713,122,305,'2023-07-03','Absent'),
(714,122,305,'2023-07-04','Absent'),
(715,122,305,'2023-07-05','Absent'),
(716,122,305,'2023-07-06','Absent'),
(717,122,305,'2023-07-07','Present'),
(718,122,305,'2023-07-08','Absent'),
(719,122,305,'2023-07-09','Late'),
(720,122,305,'2023-07-10','Absent'),

-- Student 123
(721,123,312,'2023-07-01','Present'),
(722,123,312,'2023-07-02','Present'),
(723,123,312,'2023-07-03','Present'),
(724,123,312,'2023-07-04','Present'),
(725,123,312,'2023-07-05','Present'),
(726,123,312,'2023-07-06','Present'),
(727,123,312,'2023-07-07','Late'),
(728,123,312,'2023-07-08','Present'),
(729,123,312,'2023-07-09','Present'),
(730,123,312,'2023-07-10','Present'),

-- Student 124
(731,124,314,'2023-07-01','Absent'),
(732,124,314,'2023-07-02','Absent'),
(733,124,314,'2023-07-03','Present'),
(734,124,314,'2023-07-04','Absent'),
(735,124,314,'2023-07-05','Absent'),
(736,124,314,'2023-07-06','Late'),
(737,124,314,'2023-07-07','Absent'),
(738,124,314,'2023-07-08','Absent'),
(739,124,314,'2023-07-09','Present'),
(740,124,314,'2023-07-10','Absent'),

-- Student 125
(741,125,317,'2023-07-01','Present'),
(742,125,317,'2023-07-02','Present'),
(743,125,317,'2023-07-03','Present'),
(744,125,317,'2023-07-04','Present'),
(745,125,317,'2023-07-05','Present'),
(746,125,317,'2023-07-06','Present'),
(747,125,317,'2023-07-07','Present'),
(748,125,317,'2023-07-08','Late'),
(749,125,317,'2023-07-09','Present'),
(750,125,317,'2023-07-10','Present'),

-- Student 126
(751,126,319,'2023-07-01','Absent'),
(752,126,319,'2023-07-02','Absent'),
(753,126,319,'2023-07-03','Absent'),
(754,126,319,'2023-07-04','Present'),
(755,126,319,'2023-07-05','Absent'),
(756,126,319,'2023-07-06','Absent'),
(757,126,319,'2023-07-07','Absent'),
(758,126,319,'2023-07-08','Late'),
(759,126,319,'2023-07-09','Absent'),
(760,126,319,'2023-07-10','Present'),

-- Student 127
(761,127,323,'2023-07-01','Present'),
(762,127,323,'2023-07-02','Present'),
(763,127,323,'2023-07-03','Present'),
(764,127,323,'2023-07-04','Present'),
(765,127,323,'2023-07-05','Present'),
(766,127,323,'2023-07-06','Late'),
(767,127,323,'2023-07-07','Present'),
(768,127,323,'2023-07-08','Present'),
(769,127,323,'2023-07-09','Present'),
(770,127,323,'2023-07-10','Present'),

-- Student 128
(771,128,326,'2023-07-01','Absent'),
(772,128,326,'2023-07-02','Absent'),
(773,128,326,'2023-07-03','Absent'),
(774,128,326,'2023-07-04','Absent'),
(775,128,326,'2023-07-05','Present'),
(776,128,326,'2023-07-06','Absent'),
(777,128,326,'2023-07-07','Late'),
(778,128,326,'2023-07-08','Absent'),
(779,128,326,'2023-07-09','Absent'),
(780,128,326,'2023-07-10','Present'),

-- Student 129
(781,129,329,'2023-07-01','Present'),
(782,129,329,'2023-07-02','Present'),
(783,129,329,'2023-07-03','Present'),
(784,129,329,'2023-07-04','Present'),
(785,129,329,'2023-07-05','Present'),
(786,129,329,'2023-07-06','Present'),
(787,129,329,'2023-07-07','Present'),
(788,129,329,'2023-07-08','Late'),
(789,129,329,'2023-07-09','Present'),
(790,129,329,'2023-07-10','Present'),

-- Student 130
(791,130,332,'2023-07-01','Absent'),
(792,130,332,'2023-07-02','Absent'),
(793,130,332,'2023-07-03','Absent'),
(794,130,332,'2023-07-04','Absent'),
(795,130,332,'2023-07-05','Absent'),
(796,130,332,'2023-07-06','Present'),
(797,130,332,'2023-07-07','Absent'),
(798,130,332,'2023-07-08','Late'),
(799,130,332,'2023-07-09','Absent'),
(800,130,332,'2023-07-10','Present'),

-- Student 131
(801,131,304,'2023-07-01','Present'),
(802,131,304,'2023-07-02','Present'),
(803,131,304,'2023-07-03','Present'),
(804,131,304,'2023-07-04','Present'),
(805,131,304,'2023-07-05','Present'),
(806,131,304,'2023-07-06','Present'),
(807,131,304,'2023-07-07','Present'),
(808,131,304,'2023-07-08','Late'),
(809,131,304,'2023-07-09','Present'),
(810,131,304,'2023-07-10','Present'),

-- Student 132
(811,132,307,'2023-07-01','Absent'),
(812,132,307,'2023-07-02','Absent'),
(813,132,307,'2023-07-03','Absent'),
(814,132,307,'2023-07-04','Present'),
(815,132,307,'2023-07-05','Absent'),
(816,132,307,'2023-07-06','Absent'),
(817,132,307,'2023-07-07','Absent'),
(818,132,307,'2023-07-08','Late'),
(819,132,307,'2023-07-09','Absent'),
(820,132,307,'2023-07-10','Present'),

-- Student 133
(821,133,311,'2023-07-01','Present'),
(822,133,311,'2023-07-02','Present'),
(823,133,311,'2023-07-03','Present'),
(824,133,311,'2023-07-04','Present'),
(825,133,311,'2023-07-05','Present'),
(826,133,311,'2023-07-06','Present'),
(827,133,311,'2023-07-07','Present'),
(828,133,311,'2023-07-08','Late'),
(829,133,311,'2023-07-09','Present'),
(830,133,311,'2023-07-10','Present'),

-- Student 134
(831,134,316,'2023-07-01','Absent'),
(832,134,316,'2023-07-02','Absent'),
(833,134,316,'2023-07-03','Present'),
(834,134,316,'2023-07-04','Absent'),
(835,134,316,'2023-07-05','Absent'),
(836,134,316,'2023-07-06','Late'),
(837,134,316,'2023-07-07','Absent'),
(838,134,316,'2023-07-08','Absent'),
(839,134,316,'2023-07-09','Present'),
(840,134,316,'2023-07-10','Absent'),

-- Student 135
(841,135,318,'2023-07-01','Present'),
(842,135,318,'2023-07-02','Present'),
(843,135,318,'2023-07-03','Present'),
(844,135,318,'2023-07-04','Present'),
(845,135,318,'2023-07-05','Present'),
(846,135,318,'2023-07-06','Present'),
(847,135,318,'2023-07-07','Present'),
(848,135,318,'2023-07-08','Late'),
(849,135,318,'2023-07-09','Present'),
(850,135,318,'2023-07-10','Present'),

-- Student 136
(851,136,320,'2023-07-01','Absent'),
(852,136,320,'2023-07-02','Absent'),
(853,136,320,'2023-07-03','Absent'),
(854,136,320,'2023-07-04','Absent'),
(855,136,320,'2023-07-05','Present'),
(856,136,320,'2023-07-06','Absent'),
(857,136,320,'2023-07-07','Late'),
(858,136,320,'2023-07-08','Absent'),
(859,136,320,'2023-07-09','Absent'),
(860,136,320,'2023-07-10','Present'),

-- Student 137
(861,137,321,'2023-07-01','Present'),
(862,137,321,'2023-07-02','Present'),
(863,137,321,'2023-07-03','Present'),
(864,137,321,'2023-07-04','Present'),
(865,137,321,'2023-07-05','Present'),
(866,137,321,'2023-07-06','Late'),
(867,137,321,'2023-07-07','Present'),
(868,137,321,'2023-07-08','Present'),
(869,137,321,'2023-07-09','Present'),
(870,137,321,'2023-07-10','Present'),

-- Student 138
(871,138,324,'2023-07-01','Absent'),
(872,138,324,'2023-07-02','Absent'),
(873,138,324,'2023-07-03','Absent'),
(874,138,324,'2023-07-04','Present'),
(875,138,324,'2023-07-05','Absent'),
(876,138,324,'2023-07-06','Absent'),
(877,138,324,'2023-07-07','Absent'),
(878,138,324,'2023-07-08','Late'),
(879,138,324,'2023-07-09','Absent'),
(880,138,324,'2023-07-10','Present'),

-- Student 139
(881,139,327,'2023-07-01','Present'),
(882,139,327,'2023-07-02','Present'),
(883,139,327,'2023-07-03','Present'),
(884,139,327,'2023-07-04','Present'),
(885,139,327,'2023-07-05','Present'),
(886,139,327,'2023-07-06','Present'),
(887,139,327,'2023-07-07','Present'),
(888,139,327,'2023-07-08','Late'),
(889,139,327,'2023-07-09','Present'),
(890,139,327,'2023-07-10','Present'),

-- Student 140
(891,140,330,'2023-07-01','Absent'),
(892,140,330,'2023-07-02','Absent'),
(893,140,330,'2023-07-03','Absent'),
(894,140,330,'2023-07-04','Present'),
(895,140,330,'2023-07-05','Absent'),
(896,140,330,'2023-07-06','Absent'),
(897,140,330,'2023-07-07','Late'),
(898,140,330,'2023-07-08','Absent'),
(899,140,330,'2023-07-09','Absent'),
(900,140,330,'2023-07-10','Present');

-- Update student records when they change contact details:
UPDATE Students
SET phone_number = 9876500041
WHERE student_id = 101;

-- Delete studetns who have dropped out:
DELETE FROM Enrollments -- Foreign key constraint
WHERE student_id = 105;
DELETE FROM Attendance -- Foreign key constraint
WHERE student_id = 105;
DELETE FROM Grades -- Foreign key constraint
WHERE student_id = 105;
DELETE FROM Students -- Foreign key constraint
WHERE student_id = 105;

-- Get students enrolled in th Computer Science Department:
SELECT * FROM Students
WHERE department_id = 1;

-- Retrieve the top 10 highest-scoring studetns:
SELECT * FROM Grades
ORDER BY marks_obtained DESC 
LIMIT 10;

-- List faculty members NOT assigned to any course:
SELECT * FROM Faculty f
WHERE NOT EXISTS (SELECT 1 FROM Courses c WHERE c.faculty_id = f.faculty_id);

-- List studetns alphabetically by name:
SELECT * FROM Students
ORDER BY name;

-- Count the number of students enrolled in each department:
SELECT department_id, COUNT(*) AS 'Total_Students' from Students
GROUP BY department_id;

-- Show the average marks per course:
SELECT Course_id, AVG(marks_obtained) AS 'Average_Marks' FROM Grades
GROUP BY course_id;

-- Show the average marks per course:
SELECT Course_id, MAX(marks_obtained) AS 'Highest_Marks', MIN(marks_obtained) AS 'Lowest_Marks' FROM Grades
GROUP BY course_id;

-- Calculate the total number of students per department:
SELECT department_id, COUNT(*) AS 'Total_Students' from Students
GROUP BY department_id;

-- Retrieve student details along with their department using INNER JOIN:
SELECT * FROM Students s
INNER JOIN Departments d
ON s.department_id = d.department_id;

-- Find students with marks above the average score:
SELECT DISTINCT s.student_id, s.name, g.marks_obtained FROM Students s
INNER JOIN Grades g
ON s.student_id = g.student_id
WHERE g.marks_obtained > (SELECT AVG(marks_obtained) FROM Grades);

-- Retrieve courses taught by faculty members with at least 5 years of experience:
    -- Alterin the table Faculty:
    ALTER TABLE Faculty ADD COLUMN Enrollmet_Date DATE;
    -- Updating records
    ALTER TABLE Faculty ADD COLUMN Enrollmet_Date DATE;
    UPDATE Faculty
    SET Enrollmet_Date = CASE faculty_id
        WHEN 201 THEN '2015-06-10'
        WHEN 202 THEN '2017-07-15'
        WHEN 203 THEN '2019-01-20'
        WHEN 204 THEN '2014-08-12'
        WHEN 205 THEN '2021-03-05'
        WHEN 206 THEN '2016-09-18'
        WHEN 207 THEN '2018-02-25'
        WHEN 208 THEN '2013-11-10'
        WHEN 209 THEN '2020-06-15'
        WHEN 210 THEN '2012-04-20'
        WHEN 211 THEN '2017-01-10'
        WHEN 212 THEN '2019-08-05'
        WHEN 213 THEN '2014-03-15'
        WHEN 214 THEN '2022-07-01'
        WHEN 215 THEN '2016-12-20'
        WHEN 216 THEN '2018-05-10'
        WHEN 217 THEN '2011-09-15'
        WHEN 218 THEN '2020-02-12'
        WHEN 219 THEN '2015-11-25'
        WHEN 220 THEN '2021-08-18'
    END;
 -- Main logical code:
SELECT f.name, c.course_name FROM Faculty f
INNER JOIN Courses c
ON c.faculty_id = f.faculty_id
WHERE YEAR(CURDATE()) - YEAR(Enrollment_Date) > 5;

-- Identify students who have missed more than 10 classes:
SELECT s.student_id, s.name, COUNT(a.attendance_id) AS 'Missed_Classes' FROM Students s
INNER JOIN Attendance a
ON s.student_id = a.student_id
WHERE a.status = 'Absent'
GROUP BY s.student_id, s.name
HAVING COUNT(a.attendance_id) > 10; -- Use 6 inplace of 10 to have a result

-- Extract the month from attendance_date to analyze attendance trends:
SELECT MONTH(attendance_date) AS 'Month' FROM Attendance;

-- Calculate the number of years since a student's admission:
SELECT student_id, TIMESTAMPDIFF(Year, enrollment_date, CURDATE()) FROM Enrollments;

-- Formate attendance_date as DD-MM-YYYY:
SELECT DATE_FORMAT(attendance_date, '%d-%m-%Y') AS 'Formatted_Date' FROM Attendance;

-- Convert all faculty names to uppercase:
SELECT *, UPPER(name) AS 'UppercaseName' FROM Faculty;

-- Trim unnecessary spaces from student names:
SELECT *, TRIM(name) AS 'TrimmedNames' FROM Students;

-- Replace NULL email fields with 'Email Not Provided':
SELECT COALESCE(email, 'Email Not Provided') AS 'ReplaceEmail' FROM Students;

-- Rank students based on their overall marks:
SELECT *, RANK() OVER(ORDER BY marks_obtained DESC) AS 'Ranks' FROM Grades;

-- Assing student performance levels:
SELECT *,
CASE
WHEN marks_obtained > 90 THEN 'Excellent'
WHEN marks_obtained BETWEEN 75 AND 90 THEN 'Good'
ELSE 'Need Improvement'
END AS 'PerformanceLevel'
FROM Grades;
