-- SAMPLE DATA INSERTIONS

INSERT INTO Jobs (JobID, JobTitle, MinSalary, MaxSalary) VALUES ('DEV', 'Developer', 30000, 80000);
INSERT INTO Jobs (JobID, JobTitle, MinSalary, MaxSalary) VALUES ('MGR', 'Manager', 50000, 120000);
INSERT INTO Jobs (JobID, JobTitle, MinSalary, MaxSalary) VALUES ('ACC', 'Accountant', 35000, 70000);
INSERT INTO Jobs (JobID, JobTitle, MinSalary, MaxSalary) VALUES ('HR', 'HR Specialist', 30000, 65000);
INSERT INTO Jobs (JobID, JobTitle, MinSalary, MaxSalary) VALUES ('IT', 'IT Support', 25000, 60000);

INSERT INTO Departments (DepartmentID, DepartmentName) VALUES (1, 'Information Technology');
INSERT INTO Departments (DepartmentID, DepartmentName) VALUES (2, 'Human Resources');
INSERT INTO Departments (DepartmentID, DepartmentName) VALUES (3, 'Finance');
INSERT INTO Departments (DepartmentID, DepartmentName) VALUES (4, 'Operations');

-- Employees without CommissionPct as it is not required
INSERT INTO Employees(EmployeeID, FirstName, LastName, Email, PhoneNumber, HireDate, JobID, Salary, ManagerID, DepartmentID)
VALUES (1, 'Libhongo', 'Matokazi', 'libhongo.matokazi@example.com', '011-234-5678', TO_DATE('2015-03-01', 'YYYY-MM-DD'), 'MGR', 90000, NULL, 1);

INSERT INTO Employees(EmployeeID, FirstName, LastName, Email, PhoneNumber, HireDate, JobID, Salary, ManagerID, DepartmentID)
VALUES (2, 'Mavie', 'Smith', 'mavie.smith@example.com', '010-456-8907', TO_DATE('2016-07-15', 'YYYY-MM-DD'), 'MGR', 85000, NULL, 2);

INSERT INTO Employees(EmployeeID, FirstName, LastName, Email, PhoneNumber, HireDate, JobID, Salary, ManagerID, DepartmentID)
VALUES (3, 'Lerato', 'Maphizo', 'lerato.maphizo@example.com', '012-345-6789', TO_DATE('2018-01-10', 'YYYY-MM-DD'), 'DEV', 60000, 1, 1);

INSERT INTO Employees(EmployeeID, FirstName, LastName, Email, PhoneNumber, HireDate, JobID, Salary, ManagerID, DepartmentID)
VALUES (4, 'Smanga', 'Vuyo', 'smanga.vuyo@example.com', '098-765-4321', TO_DATE('2019-05-20', 'YYYY-MM-DD'), 'DEV', 62000, 1, 1);

INSERT INTO Employees(EmployeeID, FirstName, LastName, Email, PhoneNumber, HireDate, JobID, Salary, ManagerID, DepartmentID)
VALUES (5, 'Alex', 'Manly', 'alex.manly@example.com', '096-543-4321', TO_DATE('2017-11-05', 'YYYY-MM-DD'), 'HR', 50000, 2, 2);

INSERT INTO Employees(EmployeeID, FirstName, LastName, Email, PhoneNumber, HireDate, JobID, Salary, ManagerID, DepartmentID)
VALUES (6, 'Caleb', 'Harris', 'caleb.harris@example.com', '098-987-8765', TO_DATE('2020-02-14', 'YYYY-MM-DD'), 'ACC', 55000, 2, 3);

UPDATE Departments SET ManagerID = 1 WHERE DepartmentID = 1;
UPDATE Departments SET ManagerID = 2 WHERE DepartmentID = 2;

-- Deductions
INSERT INTO Deductions (DeductionName, DeductionType, DeductionValue, IsMandatory, Description)
VALUES ('Income Tax', 'Percentage', 15.00, 'Y', 'Mandatory Income Tax Deduction');

INSERT INTO Deductions (DeductionName, DeductionType, DeductionValue, IsMandatory, Description)
VALUES ('Health Insurance', 'Fixed', 200.00, 'Y', 'Monthly Health Insurance Premium');

INSERT INTO Deductions (DeductionName, DeductionType, DeductionValue, IsMandatory, Description)
VALUES ('Retirement Fund', 'Percentage', 5.00, 'Y', 'Mandatory Retirement Contribution');

