-- PROCEDURE TO CALCULATE PAYROLL FOR A SINGLE EMPLOYEE
CREATE OR REPLACE PROCEDURE CalculateEmployeePayroll (
    p_EmployeeID IN NUMBER,
    p_PayPeriodStart IN DATE,
    p_PayPeriodEnd IN DATE
) AS
    v_BaseSalary NUMBER(10,2);
    v_Bonus NUMBER(10,2) := 0;
    v_Allowances NUMBER(10,2) := 0;
    v_Deductions NUMBER(10,2) := 0;
    v_Adjustments NUMBER(10,2) := 0;
    v_GrossSalary NUMBER(10,2);
    v_TaxDeductions NUMBER(10,2) := 0;
    v_OtherDeductions NUMBER(10,2) := 0;
    v_NetSalary NUMBER(10,2);
    v_PayrollID NUMBER;
BEGIN
    -- Get current salary details effective during pay period
    BEGIN
        SELECT BaseSalary, Bonus, Allowances, Deductions
        INTO v_BaseSalary, v_Bonus, v_Allowances, v_Deductions
        FROM SalaryDetails
        WHERE EmployeeID = p_EmployeeID
          AND EffectiveFrom <= p_PayPeriodEnd
          AND (EffectiveTo IS NULL OR EffectiveTo >= p_PayPeriodStart)
          AND ROWNUM = 1;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20001, 'No salary details found for EmployeeID: ' || p_EmployeeID);
    END;

    -- Sum adjustments (bonuses and penalties) during pay period
    SELECT NVL(SUM(Amount), 0)
    INTO v_Adjustments
    FROM Adjustments
    WHERE EmployeeID = p_EmployeeID
      AND AdjustmentDate BETWEEN p_PayPeriodStart AND p_PayPeriodEnd;

    -- Calculate gross salary
    v_GrossSalary := v_BaseSalary + v_Bonus + v_Allowances + v_Adjustments;

    -- Try to find existing Payroll record
    BEGIN
        SELECT PayrollID INTO v_PayrollID
        FROM Payroll
        WHERE EmployeeID = p_EmployeeID
          AND PayPeriodStart = p_PayPeriodStart
          AND PayPeriodEnd = p_PayPeriodEnd;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            v_PayrollID := NULL;
    END;

    -- Calculate deductions only if payroll record exists
    IF v_PayrollID IS NOT NULL THEN
        SELECT NVL(SUM(CASE WHEN d.DeductionType = 'Percentage' THEN pd.DeductionAmount ELSE 0 END), 0),
               NVL(SUM(CASE WHEN d.DeductionType = 'Fixed' THEN pd.DeductionAmount ELSE 0 END), 0)
        INTO v_TaxDeductions, v_OtherDeductions
        FROM PayrollDeductions pd
        JOIN Deductions d ON pd.DeductionID = d.DeductionID
        WHERE pd.PayrollID = v_PayrollID;
    END IF;

    -- Calculate net salary
    v_NetSalary := v_GrossSalary - v_TaxDeductions - v_OtherDeductions - v_Deductions;

    -- Insert or update Payroll record
    IF v_PayrollID IS NULL THEN
        INSERT INTO Payroll (EmployeeID, PayPeriodStart, PayPeriodEnd, GrossSalary, TaxDeductions, OtherDeductions, NetSalary, PaymentDate)
        VALUES (p_EmployeeID, p_PayPeriodStart, p_PayPeriodEnd, v_GrossSalary, v_TaxDeductions, v_OtherDeductions, v_NetSalary, SYSDATE);
    ELSE
        UPDATE Payroll
        SET GrossSalary = v_GrossSalary,
            TaxDeductions = v_TaxDeductions,
            OtherDeductions = v_OtherDeductions,
            NetSalary = v_NetSalary,
            PaymentDate = SYSDATE
        WHERE PayrollID = v_PayrollID;
    END IF;

    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
        ROLLBACK;
END CalculateEmployeePayroll;
/

-- PROCEDURE TO PROCESS PAYROLL FOR ALL EMPLOYEES
CREATE OR REPLACE PROCEDURE ProcessPayrollForAllEmployees (
    p_PayPeriodStart IN DATE,
    p_PayPeriodEnd IN DATE
) AS
    CURSOR emp_cur IS
        SELECT EmployeeID FROM Employees;
BEGIN
    FOR emp_rec IN emp_cur LOOP
        BEGIN
            CalculateEmployeePayroll(emp_rec.EmployeeID, p_PayPeriodStart, p_PayPeriodEnd);
            DBMS_OUTPUT.PUT_LINE('Payroll processed for EmployeeID: ' || emp_rec.EmployeeID);
        EXCEPTION
            WHEN OTHERS THEN
                DBMS_OUTPUT.PUT_LINE('Error processing EmployeeID ' || emp_rec.EmployeeID || ': ' || SQLERRM);
        END;
    END LOOP;
END ProcessPayrollForAllEmployees;
/