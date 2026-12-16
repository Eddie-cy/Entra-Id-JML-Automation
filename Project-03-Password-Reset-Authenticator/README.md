# Project 03 — Entra ID Password Setup and Microsoft Authenticator Registration

## Project Overview

This project demonstrates how to prepare a new Microsoft Entra ID user account for secure first-time access.

I used a test account named **Oscar** to practise setting a temporary password, forcing a password change at first sign-in and registering Microsoft Authenticator.

The aim was to understand how an IAM administrator prepares an account and how an employee completes the initial sign-in and security registration process.

## Scenario

A new employee has been created in Microsoft Entra ID.

The employee needs:
- A temporary password.
- A forced password change at first sign-in.
- Microsoft Authenticator registration.
- Successful access to the Azure portal.

## What I Implemented

### 1. Temporary Password Setup Using PowerShell

Used a PowerShell function to generate a temporary password.

Created a password profile containing:
- The generated temporary password.
- `ForceChangePasswordNextSignIn = $true`.

Used Microsoft Graph PowerShell:

```powershell
Update-MgUser -UserId $oscar.Id -PasswordProfile $oscarpasswordprofile
```

This updated the user's password profile and required a password change at the next sign-in.

### 2. First-Time Sign-In

Signed in using Oscar's temporary password.

Microsoft Entra prompted the user to create a new password before continuing.

The password change was completed successfully.

### 3. Microsoft Authenticator Policy

Reviewed and configured the Microsoft Authenticator authentication method policy in Entra ID.

The lab configuration targeted the intended user population while retaining the break-glass account exclusion.

### 4. Authenticator Registration Campaign

Configured the Microsoft Authenticator registration campaign.

The purpose was to encourage users to register Microsoft Authenticator during sign-in.

### 5. User Registration

Signed in as Oscar and completed the registration process:

1. Received the security information registration prompt.
2. Followed the Microsoft Authenticator setup instructions.
3. Installed/opened Microsoft Authenticator.
4. Scanned the registration QR code.
5. Completed the number-matching verification.
6. Successfully registered Microsoft Authenticator.

### 6. Verification

Returned to the Microsoft Entra user authentication methods page.

Verified that:
- Microsoft Authenticator was registered.
- The registered device was displayed.
- Microsoft Authenticator notification was the default sign-in method.
- The method was shown as usable.

Finally, signed in successfully to the Azure portal using the test account.

## Skills Practised

- Microsoft Entra ID user administration.
- Microsoft Graph PowerShell.
- Temporary password generation.
- Password profile management.
- Force password change at next sign-in.
- Authentication methods policy.
- Microsoft Authenticator registration campaign.
- MFA registration and number matching.
- First-time user sign-in.
- Authentication verification.

## What I Learned

One important lesson from this lab was that enabling Microsoft Authenticator through an authentication methods policy does not automatically register the method for every user.

The user must still complete the registration process.

I also learned the difference between:
- Creating or resetting a user's password.
- Requiring a password change at first sign-in.
- Enabling an authentication method in Entra ID.
- Registering that method against an individual user account.

Understanding these differences is important when supporting new employees and investigating authentication problems.

## Security Considerations

- Temporary passwords should be shared through an approved secure channel.
- Temporary passwords and authentication registration QR codes must never be published.
- Break-glass accounts should be excluded from inappropriate authentication registration policies.
- Authentication methods should be configured according to organisational security requirements.

## Project Scope and Limitations

This was a personal Microsoft Entra ID lab using synthetic test data.

It demonstrates a basic new-user password setup and Microsoft Authenticator registration workflow. It was not a production deployment or a fully automated employee onboarding solution.

## Project Outcome

**Successful:**
- Temporary password generated.
- First-time password change completed.
- Authenticator registration completed.
- Number matching completed.
- Authenticator registered as the default sign-in method.
- Azure portal sign-in verified.

This project forms part of my ongoing Microsoft Entra ID, IAM and PowerShell learning portfolio.
