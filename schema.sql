-- Database Schema: Departments and Projects
-- Demonstrates a one-to-many relationship via DeptID foreign key

CREATE DATABASE Oracle;
USE Oracle;

CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(100),
    Location VARCHAR(100)
);

INSERT INTO Departments VALUES
(101, 'IT', 'Indore'),
(102, 'HR', 'Bhopal'),
(103, 'Finance', 'Delhi'),
(104, 'Sales', 'Mumbai'),
(105, 'Marketing', 'Pune'),
(107, 'Legal', 'Chennai'),
(108, 'Admin', 'Hyderabad'),
(109, 'Support', 'Jaipur');

CREATE TABLE Projects (
    ProjectID INT PRIMARY KEY,
    ProjectName VARCHAR(100),
    DeptID INT,
    Budget DECIMAL(12,2),
    StartDate DATE
);

INSERT INTO Projects VALUES
(201, 'AI System', 101, 1000000, '2026-02-01'),
(202, 'HR Portal', 102, 500000, '2026-02-20'),
(203, 'Audit Tool', 103, 300000, '2026-03-01'),
(204, 'Sales App', 104, 700000, '2026-03-10'),
(205, 'Marketing Campaign', 105, 400000, '2026-03-05'),
(206, 'Recruitment System', 102, 350000, '2026-03-07'),
(207, 'Finance Dashboard', 103, 450000, '2026-03-09'),
(208, 'IT Security', 101, 900000, '2026-03-11'),
(209, 'CRM Tool', 104, 650000, '2026-03-12'),
(210, 'Support System', 110, 300000, '2026-03-15'),
(211, 'Admin Panel', 108, 200000, '2026-03-18'),
(212, 'Legal Case System', 107, 500000, '2026-03-20');
