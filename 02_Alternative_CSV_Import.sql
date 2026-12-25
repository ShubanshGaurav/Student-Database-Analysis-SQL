-- Alternative Q2: run instead of INSERT import on empty tables. SQL Server 2017+.
-- Edit server-accessible paths before running.
USE EdufyiStudentDemo;
GO
SET XACT_ABORT ON;
BEGIN TRANSACTION;
BULK INSERT dbo.Students FROM 'C:\SQL_Project\Students.csv' WITH (FORMAT='CSV', FIRSTROW=2, FIELDQUOTE='"', ROWTERMINATOR='0x0a', CODEPAGE='65001');
BULK INSERT dbo.Books FROM 'C:\SQL_Project\Books.csv' WITH (FORMAT='CSV', FIRSTROW=2, FIELDQUOTE='"', ROWTERMINATOR='0x0a', CODEPAGE='65001');
BULK INSERT dbo.Internship FROM 'C:\SQL_Project\Internship.csv' WITH (FORMAT='CSV', FIRSTROW=2, FIELDQUOTE='"', ROWTERMINATOR='0x0a', CODEPAGE='65001');
COMMIT;
