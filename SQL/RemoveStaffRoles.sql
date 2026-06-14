/* =================================================================
   NOVA BOOKS — Remove the Sales and Warehouse roles entirely
   --------------------------------------------------------------
   Deletes every user that has the Sales or Warehouse role (and the
   data tied to them), then deletes the two roles themselves.
   Only Admin and Customer remain.

   Run this INSIDE BookDB. Safe to run more than once.
   ================================================================= */

/* ---- 1. Collect the user ids that belong to the removed roles ---- */
DECLARE @ids TABLE (UserId INT);
INSERT INTO @ids
SELECT u.UserId
FROM Users u
INNER JOIN Roles r ON r.RoleId = u.RoleId
WHERE r.RoleName IN ('Sales', 'Warehouse');

/* ---- 2. Clear everything those users are linked to ---- */
IF OBJECT_ID('Payments','U') IS NOT NULL
    DELETE FROM Payments   WHERE OrderId IN (SELECT OrderId FROM Orders WHERE UserId IN (SELECT UserId FROM @ids));
IF OBJECT_ID('OrderItems','U') IS NOT NULL
    DELETE FROM OrderItems WHERE OrderId IN (SELECT OrderId FROM Orders WHERE UserId IN (SELECT UserId FROM @ids));
IF OBJECT_ID('Orders','U') IS NOT NULL
    DELETE FROM Orders        WHERE UserId IN (SELECT UserId FROM @ids);
IF OBJECT_ID('Cart','U') IS NOT NULL
    DELETE FROM Cart          WHERE UserId IN (SELECT UserId FROM @ids);
IF OBJECT_ID('Reviews','U') IS NOT NULL
    DELETE FROM Reviews       WHERE UserId IN (SELECT UserId FROM @ids);
IF OBJECT_ID('Wishlist','U') IS NOT NULL
    DELETE FROM Wishlist      WHERE UserId IN (SELECT UserId FROM @ids);
IF OBJECT_ID('Notifications','U') IS NOT NULL
    DELETE FROM Notifications WHERE UserId IN (SELECT UserId FROM @ids);
IF OBJECT_ID('BookRequests','U') IS NOT NULL
    DELETE FROM BookRequests  WHERE UserId IN (SELECT UserId FROM @ids);
IF OBJECT_ID('StockMovements','U') IS NOT NULL
    UPDATE StockMovements SET UserId = NULL WHERE UserId IN (SELECT UserId FROM @ids);

/* ---- 3. Delete the users, then the roles ---- */
DELETE FROM Users WHERE UserId IN (SELECT UserId FROM @ids);
DELETE FROM Roles WHERE RoleName IN ('Sales', 'Warehouse');
GO

/* ---- 4. Confirm only Admin + Customer remain ---- */
SELECT * FROM Roles ORDER BY RoleId;
GO
