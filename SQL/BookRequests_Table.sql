-- Create BookRequests table for the new Wishlist feature
-- This allows users to request books we don't have yet

CREATE TABLE BookRequests
(
    RequestId INT PRIMARY KEY IDENTITY(1,1),
    UserId INT NOT NULL,
    BookTitle NVARCHAR(255) NOT NULL,
    Author NVARCHAR(255) NOT NULL,
    ISBN NVARCHAR(20) NULL,
    Publisher NVARCHAR(255) NULL,
    Description NVARCHAR(MAX) NULL,
    Category NVARCHAR(255) NULL,
    PublishYear INT NULL,
    Status NVARCHAR(50) DEFAULT 'Pending',  -- Pending, Found, Fulfilled, Rejected
    CreatedAt DATETIME DEFAULT GETDATE(),
    UpdatedAt DATETIME DEFAULT GETDATE(),
    AdminNotes NVARCHAR(MAX) NULL,
    FOREIGN KEY (UserId) REFERENCES Users(UserId)
);

-- Create index for faster queries
CREATE INDEX IX_BookRequests_UserId ON BookRequests(UserId);
CREATE INDEX IX_BookRequests_Status ON BookRequests(Status);
CREATE INDEX IX_BookRequests_CreatedAt ON BookRequests(CreatedAt DESC);
