USE EdufyiStudentDemo;
GO
DECLARE @AsOf date = '20261215';

-- Q1. Create Student Database
-- See 01_Create_and_Load.sql for CREATE DATABASE and table definitions.

-- Q2. Import flat file
-- CSV import alternative and portable INSERT script provided.
SELECT (SELECT COUNT(*) FROM dbo.Students) AS Students, (SELECT COUNT(*) FROM dbo.Books) AS Books, (SELECT COUNT(*) FROM dbo.Internship) AS Internships;

-- Q3. Courses completed by majority
-- Completion status absent; branch enrollment is a proxy. No branch has an absolute majority.
WITH Counts AS (SELECT Branch, COUNT(*) AS Student_Count FROM dbo.Students GROUP BY Branch) SELECT * FROM Counts WHERE Student_Count=(SELECT MAX(Student_Count) FROM Counts) ORDER BY 1;

-- Q4. College and branch below average fee
SELECT College, Branch, College_Fees FROM dbo.Students WHERE College_Fees < (SELECT AVG(College_Fees*1.0) FROM dbo.Students) ORDER BY College_Fees, College, Branch;

-- Q5. Books below average units
SELECT Book_Title, Units FROM dbo.Books WHERE Units < (SELECT AVG(Units*1.0) FROM dbo.Books) ORDER BY Units, Book_Title;

-- Q6. Most senior female student
-- Seniority defined by earliest internship joining date.
SELECT * FROM dbo.Internship WHERE Gender='F' AND Joining_Date=(SELECT MIN(Joining_Date) FROM dbo.Internship WHERE Gender='F') ORDER BY Name;

-- Q7. Highest internship joining month
WITH Counts AS (SELECT MONTH(Joining_Date) AS Month_Number, COUNT(*) AS Student_Count FROM dbo.Internship GROUP BY MONTH(Joining_Date)) SELECT * FROM Counts WHERE Student_Count=(SELECT MAX(Student_Count) FROM Counts) ORDER BY 1;

-- Q8. Student ages
-- Age as of 2026-12-15, completed years.
SELECT Name, DOB, DATEDIFF(year, DOB, @AsOf) - CASE WHEN DATEADD(year, DATEDIFF(year, DOB, @AsOf), DOB) > @AsOf THEN 1 ELSE 0 END AS Age FROM dbo.Internship ORDER BY Name;

-- Q9. Enrollment by branch
SELECT Branch, COUNT(*) AS Student_Count FROM dbo.Students GROUP BY Branch ORDER BY Student_Count DESC, 1;

-- Q10. Highest discount book
-- Discount is a fraction; highest percentage, not monetary amount.
SELECT * FROM dbo.Books WHERE 1=1 AND Discount=(SELECT MAX(Discount) FROM dbo.Books WHERE 1=1) ORDER BY Name;

-- Q11. Experience highest to lowest
-- Elapsed time since joining; no end date or prior experience provided.
SELECT Name, Joining_Date, DATEDIFF(day, Joining_Date, @AsOf) AS Experience_Days FROM dbo.Internship ORDER BY Experience_Days DESC, Name;

-- Q12. Difference between selling and discounted price
-- Interpreted as listed price minus net selling price.
SELECT Name, Book_Title, Price AS Listed_Price, ROUND(Price*(1-Discount),2) AS Selling_Price, ROUND(Price*Discount,2) AS Discount_Amount FROM dbo.Books ORDER BY Name;

-- Q13. Costliest book
SELECT * FROM dbo.Books WHERE 1=1 AND Price=(SELECT MAX(Price) FROM dbo.Books WHERE 1=1) ORDER BY Name;

-- Q14. Highest college fee and branch
SELECT College, Branch, College_Fees, Name FROM dbo.Students WHERE 1=1 AND College_Fees=(SELECT MAX(College_Fees) FROM dbo.Students WHERE 1=1) ORDER BY Name;

-- Q15. Highest selling price
SELECT Name, Book_Title, ROUND(Price*(1-Discount),2) AS Selling_Price FROM dbo.Books WHERE 1=1 AND ROUND(Price*(1-Discount),2)=(SELECT MAX(ROUND(Price*(1-Discount),2)) FROM dbo.Books WHERE 1=1) ORDER BY Name;

-- Q16. Publisher of least sold book
SELECT * FROM dbo.Books WHERE 1=1 AND Units=(SELECT MIN(Units) FROM dbo.Books WHERE 1=1) ORDER BY Name;

