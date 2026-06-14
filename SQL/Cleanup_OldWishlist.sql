-- =============================================================================
-- Cleanup: remove the OLD Wishlist table
-- -----------------------------------------------------------------------------
-- The old "save an existing book" wishlist was replaced by the new
-- book-request + notification system (tables: BookRequests, Notifications).
-- No code references the Wishlist table anymore, so it can be dropped.
--
-- WARNING: this permanently deletes the Wishlist table and any rows in it.
-- Make sure you don't need that data before running this.
--
-- Do NOT drop BookRequests or Notifications - those power the new feature.
-- =============================================================================

IF OBJECT_ID('dbo.Wishlist', 'U') IS NOT NULL
BEGIN
    DROP TABLE dbo.Wishlist;
    PRINT 'Wishlist table dropped.';
END
ELSE
BEGIN
    PRINT 'Wishlist table does not exist - nothing to do.';
END
