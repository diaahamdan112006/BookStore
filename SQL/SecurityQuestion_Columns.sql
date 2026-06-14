/* =================================================================
   NOVA BOOKS — Security question for password reset
   --------------------------------------------------------------
   Adds two nullable columns to Users so a member can prove the
   account is theirs (answer a security question) before being
   allowed to set a new password.

   Run this INSIDE BookDB (same place you ran SQLQuery1.sql).
   Safe to run more than once.
   ================================================================= */

IF COL_LENGTH('Users', 'SecurityQuestion') IS NULL
    ALTER TABLE Users ADD SecurityQuestion NVARCHAR(200) NULL;
GO

IF COL_LENGTH('Users', 'SecurityAnswerHash') IS NULL
    ALTER TABLE Users ADD SecurityAnswerHash NVARCHAR(300) NULL;
GO
