# Student database analysis in SQL Server

**Shubansh Gaurav · Edufyi Tech Solutions**  
52 exercises across three related tables, with a separate check for missing or duplicated matches.

[Read the SQL](03_All_52_Questions.sql) · [Download the results](SQL_Results.html) · [Review the join checks](04_Join_Checks.sql)

## Which month had the most internship starts?

September and October each had three starts. Selecting a single top row would hide the tie. The query counts starts per calendar month across all years and returns every month at the maximum.

```sql
WITH Counts AS (
    SELECT MONTH(Joining_Date) AS Month_Number, COUNT(*) AS Student_Count
    FROM dbo.Internship
    GROUP BY MONTH(Joining_Date)
)
SELECT *
FROM Counts
WHERE Student_Count = (SELECT MAX(Student_Count) FROM Counts)
ORDER BY Month_Number;
```

## What the tables represent

| Table | Rows | Analysis |
| --- | ---: | --- |
| [Students](Students.csv) | 15 | Enrolment, college fees and branches |
| [Books](Books.csv) | 15 | Listed prices, discounts and units sold |
| [Internship](Internship.csv) | 15 | Start dates, salary ranks and elapsed time |

The public version uses fictional student identifiers and synthetic demographic, educational and employment records. The book examples come from the exercise. The original SQL column named `Name` contains a stable code such as `Student_01` in each table. The primary key and two foreign keys enforce the one-to-one relationships in this exercise.

## Run the project

1. In SQL Server Management Studio, use a test instance with database creation privileges. Run [01_Create_and_Load.sql](01_Create_and_Load.sql) to create the demo tables and insert the sample data. The script stops if the demo tables already exist.
2. Run [03_All_52_Questions.sql](03_All_52_Questions.sql) as a single batch so the reference date stays in scope.
3. Run [04_Join_Checks.sql](04_Join_Checks.sql). Expect 15 complete matches and zero unmatched students.

[02_Alternative_CSV_Import.sql](02_Alternative_CSV_Import.sql) is optional for SQL Server 2017 or later. To use it, create only the schema from step 1, commit the transaction before the inserts, and update the CSV paths to a directory the SQL Server service can read. Use only one loading method.

## Reading the results

Open the downloaded HTML file in a browser to browse all 52 prompts. The public results were regenerated with SQLite equivalents of the SQL Server queries, including date calculations as of 15 December 2026. SQL Server execution remains unverified. Branch counts measure enrolment because the exercise does not include course completion status.
