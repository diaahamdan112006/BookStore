/* =================================================================
   NOVA BOOKS — Schema + Seed (run INSIDE BookDB.mdf)
   --------------------------------------------------------------
   HOW TO RUN:
     1. In Visual Studio, open  View → SQL Server Object Explorer
     2. Expand  (localdb)\MSSQLLocalDB → Databases → BookDB  (the attached file)
        (If not visible, attach the .mdf:  right-click "Databases" → "Add Connection",
         pick "AttachDbFilename" and browse to:
         C:\Users\waelp\Desktop\ClaudeCode\New folder (2)\Bookstore\Database\BookDB.mdf)
     3. Right-click BookDB → "New Query"
     4. Paste this file and press the green ▶ "Execute" button.
   ================================================================= */

/* ============================== CORE TABLES ============================== */

IF OBJECT_ID('Roles','U') IS NULL
CREATE TABLE Roles (
    RoleId   INT PRIMARY KEY IDENTITY(1,1),
    RoleName NVARCHAR(50) NOT NULL UNIQUE
);
GO

IF OBJECT_ID('Users','U') IS NULL
CREATE TABLE Users (
    UserId       INT PRIMARY KEY IDENTITY(1,1),
    FullName     NVARCHAR(150) NOT NULL,
    Email        NVARCHAR(150) NOT NULL UNIQUE,
    PasswordHash NVARCHAR(300) NOT NULL,
    Phone        NVARCHAR(30),
    [Address]    NVARCHAR(300),
    RoleId       INT NOT NULL,
    FOREIGN KEY (RoleId) REFERENCES Roles(RoleId)
);
GO

IF OBJECT_ID('Categories','U') IS NULL
CREATE TABLE Categories (
    CategoryId   INT PRIMARY KEY IDENTITY(1,1),
    CategoryName NVARCHAR(100) NOT NULL UNIQUE
);
GO

IF OBJECT_ID('Books','U') IS NULL
CREATE TABLE Books (
    BookId        INT PRIMARY KEY IDENTITY(1,1),
    Title         NVARCHAR(250) NOT NULL,
    Author        NVARCHAR(150) NOT NULL,
    Reviewer      NVARCHAR(150),
    Publisher     NVARCHAR(150),
    Description   NVARCHAR(MAX),
    Price         DECIMAL(10,2) NOT NULL,
    StockQuantity INT DEFAULT 0,
    CategoryId    INT,
    ImageUrl      NVARCHAR(500),
    PublishDate   DATE,
    IsFeatured    BIT DEFAULT 0,
    FOREIGN KEY (CategoryId) REFERENCES Categories(CategoryId)
);
GO

IF OBJECT_ID('Cart','U') IS NULL
CREATE TABLE Cart (
    CartId   INT PRIMARY KEY IDENTITY(1,1),
    UserId   INT NOT NULL,
    BookId   INT NOT NULL,
    Quantity INT DEFAULT 1,
    FOREIGN KEY (UserId) REFERENCES Users(UserId),
    FOREIGN KEY (BookId) REFERENCES Books(BookId)
);
GO

IF OBJECT_ID('Orders','U') IS NULL
CREATE TABLE Orders (
    OrderId     INT PRIMARY KEY IDENTITY(1,1),
    UserId      INT NOT NULL,
    TotalAmount DECIMAL(10,2),
    OrderStatus NVARCHAR(50) DEFAULT 'Pending',
    CreatedAt   DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (UserId) REFERENCES Users(UserId)
);
GO

IF OBJECT_ID('OrderItems','U') IS NULL
CREATE TABLE OrderItems (
    OrderItemId INT PRIMARY KEY IDENTITY(1,1),
    OrderId     INT NOT NULL,
    BookId      INT NOT NULL,
    Quantity    INT NOT NULL,
    Price       DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (OrderId) REFERENCES Orders(OrderId),
    FOREIGN KEY (BookId)  REFERENCES Books(BookId)
);
GO

IF OBJECT_ID('Reviews','U') IS NULL
CREATE TABLE Reviews (
    ReviewId INT PRIMARY KEY IDENTITY(1,1),
    UserId   INT NOT NULL,
    BookId   INT NOT NULL,
    Rating   INT CHECK (Rating >= 1 AND Rating <= 5),
    Comment  NVARCHAR(1000),
    FOREIGN KEY (UserId) REFERENCES Users(UserId),
    FOREIGN KEY (BookId) REFERENCES Books(BookId)
);
GO

