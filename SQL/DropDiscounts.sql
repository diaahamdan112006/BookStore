/* =================================================================
   NOVA BOOKS — Remove the Discounts feature from the database
   --------------------------------------------------------------
   The discount feature has been removed from the app. No other
   table references Discounts, so it can be dropped outright.

   Run this INSIDE BookDB. Safe to run more than once.
   ================================================================= */

IF OBJECT_ID('Discounts','U') IS NOT NULL
    DROP TABLE Discounts;
GO
