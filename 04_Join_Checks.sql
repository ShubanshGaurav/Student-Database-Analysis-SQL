USE EdufyiStudentDemo;
GO
-- Expect 15 matches. Unique keys prevent multiplication of rows.
SELECT COUNT(*) AS Matched_Records
FROM dbo.Students AS s
INNER JOIN dbo.Books AS b ON b.Name = s.Name
INNER JOIN dbo.Internship AS i ON i.Name = s.Name;

-- Expect zero rows. Show any students missing a corresponding detail record.
SELECT s.Name, s.Branch
FROM dbo.Students AS s
LEFT JOIN dbo.Books AS b ON b.Name = s.Name
LEFT JOIN dbo.Internship AS i ON i.Name = s.Name
WHERE b.Name IS NULL OR i.Name IS NULL;