IF OBJECT_ID('Payments','U') IS NULL
CREATE TABLE Payments (
    PaymentId     INT PRIMARY KEY IDENTITY(1,1),
    OrderId       INT NOT NULL,
    PaymentMethod NVARCHAR(50),
    PaymentStatus NVARCHAR(50),
    Amount        DECIMAL(10,2),
    PaymentDate   DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (OrderId) REFERENCES Orders(OrderId)
);
GO

/* ============================== EXTENDED TABLES ============================== */

IF OBJECT_ID('Wishlist','U') IS NULL
CREATE TABLE Wishlist (
    WishlistId INT PRIMARY KEY IDENTITY(1,1),
    UserId     INT NOT NULL,
    BookId     INT NOT NULL,
    AddedAt    DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (UserId) REFERENCES Users(UserId),
    FOREIGN KEY (BookId) REFERENCES Books(BookId)
);
GO

IF OBJECT_ID('Suppliers','U') IS NULL
CREATE TABLE Suppliers (
    SupplierId   INT PRIMARY KEY IDENTITY(1,1),
    SupplierName NVARCHAR(150) NOT NULL,
    ContactName  NVARCHAR(150),
    Email        NVARCHAR(150),
    Phone        NVARCHAR(30),
    [Address]    NVARCHAR(300),
    CreatedAt    DATETIME DEFAULT GETDATE()
);
GO

IF OBJECT_ID('StockMovements','U') IS NULL
CREATE TABLE StockMovements (
    MovementId   INT PRIMARY KEY IDENTITY(1,1),
    BookId       INT NOT NULL,
    MovementType NVARCHAR(20) NOT NULL,
    Quantity     INT NOT NULL,
    SupplierId   INT NULL,
    Note         NVARCHAR(300),
    CreatedAt    DATETIME DEFAULT GETDATE(),
    UserId       INT NULL,
    FOREIGN KEY (BookId)     REFERENCES Books(BookId),
    FOREIGN KEY (SupplierId) REFERENCES Suppliers(SupplierId)
);
GO

IF OBJECT_ID('ActivityLogs','U') IS NULL
CREATE TABLE ActivityLogs (
    LogId     INT PRIMARY KEY IDENTITY(1,1),
    UserId    INT NULL,
    Action    NVARCHAR(100) NOT NULL,
    Details   NVARCHAR(500),
    CreatedAt DATETIME DEFAULT GETDATE()
);
GO


/* ============================== SEED ============================== */

IF NOT EXISTS (SELECT 1 FROM Roles WHERE RoleName='Admin')     INSERT INTO Roles (RoleName) VALUES ('Admin');
IF NOT EXISTS (SELECT 1 FROM Roles WHERE RoleName='Customer')  INSERT INTO Roles (RoleName) VALUES ('Customer');
GO

IF NOT EXISTS (SELECT 1 FROM Categories WHERE CategoryName='Fiction')      INSERT INTO Categories VALUES ('Fiction');
IF NOT EXISTS (SELECT 1 FROM Categories WHERE CategoryName='Mystery')      INSERT INTO Categories VALUES ('Mystery');
IF NOT EXISTS (SELECT 1 FROM Categories WHERE CategoryName='Sci-Fi')       INSERT INTO Categories VALUES ('Sci-Fi');
IF NOT EXISTS (SELECT 1 FROM Categories WHERE CategoryName='Non-Fiction')  INSERT INTO Categories VALUES ('Non-Fiction');
IF NOT EXISTS (SELECT 1 FROM Categories WHERE CategoryName='Action')       INSERT INTO Categories VALUES ('Action');
IF NOT EXISTS (SELECT 1 FROM Categories WHERE CategoryName='Biography')    INSERT INTO Categories VALUES ('Biography');
GO

