USE project10;

SELECT COUNT(*)
FROM cleaned_hr_attrition;

SELECT COUNT(*)
FROM cleaned_hr_attrition
WHERE Attrition = 'Yes';

SELECT EmployeeNumber, Department, MonthlyIncome,
       YearsAtCompany, Attrition
FROM cleaned_hr_attrition
LIMIT 10 OFFSET 20;

SELECT Department, COUNT(*)
FROM cleaned_hr_attrition
WHERE Attrition = 'Yes'
GROUP BY Department;

SELECT Tenure_Band, COUNT(*)
FROM cleaned_hr_attrition
WHERE Attrition = 'Yes'
GROUP BY Tenure_Band;

SELECT Salary_Band, COUNT(*)
FROM cleaned_hr_attrition
WHERE Attrition = 'Yes'
GROUP BY Salary_Band;