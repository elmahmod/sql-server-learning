USE StoreDB;
GO


-- Create the parent table
CREATE TABLE Customers
(
    Id INT IDENTITY(1, 1) NOT NULL,
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    Age TINYINT NULL,
    Country NVARCHAR(50) NULL,

    PRIMARY KEY (Id)
);
GO


-- =============================================
-- Method 1: Column-Level Foreign Key
-- =============================================

CREATE TABLE Orders1
(
    Id INT IDENTITY(1, 1) PRIMARY KEY,
    Item NVARCHAR(40) NOT NULL,
    Price DECIMAL(10, 2) NULL,
    CustomerId INT NOT NULL REFERENCES Customers(Id)
);
GO


-- =============================================
-- Method 2: Table-Level Foreign Key
-- =============================================

CREATE TABLE Orders2
(
    Id INT IDENTITY(1, 1) NOT NULL,
    Item NVARCHAR(40) NOT NULL,
    Price DECIMAL(10, 2) NULL,
    CustomerId INT NOT NULL,

    PRIMARY KEY (Id),
    FOREIGN KEY (CustomerId) REFERENCES Customers(Id)
);
GO


-- =============================================
-- Method 3: Foreign Key Using ALTER TABLE
-- =============================================

CREATE TABLE Orders3
(
    Id INT IDENTITY(1, 1) NOT NULL,
    Item NVARCHAR(40) NOT NULL,
    Price DECIMAL(10, 2) NULL,
    CustomerId INT NOT NULL,

    PRIMARY KEY (Id)
);
GO

ALTER TABLE Orders3
ADD FOREIGN KEY (CustomerId) REFERENCES Customers(Id);
GO