-- Q17. Student publishing most expensive book
SELECT * FROM dbo.Books WHERE 1=1 AND Price=(SELECT MAX(Price) FROM dbo.Books WHERE 1=1) ORDER BY Name;

-- Q18. Student publishing cheapest book
SELECT * FROM dbo.Books WHERE 1=1 AND Price=(SELECT MIN(Price) FROM dbo.Books WHERE 1=1) ORDER BY Name;

-- Q19. Books at lowest and highest selling prices
SELECT Book_Title, ROUND(Price*(1-Discount),2) AS Selling_Price FROM dbo.Books WHERE ROUND(Price*(1-Discount),2) IN (SELECT MIN(ROUND(Price*(1-Discount),2)) FROM dbo.Books UNION SELECT MAX(ROUND(Price*(1-Discount),2)) FROM dbo.Books) ORDER BY Selling_Price, Book_Title;

-- Q20. Youngest student
SELECT * FROM dbo.Internship WHERE 1=1 AND DOB=(SELECT MAX(DOB) FROM dbo.Internship WHERE 1=1) ORDER BY Name;

-- Q21. Most senior male student
SELECT * FROM dbo.Internship WHERE Gender='M' AND Joining_Date=(SELECT MIN(Joining_Date) FROM dbo.Internship WHERE Gender='M') ORDER BY Name;

-- Q22. Oldest male born in 1998
SELECT * FROM dbo.Internship WHERE Gender='M' AND YEAR(DOB)=1998 AND DOB=(SELECT MIN(DOB) FROM dbo.Internship WHERE Gender='M' AND YEAR(DOB)=1998) ORDER BY Name;

-- Q23. Male salaries below female average
SELECT Name, Salary FROM dbo.Internship WHERE Gender='M' AND Salary < (SELECT AVG(Salary*1.0) FROM dbo.Internship WHERE Gender='F') ORDER BY Salary, Name;

-- Q24. Highest male salary
SELECT * FROM dbo.Internship WHERE Gender='M' AND Salary=(SELECT MAX(Salary) FROM dbo.Internship WHERE Gender='M') ORDER BY Name;

-- Q25. Students pursuing MTech and MCA
SELECT * FROM dbo.Students WHERE Branch IN ('MTECH','MCA') ORDER BY Branch, Name;

-- Q26. Students born January and April
SELECT Name, DOB FROM dbo.Internship WHERE MONTH(DOB) IN (1,4) ORDER BY MONTH(DOB), DOB, Name;

-- Q27. Age highest to lowest
SELECT Name, DOB, DATEDIFF(year, DOB, @AsOf) - CASE WHEN DATEADD(year, DATEDIFF(year, DOB, @AsOf), DOB) > @AsOf THEN 1 ELSE 0 END AS Age FROM dbo.Internship ORDER BY DOB, Name;

-- Q28. Second highest distinct salary
SELECT * FROM dbo.Internship WHERE Salary=(SELECT MAX(Salary) FROM dbo.Internship WHERE Salary < (SELECT MAX(Salary) FROM dbo.Internship)) ORDER BY Name;

-- Q29. College with most students
WITH Counts AS (SELECT College, COUNT(*) AS Student_Count FROM dbo.Students GROUP BY College) SELECT * FROM Counts WHERE Student_Count=(SELECT MAX(Student_Count) FROM Counts) ORDER BY 1;

-- Q30. Most junior male
SELECT * FROM dbo.Internship WHERE Gender='M' AND Joining_Date=(SELECT MAX(Joining_Date) FROM dbo.Internship WHERE Gender='M') ORDER BY Name;

-- Q31. Average student salary
SELECT ROUND(AVG(Salary*1.0),2) AS Average_Salary FROM dbo.Internship;

-- Q32. Oldest student
SELECT * FROM dbo.Internship WHERE 1=1 AND DOB=(SELECT MIN(DOB) FROM dbo.Internship WHERE 1=1) ORDER BY Name;

-- Q33. Oldest female born 1998
SELECT * FROM dbo.Internship WHERE Gender='F' AND YEAR(DOB)=1998 AND DOB=(SELECT MIN(DOB) FROM dbo.Internship WHERE Gender='F' AND YEAR(DOB)=1998) ORDER BY Name;

-- Q34. Highest female salary
SELECT * FROM dbo.Internship WHERE Gender='F' AND Salary=(SELECT MAX(Salary) FROM dbo.Internship WHERE Gender='F') ORDER BY Name;

