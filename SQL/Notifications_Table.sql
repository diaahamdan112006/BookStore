-- Create Notifications table to track user notifications
CREATE TABLE Notifications
(
    NotificationId INT PRIMARY KEY IDENTITY(1,1),
    UserId INT NOT NULL,
    BookRequestId INT NOT NULL,
    BookId INT NULL,
    Title NVARCHAR(255) NOT NULL,
    Message NVARCHAR(MAX) NOT NULL,
    Type NVARCHAR(50) DEFAULT 'BookFound',  -- BookFound, BookAdded, General
    IsRead BIT DEFAULT 0,
    CreatedAt DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (UserId) REFERENCES Users(UserId),
    FOREIGN KEY (BookRequestId) REFERENCES BookRequests(RequestId),
    FOREIGN KEY (BookId) REFERENCES Books(BookId)
);

-- Create index for faster queries
CREATE INDEX IX_Notifications_UserId ON Notifications(UserId);
CREATE INDEX IX_Notifications_IsRead ON Notifications(IsRead);
CREATE INDEX IX_Notifications_CreatedAt ON Notifications(CreatedAt DESC);
