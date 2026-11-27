CREATE DATABASE hr_analytics;

USE hr_analytics;

SELECT * FROM hr_employee_data LIMIT 10;

DESCRIBE hr_employee_data;

SELECT COUNT(*) AS total_employees
FROM hr_employee_data;

SELECT 
	SUM(CASE WHEN Age IS NULL THEN 1 ELSE 0 END) AS missing_age,
    SUM(CASE WHEN Department IS NULL THEN 1 ELSE 0 END) AS missing_Department,
	SUM(CASE WHEN Attrition IS NULL THEN 1 ELSE 0 END) AS missing_Attrition
    FROM hr_employee_data;

SELECT 
	Attrition, 
    COUNT(*) AS employee_count
FROM hr_employee_data
GROUP BY Attrition;

SELECT 
	COUNT(*) AS total_employees,
	SUM(CASE WHEN Attrition = 'YES' THEN 1 ELSE 0 END) AS employees_LEFT,
    ROUND(SUM(CASE WHEN Attrition = 'YES' THEN 1 ELSE 0 END)* 100 / COUNT(*), 2)
    AS Attrition_rate FROM hr_employee_data;

SELECT 
	Department,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'YES' THEN 1 ELSE 0 END) AS employee_left,
    ROUND(SUM(CASE WHEN Attrition = 'YES' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate
    FROM hr_employee_data
    GROUP BY Department
    ORDER BY attrition_rate DESC;
    
SELECT 
   CASE 
	WHEN Age BETWEEN 18 AND 29 THEN '18-29'
	WHEN Age BETWEEN 30 AND 39 THEN '30-39'
	WHEN Age BETWEEN 40 AND 49 THEN '40-49'
	WHEN Age BETWEEN 50 AND 59 THEN '50-59'
    ELSE '60+'
    END AS Age_group,
    COUNT(*) AS Total_employees,
    SUM(CASE WHEN Attrition = 'YES' THEN 1 ELSE 0 END) AS employee_left,
	ROUND(SUM(CASE WHEN Attrition = 'YES' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate
    FROM hr_employee_data
    GROUP BY Age_group
    ORDER BY attrition_rate DESC;
    
SELECT 
	Gender,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'YES' THEN 1 ELSE 0 END) AS employee_left,
    ROUND(SUM(CASE WHEN Attrition = 'YES' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate
    FROM hr_employee_data
    GROUP BY Gender
    ORDER BY attrition_rate DESC;

SELECT 
	JobRole,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'YES' THEN 1 ELSE 0 END) AS employee_left,
    ROUND(SUM(CASE WHEN Attrition = 'YES' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate
    FROM hr_employee_data
    GROUP BY JobRole
    ORDER BY attrition_rate DESC;

SELECT 
	CASE 
	WHEN MonthlyIncome BETWEEN 3000 AND 4900 THEN '3000-5000'
	WHEN MonthlyIncome BETWEEN 5000 AND 9999 THEN '5000-10000'
	WHEN MonthlyIncome BETWEEN 10000 AND 11999 THEN '10000-11999'
	WHEN MonthlyIncome BETWEEN 12000 AND 14999 THEN '12000-14999'
    ELSE '15000+'
    END AS Salary_range,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'YES' THEN 1 ELSE 0 END) AS employee_left,
    ROUND(SUM(CASE WHEN Attrition = 'YES' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate
    FROM hr_employee_data
    GROUP BY Salary_range
    ORDER BY attrition_rate DESC;

SELECT 
	JobSatisfaction,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'YES' THEN 1 ELSE 0 END) AS employee_left,
    ROUND(SUM(CASE WHEN Attrition = 'YES' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate
    FROM hr_employee_data
    GROUP BY JobSatisfaction
    ORDER BY attrition_rate DESC;

SELECT 
	CASE 
	WHEN YearsAtCompany BETWEEN 1 AND 10 THEN '1-10'
	WHEN YearsAtCompany BETWEEN 10 AND 20 THEN '11-20'
	WHEN YearsAtCompany BETWEEN 20 AND 30 THEN '21-30'
	WHEN YearsAtCompany BETWEEN 30 AND 40 THEN '31-40'
	WHEN YearsAtCompany BETWEEN 40 AND 50 THEN '41-50'
	WHEN YearsAtCompany BETWEEN 50 AND 60 THEN '51-60'
    ELSE '60+'
    END AS YearssAtCompany,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'YES' THEN 1 ELSE 0 END) AS employee_left,
    ROUND(SUM(CASE WHEN Attrition = 'YES' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate
    FROM hr_employee_data
    GROUP BY YearssAtCompany
    ORDER BY attrition_rate DESC;
    
SELECT 
	OverTime,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'YES' THEN 1 ELSE 0 END) AS employee_left,
    ROUND(SUM(CASE WHEN Attrition = 'YES' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate
    FROM hr_employee_data
    GROUP BY OverTime
    ORDER BY attrition_rate DESC;
    
SELECT 
	WorkLifeBalance,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'YES' THEN 1 ELSE 0 END) AS employee_left,
    ROUND(SUM(CASE WHEN Attrition = 'YES' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate
    FROM hr_employee_data
    GROUP BY WorkLifeBalance
    ORDER BY attrition_rate DESC;
    
SELECT 
	BusinessTravel,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'YES' THEN 1 ELSE 0 END) AS employee_left,
    ROUND(SUM(CASE WHEN Attrition = 'YES' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate
    FROM hr_employee_data
    GROUP BY BusinessTravel
    ORDER BY attrition_rate DESC;

Select
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    SUM(CASE WHEN Attrition = 'No' THEN 1 ELSE 0 END) AS Active_Employees,
	ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)* 100.0 / COUNT(*), 2) AS Attrition_Rate,
    ROUND(AVG(Age), 1) AS Average_Age,
	ROUND(AVG(MonthlyIncome), 2) AS Average_Monthly_Income,
	 ROUND(AVG(YearsAtCompany), 1) AS Average_Years_At_Company
FROM hr_employee_data;