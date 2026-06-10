CREATE DATABASE hr_analytics

USE hr_analytics;
GO

EXEC sp_rename '[dbo].[''WA_Fn-UseC_-HR-Employee-Attriti$'']', 'employee_details';
GO

SELECT *
from dbo.employee_details

SELECT COUNT(*) as Total_rows
From dbo.employee_details

-- This lists all columns, their data types, and order
SELECT 
    ORDINAL_POSITION AS column_id,
    COLUMN_NAME AS column_name,
    DATA_TYPE AS data_type,
    IS_NULLABLE AS is_nullable
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'employee_details'
ORDER BY ORDINAL_POSITION;

-- Quick count of total columns
SELECT COUNT(*) AS total_columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'employee_details';


-- Missing Values

SELECT 
    SUM(CASE WHEN EmployeeNumber IS NULL THEN 1 ELSE 0 END) AS missing_employee_id,
    SUM(CASE WHEN Age IS NULL THEN 1 ELSE 0 END) AS missing_age,
    SUM(CASE WHEN Department IS NULL THEN 1 ELSE 0 END) AS missing_department,
    SUM(CASE WHEN MonthlyIncome IS NULL THEN 1 ELSE 0 END) AS missing_income
FROM employee_details;

-- Methode 2

DECLARE @sql NVARCHAR(MAX) = 'SELECT ';

SELECT @sql = @sql + 'SUM(CASE WHEN [' + COLUMN_NAME + '] IS NULL THEN 1 ELSE 0 END) AS [Missing_' + COLUMN_NAME + '], '
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'employee_details';

-- Remove the trailing comma and space, then add the FROM clause
SET @sql = SUBSTRING(@sql, 1, LEN(@sql) - 1) + ' FROM employee_details;';

-- Execute the generated query
EXEC sp_executesql @sql;


-- Duplicate Rows

SELECT 
    EmployeeNumber, 
    COUNT(*) AS row_occurrence_count
FROM employee_details
GROUP BY EmployeeNumber
HAVING COUNT(*) > 1;

-- Attrition Distribution

SELECT 
    Attrition,
    COUNT(Attrition) as Total_Attrition
from dbo.employee_details
group by Attrition

-- Departments

SELECT Distinct
    Department
from dbo.employee_details

-- Job Roles

SELECT 
    JobRole
from dbo.employee_details
group by JobRole

-- Statistics

SELECT 
    MIN(Age) as Min_Age,
    Max(Age) as Max_Age,
    AVG(Age) as Average_age
from dbo.employee_details

SELECT 
    MIN(MonthlyIncome) as Min_MonthlyIncome,
    MAX(MonthlyIncome) as Max_MonthlyIncome,
    AVG(MonthlyIncome) as Average_MonthlyIncome
from dbo.employee_details 

-- Question 1
-- What is the Attrition Rate?

SELECT 
    -- Total Employees before anyone left
     COUNT(*) as Total_Employees,

    -- Total number of Employee who left
     SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) as Employees_Left,

    -- Attrition Percentage
     ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1.0 ELSE 0.0 END) / COUNT(*) * 100, 2
     ) as Attrition_Rate
FROM dbo.employee_details

-- Question 2
-- Which departments have the highest attrition rate?

SELECT 
     Department,
     COUNT(*) as Total_Employees,
     SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) as Employees_Left,
     ROUND (
     SUM (CASE WHEN Attrition = 'Yes' THEN 1.0 ELSE 0.0 END) / COUNT(*) * 100, 2
     ) as Attrition_Rate
FROM dbo.employee_details
group by Department
ORDER BY Attrition_Rate DESC


-- Question 3
-- Does Overtime increase Attrition?

SELECT 
    OverTime,
    COUNT(*) as Total_Employees,
     SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) as Employees_Left,
     ROUND (
     SUM (CASE WHEN Attrition = 'Yes' THEN 1.0 ELSE 0.0 END) / COUNT(*) * 100, 2
     ) as Attrition_Rate
FROM dbo.employee_details
group by OverTime

-- Employees working overtime are significantly more likely to leave the company.

-- Question 4
-- Which Job Roles have the highest Attrition?

SELECT
    JobRole,
    COUNT(*) as Total_Employees,
    SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) as Employees_Left,
    ROUND(
        SUM(CASE WHEN Attrition='Yes' THEN 1.0 ELSE 0.0 END)
        / COUNT(*) * 100, 2
    ) as Attrition_Rate
