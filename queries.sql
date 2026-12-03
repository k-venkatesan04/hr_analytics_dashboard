-- HR Analytics: SQL analysis queries
USE hr_analytics;

-- 1. Overall attrition rate
SELECT COUNT(*) AS total_employees,
       SUM(AttritionFlag) AS employees_left,
       ROUND(AVG(AttritionFlag) * 100, 1) AS attrition_pct
FROM employees;

-- 2. Attrition by department
SELECT Department,
       COUNT(*) AS total,
       SUM(AttritionFlag) AS left_count,
       ROUND(AVG(AttritionFlag) * 100, 1) AS attrition_pct
FROM employees
GROUP BY Department
ORDER BY attrition_pct DESC;

-- 3. Attrition by overtime
SELECT OverTime,
       COUNT(*) AS total,
       ROUND(AVG(AttritionFlag) * 100, 1) AS attrition_pct
FROM employees
GROUP BY OverTime;

-- 4. Average income and attrition by job role
SELECT JobRole,
       ROUND(AVG(MonthlyIncome), 0) AS avg_income,
       ROUND(AVG(AttritionFlag) * 100, 1) AS attrition_pct
FROM employees
GROUP BY JobRole
ORDER BY avg_income DESC;

-- 5. Attrition by age group
SELECT AgeGroup,
       COUNT(*) AS total,
       ROUND(AVG(AttritionFlag) * 100, 1) AS attrition_pct
FROM employees
GROUP BY AgeGroup
ORDER BY AgeGroup;