INSERT INTO Deductions (DeductionName, DeductionType, DeductionValue, IsMandatory, Description)
VALUES ('Union Fees', 'Fixed', 50.00, 'N', 'Optional Union Membership Fees');

-- Salary Details
INSERT INTO SalaryDetails(EmployeeID, EffectiveFrom, EffectiveTo, BaseSalary, Bonus, Allowances, Deductions)
VALUES(3, TO_DATE('2023-01-01', 'YYYY-MM-DD'), NULL, 60000, 5000, 2000, 0);

INSERT INTO SalaryDetails(EmployeeID, EffectiveFrom, EffectiveTo, BaseSalary, Bonus, Allowances, Deductions)
VALUES(4, TO_DATE('2023-01-01', 'YYYY-MM-DD'), NULL, 62000, 4500, 1500, 0);

INSERT INTO SalaryDetails(EmployeeID, EffectiveFrom, EffectiveTo, BaseSalary, Bonus, Allowances, Deductions)
VALUES(5, TO_DATE('2023-01-01', 'YYYY-MM-DD'), NULL, 50000, 0, 1000, 0);

INSERT INTO SalaryDetails(EmployeeID, EffectiveFrom, EffectiveTo, BaseSalary, Bonus, Allowances, Deductions)
VALUES(6, TO_DATE('2023-01-01', 'YYYY-MM-DD'), NULL, 55000, 0, 1200, 0);

-- Work Hours
INSERT INTO WorkHours (EmployeeID, WorkDate, HoursWorked, OvertimeHours, LeaveHours)
VALUES(3, TO_DATE('2025-06-01', 'YYYY-MM-DD'), 8, 2, 0);

INSERT INTO WorkHours (EmployeeID, WorkDate, HoursWorked, OvertimeHours, LeaveHours)
VALUES(3, TO_DATE('2025-06-02', 'YYYY-MM-DD'), 8, 0, 0);

INSERT INTO WorkHours (EmployeeID, WorkDate, HoursWorked, OvertimeHours, LeaveHours)
VALUES(4, TO_DATE('2025-06-01', 'YYYY-MM-DD'), 7.5, 1, 0.5);

INSERT INTO WorkHours (EmployeeID, WorkDate, HoursWorked, OvertimeHours, LeaveHours)
VALUES(5, TO_DATE('2025-06-01', 'YYYY-MM-DD'), 8, 0, 0);

-- Payroll Sample Records
INSERT INTO Payroll (EmployeeID, PayPeriodStart, PayPeriodEnd, GrossSalary, TaxDeductions, OtherDeductions, NetSalary, PaymentDate)
VALUES (3, TO_DATE('2025-06-01', 'YYYY-MM-DD'), TO_DATE('2025-06-15', 'YYYY-MM-DD'), 65000, 9750, 200, 55050, TO_DATE('2025-06-16', 'YYYY-MM-DD'));

INSERT INTO Payroll (EmployeeID, PayPeriodStart, PayPeriodEnd, GrossSalary, TaxDeductions, OtherDeductions, NetSalary, PaymentDate)
VALUES (4, TO_DATE('2025-06-01', 'YYYY-MM-DD'), TO_DATE('2025-06-15', 'YYYY-MM-DD'), 61500, 9225, 200, 52075, TO_DATE('2025-06-16', 'YYYY-MM-DD'));

-- Adjustments
INSERT INTO Adjustments (EmployeeID, AdjustmentType, Amount, AdjustmentDate, Description)
VALUES (3, 'Bonus', 1000, TO_DATE('2025-06-10', 'YYYY-MM-DD'), 'Performance bonus');

INSERT INTO Adjustments (EmployeeID, AdjustmentType, Amount, AdjustmentDate, Description)
VALUES (4, 'Penalty', -200, TO_DATE('2025-06-12', 'YYYY-MM-DD'), 'Late attendance penalty');

-- Payroll Deductions
INSERT INTO PayrollDeductions (PayrollID, DeductionID, DeductionAmount)
VALUES (1, 1, 9750);  -- Income Tax for PayrollID 1

INSERT INTO PayrollDeductions (PayrollID, DeductionID, DeductionAmount)
VALUES (1, 2, 200);   -- Health Insurance for PayrollID 1

INSERT INTO PayrollDeductions (PayrollID, DeductionID, DeductionAmount)
VALUES (2, 1, 9225);  -- Income Tax for PayrollID 2

INSERT INTO PayrollDeductions (PayrollID, DeductionID, DeductionAmount)
VALUES (2, 2, 200);   -- Health Insurance for PayrollID 2;

COMMIT;