FROM employee_details
GROUP BY JobRole
ORDER BY Attrition_Rate DESC;

-- Question 5
-- Does Salary affect Attrition?

SELECT 
    Attrition,
    COUNT(*) as Total_Employees,
    AVG(MonthlyIncome) as avg_income
FROM dbo.employee_details
GROUP BY Attrition;

SELECT 
    CASE 
        WHEN MonthlyIncome < 5000 THEN 'Low Income'
        WHEN MonthlyIncome >= 5000 AND MonthlyIncome <= 10000 THEN 'Medium Income'
        ELSE 'High Income'
    END AS Income_Bracket,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) as Employees_Left,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1.0 ELSE 0.0 END) / COUNT(*) * 100, 2) AS Attrition_Rate_Percentage
FROM dbo.employee_details
GROUP BY 
    CASE 
        WHEN MonthlyIncome < 5000 THEN 'Low Income'
        WHEN MonthlyIncome >= 5000 AND MonthlyIncome <= 10000 THEN 'Medium Income'
        ELSE 'High Income'
    END
ORDER BY MIN(MonthlyIncome); -- Orders them logically from Low to High


-- Question 6
-- Does Work-Life Balance affect Attrition?

SELECT 
    WorkLifeBalance,
    COUNT(*) as Total_Employees,
    SUM( CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) as Epmloyee_Left,
    ROUND (
        SUM(CASE WHEN Attrition = 'Yes' THEN 1.0 ELSE 0.0 END) /count(*) * 100, 2
    ) as Attrition_Rate
FROM dbo.employee_details
group by WorkLifeBalance
ORDER BY Attrition_Rate DESC

--Employees with the lowest work-life balance (score = 1) exhibit the highest attrition rate at 31.25%, 
--which is more than double the attrition rate of employees with a score of 3.

-- Question 7
-- Does Job Satisfaction affect Attrition?

SELECT 
    JobSatisfaction,
    ROUND (
        SUM(CASE WHEN Attrition = 'Yes' THEN 1.0 ELSE 0.0 END) /count(*) * 100, 2
    ) as Attrition_Rate
FROM dbo.employee_details
group by JobSatisfaction
ORDER BY Attrition_Rate DESC

-- Question 8
-- Attrition by Age Group

SELECT 
    CASE 
        WHEN Age < 30 THEN 'Under 30'
        WHEN Age >= 30 AND Age <= 39 THEN '30-39'
        WHEN Age >= 40 AND Age <= 49 THEN '40-49'
        ELSE '50 and Over'
    END AS Age_Group,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employee_Left,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1.0 ELSE 0.0 END) / COUNT(*) * 100, 2) AS Attrition_Rate
FROM dbo.employee_details
GROUP BY 
    CASE 
        WHEN Age < 30 THEN 'Under 30'
        WHEN Age >= 30 AND Age <= 39 THEN '30-39'
        WHEN Age >= 40 AND Age <= 49 THEN '40-49'
        ELSE '50 and Over'
    END
ORDER BY Attrition_Rate DESC

-- Question 9
-- Attrition by Years at Company

SELECT 
    CASE 
        WHEN YearsAtCompany >= 0 And YearsAtCompany <= 2 THEN '0-2 years'
        WHEN YearsAtCompany >= 3 AND YearsAtCompany <= 5 THEN '3-5 years'
        WHEN YearsAtCompany >= 6 AND YearsAtCompany <= 10 THEN '6-10 years'
        ELSE '+10 years'
    END AS Years_At_Company,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employee_Left,
   
    ROUND (
        SUM(CASE WHEN Attrition = 'Yes' THEN 1.0 ELSE 0.0 END) /count(*) * 100, 2
    ) as Attrition_Rate
FROM dbo.employee_details
group by CASE 
        WHEN YearsAtCompany >= 0 And YearsAtCompany <= 2 THEN '0-2 years'
        WHEN YearsAtCompany >= 3 AND YearsAtCompany <= 5 THEN '3-5 years'
        WHEN YearsAtCompany >= 6 AND YearsAtCompany <= 10 THEN '6-10 years'
        ELSE '+10 years'
    END 
ORDER BY Attrition_Rate DESC