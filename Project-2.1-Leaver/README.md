**Project 2.1 — Microsoft Entra ID Leaver Automation | Microsoft Graph PowerShell**

I've completed another hands-on project as part of my Microsoft Entra ID and Identity & Access Management (IAM) portfolio.

This project focused on the employee offboarding process (Leaver lifecycle).

**What I implemented:**

- Simulated an approved HR termination notification.
- Retrieved an employee account using Microsoft Graph PowerShell.
- Validated employee identity using EmployeeID.
- Disabled the Entra ID account using `Update-MgUser`.
- Independently retrieved the account to verify the disabled status.
- Created an audit record and exported the results to CSV.

**Verification result:**

- Employee: Charlie Thompson (synthetic lab account)
- Previous account status: Enabled
- Final account status: Disabled
- Verification: Successful

**What I learned:**

Employee offboarding is not simply disabling an account. It requires an approved request, accurate identity validation, controlled execution and independent verification.

This was a single-user demonstration using synthetic employee data in my personal Microsoft Entra ID lab. It was not a production deployment. Session revocation, group and application access removal, and licence handling were outside this exercise's scope.

I'm continuing to build practical IAM skills through Microsoft Entra ID, Microsoft Graph PowerShell and Joiner-Mover-Leaver (JML) automation.

#MicrosoftEntraID #IAM #PowerShell #MicrosoftGraph #IdentityManagement #CyberSecurity #SC300
