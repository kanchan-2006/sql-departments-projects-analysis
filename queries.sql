-- ===============================================
-- SQL Practice Queries: Departments & Projects
-- ===============================================

-- Query 1: Find departments with zero projects assigned (LEFT JOIN + IS NULL)
SELECT Departments.DeptName, Departments.Location
FROM Departments
LEFT JOIN Projects ON Departments.DeptID = Projects.DeptID
WHERE Projects.DeptID IS NULL;
-- Result: Found "Support" department with no assigned projects


-- Query 2: Find orphan projects - DeptID that doesn't exist in Departments
SELECT Projects.ProjectID, Projects.ProjectName, Projects.DeptID
FROM Projects
LEFT JOIN Departments ON Projects.DeptID = Departments.DeptID
WHERE Departments.DeptID IS NULL;
-- Result: ProjectID 210 references DeptID 110, which doesn't exist


-- Query 3: Total budget per department (INNER JOIN + GROUP BY + SUM)
SELECT Departments.DeptName, SUM(Projects.Budget) AS Total_Budget
FROM Departments
INNER JOIN Projects ON Departments.DeptID = Projects.DeptID
GROUP BY Departments.DeptName;


-- Query 4: Project count per department, including departments with 0 projects
SELECT Departments.DeptName, COUNT(Projects.ProjectID) AS Project_Count
FROM Departments
LEFT JOIN Projects ON Departments.DeptID = Projects.DeptID
GROUP BY Departments.DeptName;


-- Query 5: Departments located in Indore or Mumbai, with their projects
SELECT Departments.DeptName, Projects.ProjectName, Projects.Budget
FROM Departments
INNER JOIN Projects ON Departments.DeptID = Projects.DeptID
WHERE Departments.Location IN ('Indore', 'Mumbai');


-- Query 6: Projects started after March 5, 2026
SELECT Departments.DeptName, Projects.ProjectName
FROM Departments
INNER JOIN Projects ON Departments.DeptID = Projects.DeptID
WHERE Projects.StartDate > '2026-03-05';


-- Query 7: Department names starting with 'S' (LEFT JOIN, includes zero-project departments)
SELECT Departments.DeptName, Projects.ProjectName, Departments.Location
FROM Departments
LEFT JOIN Projects ON Departments.DeptID = Projects.DeptID
WHERE Departments.DeptName LIKE 'S%';


-- Query 8: Project with the highest budget (subquery with MAX)
SELECT Departments.DeptName, Projects.ProjectName, Projects.Budget
FROM Departments
INNER JOIN Projects ON Departments.DeptID = Projects.DeptID
WHERE Projects.Budget = (SELECT MAX(Budget) FROM Projects);


-- Query 9: FULL JOIN simulation - all unmatched rows from both tables
SELECT Departments.DeptName, Projects.ProjectName, Projects.Budget
FROM Departments
LEFT JOIN Projects ON Departments.DeptID = Projects.DeptID
WHERE Projects.DeptID IS NULL

UNION

SELECT Departments.DeptName, Projects.ProjectName, Projects.Budget
FROM Departments
RIGHT JOIN Projects ON Departments.DeptID = Projects.DeptID
WHERE Departments.DeptID IS NULL;
