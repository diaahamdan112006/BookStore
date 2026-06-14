/* =================================================================
   NOVA BOOKS — Allow notifications that aren't tied to a book request
   --------------------------------------------------------------
   Order status notifications have no BookRequest, so BookRequestId
   must be nullable. The existing foreign key still holds for the
   rows that DO reference a request (a FK allows NULLs).

   Run this INSIDE BookDB. Safe to run more than once.
   ================================================================= */

IF EXISTS (
    SELECT 1 FROM sys.columns
    WHERE object_id = OBJECT_ID('Notifications')
      AND name = 'BookRequestId'
      AND is_nullable = 0
)
    ALTER TABLE Notifications ALTER COLUMN BookRequestId INT NULL;
GO
