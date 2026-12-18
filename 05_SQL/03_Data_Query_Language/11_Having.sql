USE HR_Database;
GO

SELECT 
	Employees.DepartmentID,
	TotalCount = COUNT(*),
	TotalSum = SUM(Employees.MonthlySalary),
	Average = AVG(Employees.MonthlySalary),
	MinSalary = MIN(Employees.MonthlySalary),
	MaxSalary = MAX(Employees.MonthlySalary)
FROM Employees
GROUP BY DepartmentID
HAVING COUNT(*) > 100
ORDER BY DepartmentID;


-- Same solution without having :-)
select * from 
(

   select DepartmentID, TotalCount=Count(MonthlySalary), 
	   TotalSum=Sum(MonthlySalary),
	   Average=Avg(MonthlySalary),
	   MinSalary=Min(MonthlySalary),
	   MaxSalary=Max(MonthlySalary) 
	   
	   from Employees
	
       Group By DepartmentID
	  
) R1

where R1.TotalCount> 100;