-- VIEWS FOR REPORTING

CREATE OR REPLACE VIEW EmployeePayrollSummary AS
SELECT
    e.EmployeeID,
    e.FirstName || ' ' || e.LastName AS EmployeeName,
    e.Email,
    e.DepartmentID,
    p.PayPeriodStart,
    p.PayPeriodEnd,
    p.GrossSalary,
    p.TaxDeductions,
    p.OtherDeductions,
    p.NetSalary,
    p.PaymentDate
FROM Employees e
JOIN Payroll p ON e.EmployeeID = p.EmployeeID;

CREATE OR REPLACE VIEW DepartmentSalaryExpense AS
SELECT
    d.DepartmentID,
    d.DepartmentName,
    COUNT(e.EmployeeID) AS NumberOfEmployees,
    SUM(e.Salary) AS TotalSalaryExpense
FROM Departments d
LEFT JOIN Employees e ON d.DepartmentID = e.DepartmentID
GROUP BY d.DepartmentID, d.DepartmentName;

CREATE OR REPLACE VIEW PayrollDeductionsDetail AS
SELECT
    pd.PayrollDeductionID,
    p.PayrollID,
    e.EmployeeID,
    e.FirstName || ' ' || e.LastName AS EmployeeName,
    d.DeductionName,
    pd.DeductionAmount
FROM PayrollDeductions pd
JOIN Payroll p ON pd.PayrollID = p.PayrollID
JOIN Employees e ON p.EmployeeID = e.EmployeeID
JOIN Deductions d ON pd.DeductionID = d.DeductionID;

CREATE OR REPLACE VIEW WorkHoursSummary AS
SELECT
    e.EmployeeID,
    e.FirstName || ' ' || e.LastName AS EmployeeName,
    wh.WorkDate,
    wh.HoursWorked,
    wh.OvertimeHours,
    wh.LeaveHours
FROM WorkHours wh
JOIN Employees e ON wh.EmployeeID = e.EmployeeID;

SELECT*FROM employeepayrollsummary; 

SELECT *FROM employees; 
-- VIEWS FOR REPORTING

CREATE OR REPLACE VIEW EmployeePayrollSummary AS
SELECT
    e.EmployeeID,
    e.FirstName || ' ' || e.LastName AS EmployeeName,
    e.Email,
    e.DepartmentID,
    p.PayPeriodStart,
    p.PayPeriodEnd,
    p.GrossSalary,
    p.TaxDeductions,
    p.OtherDeductions,
    p.NetSalary,
    p.PaymentDate
FROM Employees e
JOIN Payroll p ON e.EmployeeID = p.EmployeeID;

CREATE OR REPLACE VIEW DepartmentSalaryExpense AS
SELECT
    d.DepartmentID,
    d.DepartmentName,
    COUNT(e.EmployeeID) AS NumberOfEmployees,
    SUM(e.Salary) AS TotalSalaryExpense
FROM Departments d
LEFT JOIN Employees e ON d.DepartmentID = e.DepartmentID
GROUP BY d.DepartmentID, d.DepartmentName;

CREATE OR REPLACE VIEW PayrollDeductionsDetail AS
SELECT
    pd.PayrollDeductionID,
    p.PayrollID,
    e.EmployeeID,
    e.FirstName || ' ' || e.LastName AS EmployeeName,
    d.DeductionName,
    pd.DeductionAmount
FROM PayrollDeductions pd
JOIN Payroll p ON pd.PayrollID = p.PayrollID
JOIN Employees e ON p.EmployeeID = e.EmployeeID
JOIN Deductions d ON pd.DeductionID = d.DeductionID;

CREATE OR REPLACE VIEW WorkHoursSummary AS
SELECT
    e.EmployeeID,
    e.FirstName || ' ' || e.LastName AS EmployeeName,
    wh.WorkDate,
    wh.HoursWorked,
    wh.OvertimeHours,
    wh.LeaveHours
FROM WorkHours wh
JOIN Employees e ON wh.EmployeeID = e.EmployeeID;

SELECT*FROM employeepayrollsummary; 

SELECT *FROM employees; 