-- Q35. Students pursuing MBA
SELECT * FROM dbo.Students WHERE Branch='MBA' ORDER BY Name;

-- Q36. Institute with most students
-- Institute interpreted as College; no separate institute field.
WITH Counts AS (SELECT College, COUNT(*) AS Student_Count FROM dbo.Students GROUP BY College) SELECT * FROM Counts WHERE Student_Count=(SELECT MAX(Student_Count) FROM Counts) ORDER BY 1;

-- Q37. Most common birth month
WITH Counts AS (SELECT MONTH(DOB) AS Month_Number, COUNT(*) AS Student_Count FROM dbo.Internship GROUP BY MONTH(DOB)) SELECT * FROM Counts WHERE Student_Count=(SELECT MAX(Student_Count) FROM Counts) ORDER BY 1;

-- Q38. Lowest selling price
SELECT Name, Book_Title, ROUND(Price*(1-Discount),2) AS Selling_Price FROM dbo.Books WHERE 1=1 AND ROUND(Price*(1-Discount),2)=(SELECT MIN(ROUND(Price*(1-Discount),2)) FROM dbo.Books WHERE 1=1) ORDER BY Name;

-- Q39. Highest units sold
SELECT * FROM dbo.Books WHERE 1=1 AND Units=(SELECT MAX(Units) FROM dbo.Books WHERE 1=1) ORDER BY Name;

-- Q40. Students with lowest and highest selling price
SELECT Name, Book_Title, ROUND(Price*(1-Discount),2) AS Selling_Price FROM dbo.Books WHERE ROUND(Price*(1-Discount),2) IN (SELECT MIN(ROUND(Price*(1-Discount),2)) FROM dbo.Books UNION SELECT MAX(ROUND(Price*(1-Discount),2)) FROM dbo.Books) ORDER BY Selling_Price, Book_Title;

-- Q41. Most junior female
SELECT * FROM dbo.Internship WHERE Gender='F' AND Joining_Date=(SELECT MAX(Joining_Date) FROM dbo.Internship WHERE Gender='F') ORDER BY Name;

-- Q42. Earliest male born 1999
SELECT * FROM dbo.Internship WHERE Gender='M' AND YEAR(DOB)=1999 AND DOB=(SELECT MIN(DOB) FROM dbo.Internship WHERE Gender='M' AND YEAR(DOB)=1999) ORDER BY Name;

-- Q43. Students at each college
SELECT College, COUNT(*) AS Student_Count FROM dbo.Students GROUP BY College ORDER BY Student_Count DESC, 1;

-- Q44. Selling cost of each book
SELECT Book_Title, Units, ROUND(Price*(1-Discount),2) AS Selling_Price, ROUND(Units*ROUND(Price*(1-Discount),2),2) AS Total_Sales FROM dbo.Books ORDER BY Book_Title;

-- Q45. Lowest male salary
SELECT * FROM dbo.Internship WHERE Gender='M' AND Salary=(SELECT MIN(Salary) FROM dbo.Internship WHERE Gender='M') ORDER BY Name;

-- Q46. Average selling price
-- Unweighted mean across titles.
SELECT ROUND(AVG(ROUND(Price*(1-Discount),2)),2) AS Average_Selling_Price FROM dbo.Books;

-- Q47. Earliest female born 1999
SELECT * FROM dbo.Internship WHERE Gender='F' AND YEAR(DOB)=1999 AND DOB=(SELECT MIN(DOB) FROM dbo.Internship WHERE Gender='F' AND YEAR(DOB)=1999) ORDER BY Name;

-- Q48. Lowest female salary
SELECT * FROM dbo.Internship WHERE Gender='F' AND Salary=(SELECT MIN(Salary) FROM dbo.Internship WHERE Gender='F') ORDER BY Name;

-- Q49. Total discount on books
-- Both per-title sum and quantity-weighted total provided.
SELECT ROUND(SUM(Price*Discount),2) AS One_Copy_Each_Discount, ROUND(SUM(Units*Price*Discount),2) AS All_Units_Discount FROM dbo.Books;

-- Q50. Salary ascending
SELECT * FROM dbo.Internship ORDER BY Salary, Name;

-- Q51. Male student count
SELECT COUNT(*) AS Male_Count FROM dbo.Internship WHERE Gender='M';

-- Q52. Female student count
SELECT COUNT(*) AS Female_Count FROM dbo.Internship WHERE Gender='F';

