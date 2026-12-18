USE HR_Database;
GO

SELECT * FROM Employees 
WHERE ( Employees.MonthlySalary >= 500 AND Employees.MonthlySalary <= 1000 );

SELECT * FROM Employees
WHERE MonthlySalary BETWEEN 500 AND 1000;