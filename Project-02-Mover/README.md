# Project 02 — Entra ID Mover Automation

**Technology:** Microsoft Entra ID | Microsoft Graph PowerShell | PowerShell

## 1. Project Overview

This project demonstrates a simulated employee department transfer (Mover process) using Microsoft Graph PowerShell and Microsoft Entra ID.

The scenario represents an employee moving from one department to another. The objective was to identify changes in HR employee information, compare them against the existing Entra ID account, apply the approved changes and independently verify the outcome.

This project uses synthetic employee data in a personal lab environment. It is not a production deployment.

## 2. Business Scenario

An employee, Charlie Thompson, transfers from Finance to Security.

| Attribute | Before | After |
|---|---|---|
| Employee ID | EMP0001 | EMP0001 |
| Department | Finance | Security |
| Job title | Finance Analyst | Security Analyst |
| Manager | Laura Smith | Not changed |
| Location | Leeds | Leeds |

## 3. Technical Implementation

The workflow included:

1. Retrieved the employee record from the simulated HR dataset.
2. Created a separate working copy to preserve the original HR baseline.
3. Simulated the approved HR department and job-title changes.
4. Retrieved the existing Entra ID account using Microsoft Graph PowerShell.
5. Compared HR attributes against the existing Entra ID attributes.
6. Detected differences using PowerShell conditional logic.
7. Validated the employee identity using EmployeeID.
8. Prepared the update parameters.
9. Updated the Entra ID account using `Update-MgUser`.
10. Retrieved the account again to independently verify the changes.
11. Generated an audit report containing previous values, new values and verification results.

## 4. Technologies and PowerShell Skills

- Microsoft Entra ID
- Microsoft Graph PowerShell
- `Get-MgUser`
- `Update-MgUser`
- `Where-Object`
- `Select-Object`
- `if` statements
- `-ne` comparison operator
- `PSCustomObject`
- `foreach`
- `switch`
- PowerShell variables and hashtables
- Error handling and audit reporting

## 5. Outcome

The employee's Entra ID attributes were successfully updated and independently verified.

| Attribute | Previous value | Verified value |
|---|---|---|
| Department | Finance | Security |
| Job title | Finance Analyst | Security Analyst |

Employee identity was validated using EMP0001 before the update.

## 6. Security and Scope

- Used synthetic employee information.
- Matched the HR record against the Entra ID employee identifier.
- Preserved the original HR baseline.
- Updated only the intended department and job-title attributes.
- Independently retrieved the Entra account after the update.

## 7. Project Limitations

This was a single-employee lab exercise.

It did not implement production HR integration, approval workflow integration, manager relationship changes, group membership changes or automated rollback.

## 8. Learning Outcome

This project developed practical understanding of the IAM Mover lifecycle, HR-to-Entra attribute reconciliation, identity validation, controlled account updates and audit verification.

The project forms part of an ongoing Microsoft Entra ID and IAM portfolio.
