# Total Employees
SELECT COUNT(*) AS Total_Employees
FROM employee_attrition;



# Total Employees Left
SELECT COUNT(*) AS Employees_Left
FROM employee_attrition
WHERE Attrition = 'Yes';


# Attrition Rate
SELECT
ROUND(
    (SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0) / COUNT(*), 2
) AS Attrition_Rate_Percentage
FROM employee_attrition;


# Attrition by Department
SELECT Department, 
       COUNT(*) AS Total_Employees,
       SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
       ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)*100.0 / COUNT(*), 2) AS Attrition_Rate
FROM employee_attrition
GROUP BY Department
ORDER BY Attrition_Rate DESC;


# Attrition by Age Group
SELECT 
    CASE 
        WHEN Age BETWEEN 18 AND 25 THEN '18-25'
        WHEN Age BETWEEN 26 AND 35 THEN '26-35'
        WHEN Age BETWEEN 36 AND 45 THEN '36-45'
        WHEN Age BETWEEN 46 AND 55 THEN '46-55'
        ELSE '55+' 
    END AS Age_Group,
    COUNT(*) AS Total,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Left_Emp,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)*100.0 / COUNT(*), 2) AS Attrition_Rate
FROM employee_attrition
GROUP BY 
    CASE 
        WHEN Age BETWEEN 18 AND 25 THEN '18-25'
        WHEN Age BETWEEN 26 AND 35 THEN '26-35'
        WHEN Age BETWEEN 36 AND 45 THEN '36-45'
        WHEN Age BETWEEN 46 AND 55 THEN '46-55'
        ELSE '55+' 
    END
ORDER BY Attrition_Rate DESC;


#  Attrition by Salary Range
SELECT 
    CASE 
        WHEN MonthlyIncome < 3000 THEN 'Below 3K'
        WHEN MonthlyIncome BETWEEN 3000 AND 5000 THEN '3K - 5K'
        WHEN MonthlyIncome BETWEEN 5001 AND 10000 THEN '5K - 10K'
        ELSE 'Above 10K' 
    END AS Salary_Band,
    COUNT(*) AS Total,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Left_Emp,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)*100.0 / COUNT(*), 2) AS Attrition_Rate
FROM employee_attrition
GROUP BY 
    CASE 
        WHEN MonthlyIncome < 3000 THEN 'Below 3K'
        WHEN MonthlyIncome BETWEEN 3000 AND 5000 THEN '3K - 5K'
        WHEN MonthlyIncome BETWEEN 5001 AND 10000 THEN '5K - 10K'
        ELSE 'Above 10K' 
    END
ORDER BY Attrition_Rate DESC;


# Average Age, Income, and Years at Company
SELECT 
    ROUND(AVG(Age), 2) AS Avg_Age,
    ROUND(AVG(MonthlyIncome), 2) AS Avg_Income,
    ROUND(AVG(YearsAtCompany), 2) AS Avg_Years_At_Company
FROM employee_attrition;
