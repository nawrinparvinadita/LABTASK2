/* =========================================================
   dbCompanyApp - Unified schema
   Run against (localdb)\MSSQLLocalDB
   ========================================================= */
IF DB_ID('dbCompanyApp') IS NULL
    CREATE DATABASE dbCompanyApp;
GO

USE dbCompanyApp;
GO

IF OBJECT_ID('dbo.Emp_details', 'U') IS NOT NULL DROP TABLE dbo.Emp_details;
IF OBJECT_ID('dbo.LoginHistory', 'U') IS NOT NULL DROP TABLE dbo.LoginHistory;
IF OBJECT_ID('dbo.Users', 'U') IS NOT NULL DROP TABLE dbo.Users;
GO

CREATE TABLE dbo.Users (
    UserID    INT IDENTITY(1,1) PRIMARY KEY,
    Username  NVARCHAR(50)  NOT NULL UNIQUE,
    Password  NVARCHAR(200) NOT NULL,
    Role      NVARCHAR(20)  NOT NULL DEFAULT 'User',   -- bonus: Role column
    CreatedAt DATETIME      NOT NULL DEFAULT GETDATE()
);
GO

CREATE TABLE dbo.Emp_details (
    EmpId      NVARCHAR(50)  PRIMARY KEY,
    EmpName    NVARCHAR(100) NOT NULL,
    EmpAge     INT           NOT NULL,
    EmpContact NVARCHAR(20)  NULL,
    EmpGender  NVARCHAR(10)  NULL,
    CreatedBy  INT           NULL,
    CONSTRAINT FK_Emp_CreatedBy FOREIGN KEY (CreatedBy)
        REFERENCES dbo.Users(UserID)
);
GO

-- bonus: LoginHistory table
CREATE TABLE dbo.LoginHistory (
    LoginHistoryID INT IDENTITY(1,1) PRIMARY KEY,
    UserID         INT NOT NULL,
    EventType      NVARCHAR(10) NOT NULL,   -- 'LOGIN' or 'LOGOUT'
    EventTime      DATETIME NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_LoginHistory_User FOREIGN KEY (UserID)
        REFERENCES dbo.Users(UserID)
);
GO

/* =========================================================
   STEP 2 - Migrate rows exported from db_users.mdb below.
   Do NOT supply UserID - IDENTITY generates it.
   Passwords are stored as SHA-256 hex (see PasswordHasher.cs);
   if your Access data was stored in plaintext, hash it here
   as you insert (see README for the migration approach).
   ========================================================= */
-- INSERT INTO dbo.Users (Username, Password) VALUES ('jdoe', '<sha256-hex>');
-- INSERT INTO dbo.Users (Username, Password) VALUES ('asmith', '<sha256-hex>');
-- ... one row per Access record ...
GO