DECLARE @Fic INT = (SELECT CategoryId FROM Categories WHERE CategoryName='Fiction');
DECLARE @Mys INT = (SELECT CategoryId FROM Categories WHERE CategoryName='Mystery');
DECLARE @Sci INT = (SELECT CategoryId FROM Categories WHERE CategoryName='Sci-Fi');
DECLARE @Non INT = (SELECT CategoryId FROM Categories WHERE CategoryName='Non-Fiction');

IF NOT EXISTS (SELECT 1 FROM Books WHERE Title='The Midnight Library')
INSERT INTO Books (Title,Author,Publisher,Description,Price,StockQuantity,CategoryId,IsFeatured,PublishDate)
VALUES ('The Midnight Library','Matt Haig','Canongate Books',
   'Between life and death there is a library, and within that library, the shelves go on forever.',
   16.99, 28, @Fic, 1, '2020-08-13');

IF NOT EXISTS (SELECT 1 FROM Books WHERE Title='Where the Crawdads Sing')
INSERT INTO Books (Title,Author,Publisher,Description,Price,StockQuantity,CategoryId,IsFeatured,PublishDate)
VALUES ('Where the Crawdads Sing','Delia Owens','G.P. Putnam''s Sons',
   'A painfully beautiful first novel that is at once a murder mystery, coming-of-age narrative, and celebration of nature.',
   14.50, 21, @Fic, 1, '2018-08-14');

IF NOT EXISTS (SELECT 1 FROM Books WHERE Title='Project Hail Mary')
INSERT INTO Books (Title,Author,Publisher,Description,Price,StockQuantity,CategoryId,IsFeatured,PublishDate)
VALUES ('Project Hail Mary','Andy Weir','Ballantine Books',
   'A lone astronaut must save the earth from disaster in this incredible new science-based thriller.',
   17.99, 15, @Sci, 1, '2021-05-04');

IF NOT EXISTS (SELECT 1 FROM Books WHERE Title='Atomic Habits')
INSERT INTO Books (Title,Author,Publisher,Description,Price,StockQuantity,CategoryId,IsFeatured,PublishDate)
VALUES ('Atomic Habits','James Clear','Avery',
   'An easy & proven way to build good habits & break bad ones.',
   13.49, 42, @Non, 1, '2018-10-16');

IF NOT EXISTS (SELECT 1 FROM Books WHERE Title='Dune')
INSERT INTO Books (Title,Author,Publisher,Description,Price,StockQuantity,CategoryId,IsFeatured,PublishDate)
VALUES ('Dune','Frank Herbert','Chilton Books',
   'Set on the desert planet Arrakis, Dune is the story of the boy Paul Atreides.',
   15.99, 19, @Sci, 1, '1965-08-01');

IF NOT EXISTS (SELECT 1 FROM Books WHERE Title='Malibu Rising')
INSERT INTO Books (Title,Author,Publisher,Description,Price,StockQuantity,CategoryId,IsFeatured,PublishDate)
VALUES ('Malibu Rising','Taylor Jenkins Reid','Ballantine Books',
   'Four famous siblings throw an epic party to celebrate the end of summer.',
   16.00, 12, @Fic, 1, '2021-06-01');

IF NOT EXISTS (SELECT 1 FROM Books WHERE Title='The Silent Patient')
INSERT INTO Books (Title,Author,Publisher,Description,Price,StockQuantity,CategoryId,IsFeatured,PublishDate)
VALUES ('The Silent Patient','Alex Michaelides','Celadon Books',
   'A psychological thriller about a woman''s act of violence against her husband.',
   14.99, 8, @Mys, 0, '2019-02-05');

IF NOT EXISTS (SELECT 1 FROM Books WHERE Title='Educated')
INSERT INTO Books (Title,Author,Publisher,Description,Price,StockQuantity,CategoryId,IsFeatured,PublishDate)
VALUES ('Educated','Tara Westover','Random House',
   'A memoir about the struggle for self-invention.',
   15.50, 17, @Non, 0, '2018-02-20');
GO

PRINT '----------------------------------------------------------------';
PRINT 'Schema and seed installed.';
PRINT 'Next: register at /Pages/Register.aspx, then in SSMS:';
PRINT '   UPDATE Users SET RoleId = (SELECT RoleId FROM Roles WHERE RoleName=''Admin'')';
PRINT '    WHERE Email = ''you@example.com'';';
PRINT '----------------------------------------------------------------';
GO
