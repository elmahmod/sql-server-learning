USE HR_Database;
GO

SELECT TotalCount = COUNT(Employees.MonthlySalary),
		 TotalSum = SUM(Employees.MonthlySalary),
			Average = AVG(Employees.MonthlySalary),
				MinSalary = MIN(Employees.MonthlySalary),
					MaxSalary = MAX(Employees.MonthlySalary) FROM Employees;


SELECT TotalCount = COUNT(Employees.MonthlySalary),
		 TotalSum = SUM(Employees.MonthlySalary),
			 Average = AVG(Employees.MonthlySalary),
				 MinSalary = MIN(Employees.MonthlySalary),
				 	MaxSalary = MAX(Employees.MonthlySalary) FROM Employees
WHERE Employees.DepartmentID = 1;

SELECT TotalCount = COUNT(Employees.MonthlySalary),
		 TotalSum = SUM(Employees.MonthlySalary),
			 Average = AVG(Employees.MonthlySalary),
				 MinSalary = MIN(Employees.MonthlySalary),
				 	MaxSalary = MAX(Employees.MonthlySalary) FROM Employees
WHERE Employees.DepartmentID = 2;


SELECT 
	Employees.DepartmentID,
	TotalCount = COUNT(*),
	TotalSum = SUM(Employees.MonthlySalary),
	Average = AVG(Employees.MonthlySalary),
	MinSalary = MIN(Employees.MonthlySalary),
	MaxSalary = MAX(Employees.MonthlySalary)
FROM Employees
GROUP BY DepartmentID
ORDER BY DepartmentID;