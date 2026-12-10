USE SchoolDB;
GO


-- Display both tables
SELECT * FROM Students;
SELECT * FROM StudentsCopy;


-- Delete all rows from StudentsCopy
DELETE FROM StudentsCopy;


-- Copy data into an existing table
INSERT INTO StudentsCopy
SELECT * FROM Students;


-- Display the copied data
SELECT * FROM StudentsCopy;