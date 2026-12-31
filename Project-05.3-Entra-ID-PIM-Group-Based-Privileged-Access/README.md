# Project 05.3 – Microsoft Entra ID PIM: Group-Based Privileged Access

## 1. Project Overview

This project demonstrates how Microsoft Entra Privileged Identity Management (PIM) can be used to control administrative access through group-based role assignments.

The objective was to avoid giving administrators permanent active permissions and instead allow them to request privileged access when required.

I built and tested this scenario using a Microsoft Entra ID P2 lab environment.

## 2. Business Scenario

An organisation has two IT administrators who occasionally need to manage user accounts.

Rather than assigning the User Administrator role directly to each administrator, the organisation wants to manage privileged access through a dedicated security group.

The administrators should be eligible for the role and must go through an activation and approval process before receiving active permissions.

## 3. Lab Environment

| Component | Configuration |
|---|---|
| Platform | Microsoft Entra ID |
| Feature | Privileged Identity Management |
| Licence | Microsoft Entra ID P2 |
| Group | PIM-Entra-Eligible-Admins |
| Group type | Security |
| Membership | Assigned |
| Test users | Oscar Hall and Charlie Thompson |
| Directory role | User Administrator |
| Assignment scope | Directory |
| Assignment type | Eligible |

## 4. Implementation

### Step 1 – Create a Role-Assignable Security Group

Created a dedicated security group named:

`PIM-Entra-Eligible-Admins`

Enabled the option allowing Microsoft Entra directory roles to be assigned to the group.

Added Oscar Hall and Charlie Thompson as members.

### Step 2 – Configure Group-Based PIM Assignment

Assigned the User Administrator directory role to the security group through Microsoft Entra PIM.

Configured the assignment as eligible rather than permanently active.

This allows the group to activate its privileged role when required.

### Step 3 – Review Activation Security Settings

Reviewed the existing User Administrator PIM role settings.

The configuration included:

- Maximum activation duration: 2 hours 30 minutes.
- Azure MFA required on activation.
- Business justification required.
- Approval required.
- Two configured approvers.

These settings provide additional controls over privileged role activation.

### Step 4 – Test Role Eligibility

Signed in using Oscar's account.

Verified that the User Administrator role appeared under eligible assignments.

Confirmed that the membership type was Group.

### Step 5 – Test the Approval Workflow

Oscar submitted a request to activate the User Administrator role.

Signed in using a separate administrator account and accessed the PIM approval requests page.

Located Oscar's pending activation request and approved it.

### Step 6 – Verify Successful Activation

Returned to Oscar's account and checked the Active assignments section.

Confirmed that the User Administrator role appeared with:

- Directory scope.
- Group membership.
- Activated state.

This demonstrated that the group-based eligible assignment and approval workflow were functioning.

## 5. Security Concepts Demonstrated

- Privileged Identity Management.
- Group-based directory-role assignment.
- Eligible versus active role assignments.
- Just-in-Time privileged access.
- Multi-factor authentication.
- Activation justification.
- Approval workflows.
- Least-privilege administration.
- Privileged access verification.

## 6. Testing Results

| Test | Result |
|---|---|
| Create role-assignable group | Successful |
| Add Oscar and Charlie | Successful |
| Assign User Administrator to group | Successful |
| Configure eligible assignment | Successful |
| Verify Oscar's eligibility | Successful |
| Submit activation request | Successful |
| Approve activation request | Successful |
| Verify active role | Successful |
| Test actual user modification permissions | Not completed |

## 7. Lessons Learned

This project helped me understand the difference between assigning an eligible privileged role and granting someone permanent active administrative access.

I also learned how group-based role assignments can simplify privileged access management when multiple administrators require similar permissions.

Another important lesson was that PIM is not just about assigning roles. It is also about controlling when permissions become active, who approves requests and how privileged activity can be audited.

## 8. Evidence

Screenshots documenting the implementation and testing process are stored in:

`Evidence/Screenshots/`

The evidence includes group creation, role assignment, PIM settings, eligibility verification, activation requests, approval and successful activation.

## 9. Project Limitations

This was a controlled home-lab implementation using test accounts.

Although successful activation was verified, a separate test of actual user modification permissions was not completed.

The project should therefore be considered a demonstration of group-based PIM configuration and activation workflows, not a complete production deployment.

## 10. Technologies Used

- Microsoft Entra ID
- Microsoft Entra Privileged Identity Management
- Microsoft Entra ID P2
- Role-Assignable Security Groups
- User Administrator Directory Role

---

**Project status:** Configuration and activation testing completed.

**Portfolio:** Microsoft Entra ID and Azure IAM Engineering
