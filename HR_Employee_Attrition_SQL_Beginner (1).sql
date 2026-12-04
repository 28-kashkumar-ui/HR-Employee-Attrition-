-- HR EMPLOYEE ATTRITION ANALYSIS - BEGINNER SQLITE SCRIPT
-- Dataset: 1,470 employee records
--
-- STEP 1: Import your CSV file into SQLite using the table name HR_Raw.
-- In DB Browser for SQLite:
--   File > Open Database (or create a new database)
--   File > Import > Table from CSV file
--   Select HR_Employee_Attrition_Cleaned.xlsx (1)(1).csv
--   Tick "Column names in first line"
--   Set the table name to HR_Raw and click OK.
-- Then run this script from the beginning.
--
-- Note: The CSV has two empty columns named Unnamed: 35 and Unnamed: 36.
-- We exclude those, along with EmployeeCount, Over18 and StandardHours.

-- STEP 2: Create a clean table
DROP TABLE IF EXISTS HR_Employees;

CREATE TABLE HR_Employees (
    "Age" INTEGER,
    "Attrition" TEXT,
    "BusinessTravel" TEXT,
    "DailyRate" INTEGER,
    "Department" TEXT,
    "DistanceFromHome" INTEGER,
    "Education" INTEGER,
    "EducationField" TEXT,
    "EmployeeNumber" INTEGER,
    "EnvironmentSatisfaction" INTEGER,
    "Gender" TEXT,
    "HourlyRate" INTEGER,
    "JobInvolvement" INTEGER,
    "JobLevel" INTEGER,
    "JobRole" TEXT,
    "JobSatisfaction" INTEGER,
    "MaritalStatus" TEXT,
    "MonthlyIncome" INTEGER,
    "MonthlyRate" INTEGER,
    "NumCompaniesWorked" INTEGER,
    "OverTime" TEXT,
    "PercentSalaryHike" INTEGER,
    "PerformanceRating" INTEGER,
    "RelationshipSatisfaction" INTEGER,
    "StockOptionLevel" INTEGER,
    "TotalWorkingYears" INTEGER,
    "TrainingTimesLastYear" INTEGER,
    "WorkLifeBalance" INTEGER,
    "YearsAtCompany" INTEGER,
    "YearsInCurrentRole" INTEGER,
    "YearsSinceLastPromotion" INTEGER,
    "YearsWithCurrManager" INTEGER
);

INSERT INTO HR_Employees (
    "Age", "Attrition", "BusinessTravel", "DailyRate", "Department", "DistanceFromHome", "Education", "EducationField", "EmployeeNumber", "EnvironmentSatisfaction", "Gender", "HourlyRate", "JobInvolvement", "JobLevel", "JobRole", "JobSatisfaction", "MaritalStatus", "MonthlyIncome", "MonthlyRate", "NumCompaniesWorked", "OverTime", "PercentSalaryHike", "PerformanceRating", "RelationshipSatisfaction", "StockOptionLevel", "TotalWorkingYears", "TrainingTimesLastYear", "WorkLifeBalance", "YearsAtCompany", "YearsInCurrentRole", "YearsSinceLastPromotion", "YearsWithCurrManager"
)
SELECT
    CAST("Age" AS INTEGER),
    "Attrition",
    "BusinessTravel",
    CAST("DailyRate" AS INTEGER),
    "Department",
    CAST("DistanceFromHome" AS INTEGER),
    CAST("Education" AS INTEGER),
    "EducationField",
    CAST("EmployeeNumber" AS INTEGER),
    CAST("EnvironmentSatisfaction" AS INTEGER),
    "Gender",
    CAST("HourlyRate" AS INTEGER),
    CAST("JobInvolvement" AS INTEGER),
    CAST("JobLevel" AS INTEGER),
    "JobRole",
    CAST("JobSatisfaction" AS INTEGER),
    "MaritalStatus",
    CAST("MonthlyIncome" AS INTEGER),
    CAST("MonthlyRate" AS INTEGER),
    CAST("NumCompaniesWorked" AS INTEGER),
    "OverTime",
    CAST("PercentSalaryHike" AS INTEGER),
    CAST("PerformanceRating" AS INTEGER),
    CAST("RelationshipSatisfaction" AS INTEGER),
    CAST("StockOptionLevel" AS INTEGER),
    CAST("TotalWorkingYears" AS INTEGER),
    CAST("TrainingTimesLastYear" AS INTEGER),
    CAST("WorkLifeBalance" AS INTEGER),
    CAST("YearsAtCompany" AS INTEGER),
    CAST("YearsInCurrentRole" AS INTEGER),
    CAST("YearsSinceLastPromotion" AS INTEGER),
    CAST("YearsWithCurrManager" AS INTEGER)
FROM HR_Raw;

-- STEP 3: Check whether data was imported correctly
SELECT COUNT(*) AS Total_Employees
FROM HR_Employees;

SELECT *
FROM HR_Employees
LIMIT 10;

-- STEP 4: Basic employee details
SELECT
    EmployeeNumber,
    Age,
    Gender,
    Department,
    JobRole,
    MonthlyIncome
FROM HR_Employees
LIMIT 10;

-- STEP 5: How many employees are leaving and staying?
SELECT
    Attrition,
    COUNT(*) AS Employee_Count
FROM HR_Employees
GROUP BY Attrition;

