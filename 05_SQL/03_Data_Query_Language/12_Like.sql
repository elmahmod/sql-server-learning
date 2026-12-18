USE HR_Database;
GO

SELECT ID, FirstName FROM Employees
WHERE FirstName LIKE 'a%';


SELECT ID, FirstName FROM Employees
WHERE FirstName LIKE '%a';


SELECT ID, FirstName FROM Employees
WHERE FirstName LIKE '%tella%';


SELECT ID, FirstName FROM Employees
WHERE FirstName LIKE 'a%a';


SELECT ID, FirstName FROM Employees
WHERE FirstName LIKE '_a%';


SELECT ID, FirstName FROM Employees
WHERE FirstName LIKE '__a%';


SELECT ID, FirstName FROM Employees
WHERE FirstName LIKE 'a__%';


SELECT ID, FirstName FROM Employees
WHERE FirstName LIKE 'a___%';

SELECT ID, FirstName FROM Employees
WHERE FirstName LIKE 'a____%';


SELECT ID, FirstName FROM Employees
WHERE FirstName LIKE 'a%' or FirstName LIKE 'b%';