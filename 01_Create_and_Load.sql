-- Q1: create database (run in SSMS)
IF DB_ID(N'EdufyiStudentDemo') IS NULL CREATE DATABASE EdufyiStudentDemo;
GO
USE EdufyiStudentDemo;
GO
-- Use a fresh database. Stop if any demo table is already present.
IF OBJECT_ID('dbo.Students') IS NOT NULL OR OBJECT_ID('dbo.Books') IS NOT NULL OR OBJECT_ID('dbo.Internship') IS NOT NULL
    THROW 50001, 'A demo table already exists. Use a fresh database.', 1;
SET XACT_ABORT ON;
BEGIN TRANSACTION;
CREATE TABLE dbo.Students (Name nvarchar(100) PRIMARY KEY, College nvarchar(100) NOT NULL, Branch nvarchar(30) NOT NULL, College_Fees decimal(12,2) NOT NULL CHECK(College_Fees>=0));
CREATE TABLE dbo.Books (Name nvarchar(100) PRIMARY KEY REFERENCES dbo.Students(Name), Book_Title nvarchar(200) NOT NULL, Units int NOT NULL CHECK(Units>=0), Price decimal(12,2) NOT NULL CHECK(Price>=0), Discount decimal(5,4) NOT NULL CHECK(Discount BETWEEN 0 AND 1));
CREATE TABLE dbo.Internship (Name nvarchar(100) PRIMARY KEY REFERENCES dbo.Students(Name), DOB date NOT NULL, Joining_Date date NOT NULL, Gender char(1) NOT NULL CHECK(Gender IN ('M','F')), Salary decimal(12,2) NOT NULL CHECK(Salary>=0), CHECK(Joining_Date>DOB));

-- Q2: synthetic demonstration rows for the public version.
INSERT INTO dbo.Students (Name, College, Branch, College_Fees) VALUES
(N'Student_01', N'College_A', N'MBA', 31800),
(N'Student_02', N'College_B', N'BTECH', 32950),
(N'Student_03', N'College_C', N'MCA', 34100),
(N'Student_04', N'College_D', N'BA', 35250),
(N'Student_05', N'College_E', N'MTECH', 36400),
(N'Student_06', N'College_A', N'BSC', 37550),
(N'Student_07', N'College_B', N'BCA', 38700),
(N'Student_08', N'College_C', N'MTECH', 39850),
(N'Student_09', N'College_D', N'MBA', 41000),
(N'Student_10', N'College_E', N'BTECH', 42150),
(N'Student_11', N'College_A', N'BA', 43300),
(N'Student_12', N'College_B', N'MCA', 44450),
(N'Student_13', N'College_C', N'BSC', 45600),
(N'Student_14', N'College_D', N'MTECH', 46750),
(N'Student_15', N'College_E', N'BBA', 47900);
INSERT INTO dbo.Books (Name, Book_Title, Units, Price, Discount) VALUES
(N'Student_01', N'Advanced Programming with C', 6, 401, 0.06),
(N'Student_02', N'Semi Conductors', 9, 329, 0.13),
(N'Student_03', N'Management Studies', 12, 382, 0.03),
(N'Student_04', N'Python for IOT', 11, 521, 0.08),
(N'Student_05', N'AI & Machine Learning', 8, 361, 0.07),
(N'Student_06', N'Applied Mathematics', 12, 384, 0.18),
(N'Student_07', N'Economics', 8, 382, 0.14),
(N'Student_08', N'Computer Science', 7, 357, 0.02),
(N'Student_09', N'Business Principles', 16, 420, 0.06),
(N'Student_10', N'Geography of India', 9, 431, 0.17),
(N'Student_11', N'Programming and data Structures', 11, 474, 0.12),
(N'Student_12', N'Database Systems', 14, 326, 0.16),
(N'Student_13', N'Accounting for Managers', 16, 342, 0.14),
(N'Student_14', N'Theory of Computer Science', 13, 232, 0.11),
(N'Student_15', N'History', 14, 219, 0.09);
INSERT INTO dbo.Internship (Name, DOB, Joining_Date, Gender, Salary) VALUES
(N'Student_01', N'1998-01-02', N'2024-01-04', N'M', 13450),
(N'Student_02', N'1999-08-14', N'2025-02-05', N'F', 24065),
(N'Student_03', N'2000-03-18', N'2024-04-06', N'M', 20205),
(N'Student_04', N'1998-10-15', N'2025-09-07', N'F', 16345),
(N'Student_05', N'1999-05-07', N'2024-08-08', N'M', 26960),
(N'Student_06', N'2000-12-04', N'2025-10-09', N'F', 23100),
(N'Student_07', N'1998-07-11', N'2024-05-10', N'M', 19240),
(N'Student_08', N'1999-02-06', N'2025-09-11', N'F', 15380),
(N'Student_09', N'2000-09-02', N'2024-06-12', N'M', 25995),
(N'Student_10', N'1998-04-15', N'2025-07-13', N'F', 22135),
(N'Student_11', N'1999-11-12', N'2024-10-14', N'M', 18275),
(N'Student_12', N'2000-06-22', N'2025-11-15', N'F', 14415),
(N'Student_13', N'1998-01-20', N'2024-09-16', N'M', 25030),
(N'Student_14', N'1999-08-07', N'2025-10-17', N'F', 21170),
(N'Student_15', N'2000-03-11', N'2024-12-18', N'M', 17310);
COMMIT;
GO
SELECT (SELECT COUNT(*) FROM dbo.Students) AS Students, (SELECT COUNT(*) FROM dbo.Books) AS Books, (SELECT COUNT(*) FROM dbo.Internship) AS Internships;
