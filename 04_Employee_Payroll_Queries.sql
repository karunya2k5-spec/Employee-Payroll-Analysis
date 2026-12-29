CREATE DATABASE employee_payroll_db;
USE employee_payroll_db;
SELECT * FROM employees;
SELECT * FROM payroll;
SELECT * FROM attendance;
SELECT COUNT(*) FROM employees;
SELECT COUNT(*) FROM payroll;
SELECT COUNT(*) FROM attendance;
SELECT Department, COUNT(*) AS Total_Employees
FROM employees
GROUP BY Department;
SELECT Department, AVG(Basic_Salary) AS Average_Basic_Salary
FROM employees
GROUP BY Department;

ALTER TABLE employees
RENAME COLUMN ï»¿Employee_ID TO Emp_ID;

ALTER TABLE payroll
RENAME COLUMN ï»¿Employee_ID TO Emp_ID;

ALTER TABLE attendance
RENAME COLUMN ï»¿Employee_ID TO Emp_ID;

SELECT Emp_ID, Employee_Name, Basic_Salary
FROM employees
WHERE Basic_Salary = (SELECT MAX(Basic_Salary) FROM employees);

SELECT Employment_Status, COUNT(Emp_ID) AS Total_Employees
FROM employees
GROUP BY Employment_Status;

select Month, sum(Gross_Salary)
From payroll
group by Month;

SELECT e.Department,AVG(p.Net_Salary) AS Average_Net_Salary
FROM employees e
JOIN payroll p
ON e.Emp_ID = p.Emp_ID
GROUP BY e.Department;

select Emp_ID, sum(Overtime_Hours) as tot_overtimehrs
from attendance
group by Emp_ID;

select e.Employee_Name,e.Department,a.Month,p.Gross_Salary,p.Net_Salary,a.Present_Days,a.Overtime_Hours
FROM employees e
JOIN payroll p
ON e.Emp_ID = p.Emp_ID
JOIN attendance a
ON p.Emp_ID = a.Emp_ID
AND p.Month = a.Month;