-- STEP 6: Calculate overall attrition percentage
SELECT
    ROUND(
        100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS Attrition_Percentage
FROM HR_Employees;

-- STEP 7: Which department has the highest number of employees?
SELECT
    Department,
    COUNT(*) AS Total_Employees
FROM HR_Employees
GROUP BY Department
ORDER BY Total_Employees DESC;

-- STEP 8: Attrition by department
SELECT
    Department,
    Attrition,
    COUNT(*) AS Employee_Count
FROM HR_Employees
GROUP BY Department, Attrition
ORDER BY Department, Attrition;

-- STEP 9: Attrition percentage in each department
SELECT
    Department,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(
        100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS Attrition_Percentage
FROM HR_Employees
GROUP BY Department
ORDER BY Attrition_Percentage DESC;

-- STEP 10: Does overtime relate to employee attrition?
SELECT
    OverTime,
    Attrition,
    COUNT(*) AS Employee_Count
FROM HR_Employees
GROUP BY OverTime, Attrition
ORDER BY OverTime, Attrition;

-- STEP 11: Attrition percentage for employees with and without overtime
SELECT
    OverTime,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(
        100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS Attrition_Percentage
FROM HR_Employees
GROUP BY OverTime;

-- STEP 12: Average monthly income by department
SELECT
    Department,
    ROUND(AVG(MonthlyIncome), 2) AS Average_Monthly_Income
FROM HR_Employees
GROUP BY Department
ORDER BY Average_Monthly_Income DESC;

-- STEP 13: Does work experience relate to monthly income?
SELECT
    TotalWorkingYears,
    ROUND(AVG(MonthlyIncome), 2) AS Average_Monthly_Income
FROM HR_Employees
GROUP BY TotalWorkingYears
ORDER BY TotalWorkingYears;

-- STEP 14: Average salary by job level
SELECT
    JobLevel,
    ROUND(AVG(MonthlyIncome), 2) AS Average_Monthly_Income
FROM HR_Employees
GROUP BY JobLevel
ORDER BY JobLevel;

-- STEP 15: Average job satisfaction by attrition
SELECT
    Attrition,
    ROUND(AVG(JobSatisfaction), 2) AS Average_Job_Satisfaction
FROM HR_Employees
GROUP BY Attrition;

-- STEP 16: Average work-life balance by attrition
SELECT
    Attrition,
    ROUND(AVG(WorkLifeBalance), 2) AS Average_WorkLife_Balance
FROM HR_Employees
GROUP BY Attrition;

-- STEP 17: Which job roles have the most employees leaving?
SELECT
    JobRole,
    COUNT(*) AS Employees_Left
FROM HR_Employees
WHERE Attrition = 'Yes'
GROUP BY JobRole
ORDER BY Employees_Left DESC;

-- STEP 18: Attrition by age group
SELECT
    CASE
        WHEN Age < 25 THEN 'Below 25'
        WHEN Age BETWEEN 25 AND 34 THEN '25-34'
        WHEN Age BETWEEN 35 AND 44 THEN '35-44'
        WHEN Age BETWEEN 45 AND 54 THEN '45-54'
        ELSE '55 and above'
    END AS Age_Group,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left
FROM HR_Employees
GROUP BY Age_Group
ORDER BY Age_Group;

-- STEP 19: Employees who have worked at the company for less than 2 years
SELECT
    EmployeeNumber,
    Age,
    Department,
    JobRole,
    YearsAtCompany,
    Attrition
FROM HR_Employees
WHERE YearsAtCompany < 2
ORDER BY YearsAtCompany;

-- STEP 20: Employees with low job satisfaction who left
SELECT
    EmployeeNumber,
    Department,
    JobRole,
    JobSatisfaction,
    MonthlyIncome
FROM HR_Employees
WHERE Attrition = 'Yes'
  AND JobSatisfaction <= 2
ORDER BY JobSatisfaction;

-- STEP 21: Compare satisfaction measures by attrition
SELECT
    Attrition,
    ROUND(AVG(JobSatisfaction), 2) AS Avg_Job_Satisfaction,
    ROUND(AVG(EnvironmentSatisfaction), 2) AS Avg_Environment_Satisfaction,
    ROUND(AVG(RelationshipSatisfaction), 2) AS Avg_Relationship_Satisfaction,
    ROUND(AVG(WorkLifeBalance), 2) AS Avg_WorkLife_Balance
FROM HR_Employees
GROUP BY Attrition;

-- STEP 22: Find the top 10 highest-paid employees
SELECT
    EmployeeNumber,
    Department,
    JobRole,
    JobLevel,
    MonthlyIncome
FROM HR_Employees
ORDER BY MonthlyIncome DESC
LIMIT 10;

-- STEP 23: Find employees earning below the overall average salary
SELECT
    EmployeeNumber,
    Department,
    JobRole,
    MonthlyIncome
FROM HR_Employees
WHERE MonthlyIncome < (
    SELECT AVG(MonthlyIncome)
    FROM HR_Employees
)
ORDER BY MonthlyIncome;

-- STEP 24: Summary of attrition by marital status
SELECT
    MaritalStatus,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left
FROM HR_Employees
GROUP BY MaritalStatus
ORDER BY Employees_Left DESC;

-- STEP 25: Final summary - attrition by department and overtime
SELECT
    Department,
    OverTime,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left
FROM HR_Employees
GROUP BY Department, OverTime
ORDER BY Department, OverTime;
