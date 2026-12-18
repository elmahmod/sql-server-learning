USE HR_Database;
GO

UPDATE Employees
SET FirstName = 'Mohammed', LastName = 'El-Mahmud'
WHERE ID = 285;


UPDATE Employees
SET FirstName = 'Mohammad', LastName = 'El-Mahmud'
WHERE ID = 286;


SELECT ID, FirstName, LastName FROM Employees
WHERE FirstName = 'Mohammed' OR FirstName = 'Mohammad';


SELECT ID, FirstName, LastName FROM Employees
WHERE FirstName LIKE 'Mohamm[ea]d';


SELECT ID, FirstName, LastName FROM Employees
WHERE FirstName NOT LIKE 'Mohamm[ea]d';


SELECT ID, FirstName, LastName FROM Employees
WHERE FirstName LIKE 'a%' OR FirstName LIKE 'b%' OR FirstName LIKE 'C%';


SELECT ID, FirstName, LastName FROM Employees
WHERE FirstName LIKE '[abc]%';


SELECT ID, FirstName, LastName FROM Employees
WHERE FirstName LIKE '[a-l]%';