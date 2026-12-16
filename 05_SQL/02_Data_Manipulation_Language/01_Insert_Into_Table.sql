USE SchoolDB;
GO


-- Insert values without specifying column names
INSERT INTO Students
VALUES
(
    1, N'MUHAMED EL MAHMUD', 20,
    '2005-01-02', '0588483', 1,
    '2025-01-02T14:30:00', 0x010101,
    'M', 'KASDKA@gmail.com'
);
GO


-- Insert values by specifying all column names
INSERT INTO Students
(
    StudentId, FullName, Age, BirthDate,
    Phone, IsActive, CreatedAt, ProfilePicture,
    Gender, Email
)
VALUES
(
    2, N'AHMED ABBAS', 22,
    '2003-01-03', '055354', 0,
    '2025-01-02T14:30:00', 0x010111,
    'M', 'ASDA@yaho.com'
);
GO


-- Insert values using a different column order
INSERT INTO Students
(
    FullName, Age, Gender, ProfilePicture,
    BirthDate, Phone, IsActive, CreatedAt, StudentId
)
VALUES
(
    N'Ahmed Hassan', 21, 'M', NULL,
    '2005-04-15', '05551234567', 1,
    '2026-12-10T08:30:00', 3
);
GO


-- Insert values into selected columns
INSERT INTO Students
(
    StudentId,
    FullName,
    IsActive,
    Gender
)
VALUES
(
    4,
    N'IBRAHIM RAJAP',
    1,
    'M'
);
GO


-- Insert an explicit NULL value
INSERT INTO Students
(StudentId, FullName, IsActive, Gender, Email)
VALUES
(5, N'IBRAHIM RAJAP', 1, 'M', NULL);
GO


-- Display all students
SELECT * FROM Students;