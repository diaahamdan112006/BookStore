/* =================================================================
   NOVA BOOKS — Wipe all users and create 2 fresh accounts
   --------------------------------------------------------------
   PREREQUISITES (run these first if you haven't):
     1. SQLQuery1.sql                (Roles seeded: Admin / Customer)
     2. SecurityQuestion_Columns.sql (adds SecurityQuestion / SecurityAnswerHash)

   WARNING: this deletes EVERY user and all data tied to users
   (carts, orders, payments, reviews, wishlist, notifications,
   book requests, activity logs). Books/categories are kept.

   Accounts created (security question = "What city were you born in?",
   answer for all = beirut):

     wael@gmail.com    / wael123    (Admin)
     user1@gmail.com   / user123    (Customer)
   ================================================================= */

/* ---------- 1. Clear everything that points at Users ---------- */
IF OBJECT_ID('Payments','U')       IS NOT NULL DELETE FROM Payments;
IF OBJECT_ID('OrderItems','U')     IS NOT NULL DELETE FROM OrderItems;
IF OBJECT_ID('Orders','U')         IS NOT NULL DELETE FROM Orders;
IF OBJECT_ID('Cart','U')           IS NOT NULL DELETE FROM Cart;
IF OBJECT_ID('Reviews','U')        IS NOT NULL DELETE FROM Reviews;
IF OBJECT_ID('Wishlist','U')       IS NOT NULL DELETE FROM Wishlist;
IF OBJECT_ID('Notifications','U')  IS NOT NULL DELETE FROM Notifications;
IF OBJECT_ID('BookRequests','U')   IS NOT NULL DELETE FROM BookRequests;
IF OBJECT_ID('ActivityLogs','U')   IS NOT NULL DELETE FROM ActivityLogs;
-- StockMovements.UserId is an optional FK — keep stock history, just unlink the user
IF OBJECT_ID('StockMovements','U') IS NOT NULL UPDATE StockMovements SET UserId = NULL;
GO

/* ---------- 2. Remove all users ---------- */
DELETE FROM Users;
GO

/* ---------- 3. Recreate the two accounts ---------- */
INSERT INTO Users (FullName, Email, PasswordHash, Phone, Address, RoleId, SecurityQuestion, SecurityAnswerHash)
VALUES
('Wael Admin', 'wael@gmail.com',
 '100000.p+59gQ/5EIy5tEa4N9P8RA==.czsaQz/ZN2BIpPI4ITR54XT6TKBT+fxlC8HeAp9f4fU=',
 NULL, NULL,
 (SELECT RoleId FROM Roles WHERE RoleName = 'Admin'),
 'What city were you born in?',
 '100000.6bBnNMD7lGQQ2pS/G0m+xQ==.qBtHVp2N0IcCigYzQ5VEnqXz6rC5Xxuao5Ea9Xs7N0M='),

('User One', 'user1@gmail.com',
 '100000.Ay8KO1a5ntT/4xN8xYqvTA==.Rhuepqwg2yMfcI2tS8fJHJhDeEcCUOYE7gKa1wwCaKo=',
 NULL, NULL,
 (SELECT RoleId FROM Roles WHERE RoleName = 'Customer'),
 'What city were you born in?',
 '100000.zQgJ8cj6N8I+F2x3+E/Aug==.uwTdNoIxszlgvzZ1biyjGYmbI8bol9wgeWSNUaMNhL0=');
GO

/* ---------- 4. Confirm ---------- */
SELECT u.UserId, u.FullName, u.Email, r.RoleName, u.SecurityQuestion
FROM Users u INNER JOIN Roles r ON u.RoleId = r.RoleId
ORDER BY u.UserId;
GO
