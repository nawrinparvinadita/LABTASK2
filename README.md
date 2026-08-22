Lab 2 – CompanyApp

Overview

Two applications, Login/Register and Employee CRUD, were merged into one Windows Forms application using one SQL Server database: dbCompanyApp.

Flow: Login/Register → Dashboard → Employee CRUD → Logout

Six Conflicts

1. Namespaces: Changed imported forms to the host namespace.
2. Providers: Converted OleDb to SqlClient.
3. Databases: Replaced Access + SQL Server with one dbCompanyApp.
4. Framework: Used .NET Framework 4.8.
5. Main(): Kept only one Program.cs and one entry point.
6. Access dependency: Migrated db_users.mdb users to SQL Server and removed .mdb.

Database

dbCompanyApp contains:

* dbo.Users
* dbo.Emp_details

Emp_details.CreatedBy references Users.UserID.

The database structure is provided in Schema.sql.

Merge & Login

The three forms frmLogin, frmRegister, and frmDashboard were imported with their .cs, .Designer.cs, and .resx files.

User.cs handles login and registration using SqlClient. Session.cs stores the logged-in UserID and Username.

Employee & Logout

The logged-in user’s ID is stored in CreatedBy when an employee is added.

The employee grid uses LEFT JOIN to show the creator’s username while keeping records where CreatedBy is NULL.

Logout clears the session and returns the user to a new login screen.

Connection

Only one connection string is stored in App.config. All OleDb and .mdb dependencies were removed.

Build Error

A namespace mismatch between .cs and .Designer.cs caused a partial-class error. It was fixed by using the same namespace in all form files.

One database keeps users and employees consistent and allows them to be related through CreatedBy. The LEFT JOIN also allows employee records with no known creator to remain visible.
