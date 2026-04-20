CREATE DATABASE LibraryDB;

USE LibraryDB;

CREATE TABLE Authors (
    Id INT PRIMARY KEY IDENTITY,
    Name NVARCHAR(100) NOT NULL
);

CREATE TABLE Categories (
    Id INT PRIMARY KEY IDENTITY,
    Name NVARCHAR(100) NOT NULL
);

CREATE TABLE Books (
    Id INT PRIMARY KEY IDENTITY,
    Name NVARCHAR(100) NOT NULL,
    AuthorId INT,
    CategoryId INT,
    Price DECIMAL(10,2),

    FOREIGN KEY (AuthorId) REFERENCES Authors(Id),
    FOREIGN KEY (CategoryId) REFERENCES Categories(Id)
);

INSERT INTO Authors (Name) VALUES
('Orxan Pamuk'),
('Elxan Elatlı'),
('Cingiz Abdullayev');

INSERT INTO Categories (Name) VALUES
('Roman'),
('Detektiv'),
('Dram');

INSERT INTO Books (Name, AuthorId, CategoryId, Price) VALUES
('qar kitabı', 1, 1, 12.50),
('qara volqa', 2, 2, 9.99),
('ölüm hökmü', 3, 2, 15.00);

CREATE VIEW vw_BookDetails AS
SELECT 
    b.Name AS BookName,
    a.Name AS AuthorName,
    c.Name AS CategoryName,
    b.Price
FROM Books b
JOIN Authors a ON b.AuthorId = a.Id
JOIN Categories c ON b.CategoryId = c.Id;

SELECT * FROM vw_BookDetails;

CREATE FUNCTION fn_Capitalize (@text NVARCHAR(100))
RETURNS NVARCHAR(100)
AS
BEGIN
    RETURN UPPER(LEFT(@text,1)) + LOWER(SUBSTRING(@text,2,LEN(@text)))
END;


CREATE PROCEDURE sp_AddBook
    @Name NVARCHAR(100),
    @AuthorId INT,
    @CategoryId INT,
    @Price DECIMAL(10,2)
AS
BEGIN
    INSERT INTO Books (Name, AuthorId, CategoryId, Price)
    VALUES (
        dbo.fn_Capitalize(@Name),
        @AuthorId,
        @CategoryId,
        @Price
    );
END;

EXEC sp_AddBook 'sefiller', 1, 1, 20.00;



CREATE FUNCTION fn_GetBookAuthor (@id INT)
RETURNS NVARCHAR(200)
AS
BEGIN
    DECLARE @result NVARCHAR(200);

    SELECT @result = b.Name + ' - ' + a.Name
    FROM Books b
    JOIN Authors a ON b.AuthorId = a.Id
    WHERE b.Id = @id;

    RETURN @result;
END;

SELECT dbo.fn_GetBookAuthor(1);




CREATE PROCEDURE sp_IncreasePrice
    @Id INT,
    @Price DECIMAL(10,2)
AS
BEGIN
    UPDATE Books
    SET Price = Price + @Price
    WHERE Id = @Id;
END;

EXEC sp_IncreasePrice 1, 5;



CREATE FUNCTION fn_GetBookCategory (@id INT)
RETURNS NVARCHAR(200)
AS
BEGIN
    DECLARE @result NVARCHAR(200);

    SELECT @result = b.Name + ' - ' + c.Name
    FROM Books b
    JOIN Categories c ON b.CategoryId = c.Id
    WHERE b.Id = @id;

    RETURN @result;
END;

SELECT dbo.fn_GetBookCategory(1);