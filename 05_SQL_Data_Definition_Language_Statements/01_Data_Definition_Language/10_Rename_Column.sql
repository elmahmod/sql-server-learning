USE DB;
GO

--ALTER TABLE Employee
--RENAME COLUMN Gender TO gender;


exec sp_rename 'students.Gender', 'gender', 'COLUMN'