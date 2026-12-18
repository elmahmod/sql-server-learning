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
			  

SELECT TotalCount = COUNT(Employees.MonthlySalary),
		 TotalSum = SUM(Employees.MonthlySalary),
			 Average = AVG(Employees.MonthlySalary),
				 MinSalary = MIN(Employees.MonthlySalary),
				 	MaxSalary = MAX(Employees.MonthlySalary) FROM Employees
WHERE Employees.DepartmentID = 3;
			  

SELECT TotalCount = COUNT(Employees.MonthlySalary),
		 TotalSum = SUM(Employees.MonthlySalary),
			 Average = AVG(Employees.MonthlySalary),
				 MinSalary = MIN(Employees.MonthlySalary),
				 	MaxSalary = MAX(Employees.MonthlySalary) FROM Employees
WHERE Employees.DepartmentID = 4;
			  

SELECT COUNT(Employees.ID) FROM Employees;


SELECT  COUNT(Employees.ExitDate) FROM Employees;


SELECT ExitEmployees = COUNT(Employees.ExitDate) FROM Employees;

