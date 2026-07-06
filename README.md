# sql-departments-projects-analysis

A SQL project demonstrating JOIN operations to detect data quality issues 
between two related tables, using MySQL.

## Overview
This project uses two related tables — `Departments` and `Projects` — 
connected via a foreign key (`DeptID`) to practice and demonstrate:
- JOIN operations (INNER, LEFT, RIGHT, FULL simulation, SELF, CROSS)
- Data integrity auditing (finding orphan records and unmatched data)
- Aggregation (SUM, COUNT, GROUP BY)
- Subqueries and filtering

## Key Findings
- **Found 1 department ("Support")** with zero projects assigned — 
  flagged for resource allocation review
- **Found 1 orphan project record** (ProjectID 210) referencing a 
  DeptID (110) that doesn't exist in the Departments table — a broken 
  foreign key that would cause reporting errors if it reached a live dashboard

## Tools Used
MySQL, SQL (JOINs, GROUP BY, subqueries, NULL handling, window functions)

## Files
- `schema.sql` — table creation and sample data (Departments + Projects)
- `queries.sql` — all analysis queries with comments explaining each one

## Skills Demonstrated
- Writing and interpreting all major JOIN types
- Detecting data quality issues using LEFT JOIN + IS NULL pattern
- Aggregating data across joined tables
- Clean, commented, readable SQL code
