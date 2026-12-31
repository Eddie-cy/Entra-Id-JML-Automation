# Entra ID Joiner Automation | Microsoft Graph PowerShell

![PowerShell](https://img.shields.io/badge/PowerShell-7-blue)
![Microsoft Entra ID](https://img.shields.io/badge/Microsoft-Entra%20ID-0078D4)
![Microsoft Graph](https://img.shields.io/badge/Microsoft%20Graph-PowerShell-5E5E5E)
![Project](https://img.shields.io/badge/Project-IAM%20Automation-success)

## 1. Project Overview

This project demonstrates the automation of employee onboarding (Joiner provisioning) in Microsoft Entra ID using PowerShell and Microsoft Graph.

The solution simulates an enterprise IAM onboarding process in which employee information is supplied through an HR dataset and processed to create user accounts in Microsoft Entra ID.

The objective was to reduce manual account provisioning, improve consistency, prevent duplicate identities and maintain an auditable record of provisioning operations.

This project was independently designed, implemented and tested in a personal Microsoft Entra ID lab environment.

## 2. Business Scenario

An organisation receives new employee information from its HR department.

An Identity and Access Management (IAM) administrator is responsible for:

- Creating employee accounts in Microsoft Entra ID.
- Generating appropriate User Principal Names (UPNs).
- Checking for duplicate identities.
- Checking whether accounts already exist.
- Populating employee attributes.
- Generating temporary passwords.
- Requiring password changes at next sign-in.
- Recording provisioning outcomes.
- Verifying the resulting accounts.

This project automates the Joiner provisioning workflow using Microsoft Graph PowerShell.

## 3. Technology Stack

| Technology | Purpose |
|---|---|
| Microsoft Entra ID | Cloud identity directory |
| PowerShell 7 | Automation and scripting |
| Microsoft Graph PowerShell SDK | Directory operations |
| HR CSV dataset | Employee information source |
| Visual Studio Code | Script development |
| GitHub | Source control and documentation |

## 4. Solution Architecture

The Joiner workflow follows these stages:

1. HR employee dataset.
2. Import employee records into PowerShell.
3. Generate proposed UPNs.
4. Detect duplicate UPNs.
5. Check existing Entra ID accounts.
6. Validate required employee attributes.
7. Generate temporary passwords.
8. Prepare user provisioning parameters using a PowerShell hashtable.
9. Create user accounts using `New-MgUser`.
10. Record provisioning outcomes.
11. Export provisioning results to CSV.

## 5. Implementation Details

### HR Data Processing

Used a simulated HR dataset containing 10 employee records.

Employee attributes included:

- Employee ID
- First name
- Last name
- Department
- Job title
- Manager
- Location
- Employment status
- Start date

### UPN Generation

Generated proposed employee User Principal Names using PowerShell.

The generated UPNs used the verified Microsoft Entra tenant domain.

### Duplicate Detection

Implemented duplicate detection using:

- `Group-Object`
- `Where-Object`

This identified duplicate UPNs within the HR dataset before provisioning.

### Existing Account Detection

Used `Get-MgUser` to check whether an employee account already existed in Microsoft Entra ID.

Existing accounts were identified and skipped rather than recreated.

### Temporary Password Generation

Developed a PowerShell function using .NET cryptographic random number generation.

The generated temporary password was passed into a Microsoft Graph password profile with the requirement to change the password at the next sign-in.

### Bulk User Provisioning

Implemented bulk provisioning using:

- `foreach` loops
- PowerShell hashtables
- `New-MgUser`
- Microsoft Graph user properties
- `try/catch` error handling
- `PSCustomObject`

### Provisioning Audit Reporting

Created structured provisioning results using PowerShell custom objects.

The results included:

- User Principal Name
- Employee ID
- Provisioning outcome

Exported the provisioning results using `Export-Csv` for subsequent review and audit evidence.

## 6. Project Results

The provisioning script reported the following results:

| Metric | Result |
|---|---:|
| HR employee records | 10 |
| Reported successful creations | 10 |
| Reported provisioning failures | 0 |
| Duplicate UPNs in HR dataset | 0 |
| Reported existing accounts in initial check | 0 |

The Microsoft Entra admin centre subsequently displayed the newly created employee accounts.

The tenant user list increased from the original five accounts to fifteen accounts.

**Note:** These figures represent the recorded provisioning and portal evidence. Independent verification of every account attribute and enabled state is a separate validation activity.

## 7. Security Considerations

The project incorporated several basic identity security controls:

- Existing administrator accounts were not used as test identities.
- Emergency access accounts were excluded from the test population.
- Duplicate identity checks were performed before provisioning.
- Temporary passwords were generated programmatically.
- Password change at next sign-in was configured.
- Provisioning outcomes were recorded.
- Synthetic employee records were used.

Microsoft Graph permissions must follow least-privilege principles. The permissions used in this lab should be reviewed and reduced before adapting the solution for production.

Temporary passwords, access tokens, client secrets and other credentials must never be committed to source control.

## 8. Screenshots and Evidence

The evidence directory contains screenshots demonstrating:

- Microsoft Graph connectivity.
- HR employee dataset.
- UPN generation.
- Duplicate UPN validation.
- Existing account checks.
- Temporary password function.
- Bulk provisioning execution.
- Entra ID user creation.
- Provisioning results.

The results directory contains the exported provisioning CSV.

## 9. Skills Demonstrated

**PowerShell**
- Variables and objects.
- Arrays and hashtables.
- `foreach` loops.
- Conditional statements.
- Functions.
- `try/catch` error handling.
- `PSCustomObject`.
- CSV processing and reporting.

**Microsoft Entra ID and IAM**
- User lifecycle management.
- Joiner provisioning.
- User attribute management.
- Identity validation.
- Duplicate account detection.
- Temporary password configuration.
- Directory administration.

**Microsoft Graph**
- Graph PowerShell SDK.
- `Get-MgUser`.
- `New-MgUser`.
- User property management.
- Directory querying.

**Engineering practices**
- Input validation.
- Error handling.
- Provisioning reporting.
- Evidence collection.
- Testing and troubleshooting.
- Technical documentation.

## 10. Known Limitations and Future Improvements

This project represents the Joiner stage of a broader Joiner-Mover-Leaver identity lifecycle solution.

Planned improvements include:

- Complete independent verification of all provisioned user attributes.
- Automated account-enabled state verification.
- More detailed audit logging and error classification.
- Least-privilege Microsoft Graph permission configuration.
- Manager assignment.
- Group membership provisioning.
- Improved temporary password delivery procedures.
- Leaver automation for account disabling.
- Automated reporting and remediation.

## 11. Disclaimer

This is an independently developed home-lab project using synthetic employee records.

It was created for educational, practical and professional portfolio purposes.

It has not been deployed in a production enterprise environment.

---

**Project:** 01 - Entra ID Joiner Automation

**Focus:** Identity and Access Management | Microsoft Entra ID | PowerShell Automation

**Next project:** Entra ID Authentication Methods and MFA Security Engineering.

---

# Project 02 — Entra ID Mover Automation

**Technology:** Microsoft Entra ID | Microsoft Graph PowerShell | PowerShell

Simulated an employee transfer from Finance to Security.

**Employee:** Charlie Thompson (EMP0001)

| Attribute | Before | After |
|---|---|---|
| Department | Finance | Security |
| Job Title | Finance Analyst | Security Analyst |

### Implementation

- Retrieved the employee record from simulated HR data.
- Preserved the original HR baseline.
- Retrieved the existing Entra ID account.
- Validated identity using EmployeeID.
- Compared HR and Entra ID attributes.
- Detected changes using PowerShell conditional logic.
- Updated attributes using `Update-MgUser`.
- Independently verified the final Entra ID values.
- Created an audit report.

### Evidence and Script

[View Project 02 Evidence](./Project-02-Mover/Evidence/)

[View Mover PowerShell Script](./Project-02-Mover/Scripts/Invoke-JMLMover.ps1)

[View Project 02 README](./Project-02-Mover/README.md)

**Scope:** Single-employee demonstration using synthetic HR data in a personal lab. Not a production deployment.


---

# Project 03 — Entra ID Password Reset & Microsoft Authenticator Registration

**Technology:** Microsoft Entra ID | Microsoft Graph PowerShell | PowerShell | Microsoft Authenticator

Demonstrated the password setup and secure first-time sign-in process for a new employee.

**Employee:** Oscar (synthetic lab account)

### Implementation

- Generated a temporary password using PowerShell.
- Configured a forced password change at first sign-in.
- Completed the first-time user sign-in.
- Configured Microsoft Authenticator authentication policy.
- Configured the Authenticator registration campaign.
- Registered Microsoft Authenticator for the test user.
- Completed number matching and verified successful sign-in.
- Tested the Self-Service Password Reset (SSPR) process.

### Documentation and Evidence






## Project 04 — Microsoft Entra Conditional Access Security Baseline

Designed an initial Conditional Access security baseline focused on protecting privileged administrator accounts.

**Technologies:** Microsoft Entra ID | Conditional Access | MFA | Authentication Strengths

**Implemented:**
- Global Administrator role targeting.
- All cloud resources targeting.
- MFA grant control.
- Report-only policy evaluation.
- - Reviewed Conditional Access Report-only evaluation results..

**Status:** Initial administrative MFA policy documented and evaluated in Report-only mode. Additional policy areas are planned.

[View Project 04](./Project-04-Conditional-Access-Security-Baseline/)

- [View Project 03 README](./Project-03-Password-Reset-Authenticator/README.md)
- [View Project 03 Evidence](./Project-03-Password-Reset-Authenticator/Evidence/)

**Scope:** Personal Microsoft Entra ID lab using synthetic test data. Not a production deployment.







---

### Project 04.1 — Blocking Legacy Authentication

**Technology:** Microsoft Entra ID | Conditional Access | Sign-in Logs

This exercise focused on blocking older authentication methods to help protect company accounts and cloud resources.

**What I configured:**
- Targeted all cloud resources.
- Selected Exchange ActiveSync clients.
- Selected Other clients.
- Configured the Block access grant control.
- Reviewed the policy configuration and available sign-in activity.

**Testing:** The policy was configured in Report-only mode. No matching legacy authentication activity was found in the sign-in results reviewed. A live blocked legacy sign-in was not demonstrated.

**Status:** Policy configuration documented. Further validation and controlled enforcement remain part of the wider project.

[View Project 04.1 README](./Project-04.1-Block-Legacy-Authentication/README.md)

[View Project 04.1 Evidence](./Project-04.1-Block-Legacy-Authentication/Evidence/)




---

### Project 04.2 — Blocking Access from Outside the UK

**Technology:** Microsoft Entra ID | Conditional Access | Named Locations | NordVPN

Created and tested a location-based Conditional Access policy using a UK named location and a German VPN connection.

**What I demonstrated:**
- Targeted a test user.
- Excluded the approved UK location.
- Evaluated a German VPN sign-in in Report-only mode.
- Enabled the policy and tested enforcement.
- Verified the actual access denial in Entra sign-in logs.

**Result:** The UK sign-in was not blocked by this policy. The German VPN sign-in to Azure Resource Manager was successfully blocked by Conditional Access.

[View Project 04.2 README](./Project-04.2-Block-Non-UK-Access/README.md)

[View Project 04.2 Evidence](./Project-04.2-Block-Non-UK-Access/Evidence/)






---

### Project 04.3 – Phishing-Resistant MFA with FIDO2 Passkeys

**Technology:** Microsoft Entra ID | FIDO2 | Passkeys | Microsoft Authenticator | Temporary Access Pass | Conditional Access

Worked through passkey registration and configured Conditional Access to require phishing-resistant MFA for a selected pilot group.

**What I demonstrated:**
- Created a dedicated FIDO authentication group.
- Used Temporary Access Pass to onboard a test user.
- Registered Microsoft Authenticator and a device-bound passkey.
- Created a Conditional Access policy requiring Phishing-resistant MFA.
- Enabled the policy and tested Charlie's sign-in.
- Reviewed the Conditional Access evaluation and sign-in results.

**Result:** Charlie matched the enabled Conditional Access policy when accessing Azure Resource Manager. The sign-in succeeded and the grant controls were satisfied.

**Note:** Phishing-resistant MFA is an authentication strength, not a FIDO2-only requirement. Other qualifying phishing-resistant methods may also satisfy the policy.

[View Project 04.3 README](./Project-04.3-Phishing-Resistant-MFA-Pilot/README.md) | [View Evidence](./Project-04.3-Phishing-Resistant-MFA-Pilot/Evidence/)




---

### Project 05.1 – Azure RBAC: Storage Access for Florence

**Technology:** Microsoft Azure | Microsoft Entra ID | Azure RBAC | Blob Storage | Security Groups

Built and tested a group-based access model for a storage operations user.

**What I demonstrated:**
- Created a dedicated security group for storage operators.
- Assigned Reader at resource-group scope.
- Created a private Azure Blob container.
- Assigned Storage Blob Data Contributor at container scope.
- Used Microsoft Entra authentication instead of storage account keys.
- Tested upload, download and delete permissions using Florence's account.

**Result:** Florence could view the Azure resources and successfully upload, download and delete documents inside the assigned Blob container.






---

### Project 05.2 – Azure RBAC: Reader Access and Restrictions for Charlie

**Technology:** Microsoft Azure | Microsoft Entra ID | Azure RBAC | Blob Storage | Security Groups

Built and tested a read-only access model for a support analyst using Microsoft Entra security groups.

**What I demonstrated:**
- Created a dedicated Reader security group for Charlie.
- Assigned Reader at resource-group scope.
- Tested storage account visibility using Charlie's account.
- Tested Blob data access using Microsoft Entra authentication.
- Tested an unauthorised Blob upload.
- Tested container creation restrictions.

**Result:** Charlie could view the storage account and its configuration but was denied access to list Blob data, upload files and create new containers.

**What I learned:** Reader permissions provide visibility into Azure resources but do not automatically grant Blob data access or permission to modify infrastructure.

[View Project 05.2 README](./Project-05.2-Charlie-Azure-RBAC-Reader-Restrictions/README.md) | [View Evidence](./Project-05.2-Charlie-Azure-RBAC-Reader-Restrictions/Evidence/)

**What I learned:** Azure resource visibility and Blob data access are separate permissions. Role scope matters when applying least privilege.

[View Project 05.1 README](./Project-05.1-Florence-Storage-Blob-RBAC/README.md) | [View Evidence](./Project-05.1-Florence-Storage-Blob-RBAC/Evidence/)






### Project 05.3 – Microsoft Entra ID PIM: Group-Based Privileged Access

**Status:** Completed

Implemented group-based Privileged Identity Management using Microsoft Entra ID P2.

**What I demonstrated:**
- Role-assignable security group configuration.
- Group-based eligible User Administrator assignment.
- MFA and activation justification requirements.
- Approval-controlled privileged access.
- Just-in-Time role activation and verification.

**Evidence:** Includes implementation screenshots, activation settings, approval workflow and architecture documentation.

[View Project 05.3 – Entra ID PIM](./Project-05.3-Entra-ID-PIM-Group-Based-Privileged-Access/README.md)
