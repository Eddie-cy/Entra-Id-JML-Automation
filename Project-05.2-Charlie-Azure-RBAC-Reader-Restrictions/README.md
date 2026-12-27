# Project 05.2 – Azure RBAC: Reader Access and Restrictions for Charlie

## Overview

In this project, I continued working with Azure RBAC using Charlie as my test user.

After setting up Florence's storage access in Project 05.1, I wanted to test what happens when another employee is given a lower level of access.

I used Charlie as a support analyst who needs to view Azure resources but should not have access to departmental documents or permission to make infrastructure changes.

The main objective was to understand how Azure Reader permissions work and how to test access restrictions properly.

## Business Scenario

Imagine Charlie works in an IT support team.

His responsibilities include:
- Viewing Azure resource configurations.
- Checking resource status.
- Investigating basic issues.
- Supporting troubleshooting activities.

However, Charlie should not be able to upload company documents, read departmental Blob data or create new storage containers.

I used this scenario to demonstrate least-privilege access.

## Environment

- Microsoft Azure
- Microsoft Entra ID
- Azure RBAC
- Azure Blob Storage
- Microsoft Entra Security Groups

**Test user:** Charlie (lab account)

**Security group:** `RBAC-READER-GROUP`

**Role:** Reader

**Resource group:** `RBAC-PIM-LAB-RG`

**Storage account:** `storage779`

**Container:** `department-documents`

## Access Design

I created a security group for Charlie rather than assigning the role directly to his user account.

The group was assigned the Azure Reader role at resource-group scope.

| Setting | Configuration |
|---|---|
| Principal | RBAC-READER-GROUP |
| Role | Reader |
| Scope | RBAC-PIM-LAB-RG |
| Assignment type | Active |
| Duration | Permanent |

This means Charlie can view resources within the lab resource group but cannot modify them through the Reader role.

An important point is that this assignment applies across the resource group, not just to the storage account.

## Implementation

### 1. Created the Reader security group

Used a dedicated Microsoft Entra security group and added Charlie as a member.

This makes access easier to manage when employees join, leave or change responsibilities.

### 2. Assigned the Reader role

Assigned Reader to `RBAC-READER-GROUP` at the `RBAC-PIM-LAB-RG` resource group scope.

I used a group-based assignment instead of assigning permissions directly to Charlie.

### 3. Tested resource visibility

Signed in using Charlie's account and opened the existing Azure Storage Account.

Charlie could view the storage account overview and its configuration.

This confirmed that the Reader assignment was working.

### 4. Tested Blob data access

I then opened the private `department-documents` container.

The initial portal attempt used Access key authentication and returned an authorisation error.

I switched to Microsoft Entra user authentication and repeated the test.

Charlie received an authorisation error when attempting to list the Blob data.

This was important because it confirmed that Reader alone did not provide the required Blob data permissions.

### 5. Tested upload restrictions

I attempted to upload a test document while signed in as Charlie.

Azure returned:

`Forbidden`

The upload operation was not permitted.

### 6. Tested container creation restrictions

I also attempted to create a new storage container using Charlie's account.

Azure denied the operation.

This demonstrated that Charlie could inspect the existing resources but could not create new containers with his Reader permission.

## Testing and Results

| Test | Expected result | Actual result |
|---|---|---|
| View storage account | Allowed | Passed |
| View resource configuration | Allowed | Passed |
| List Blob data using Entra ID | Denied | Passed |
| Upload Blob data | Denied | Passed |
| Create a new container | Denied | Passed |

## What I Learned

This project helped me understand that Azure resource permissions and Blob data permissions are different.

Reader allows a user to view Azure resources, but it does not automatically grant permission to read or modify the actual files stored in Blob Storage.

I also learned that testing access using the correct authentication method is important.

The first access error involved storage account key authorisation. I switched to Microsoft Entra authentication and repeated the test so I could properly demonstrate the data access restriction.

Another important lesson was understanding the scope of a role assignment.

A role assigned at resource-group scope can be inherited by resources within that group. This is useful, but it also means the scope must be chosen carefully.

## Security Considerations

This was a hands-on home lab, not a production deployment.

The tests were carried out using separate user accounts and security groups to demonstrate different access levels.

In a production environment, role assignments would also need regular reviews, monitoring, approval processes and appropriate access governance.

## Evidence

The Evidence folder contains screenshots showing:

1. Charlie's Reader security group membership.
2. Reader role assignment.
3. Confirmed role assignment.
4. Blob data access denied using Microsoft Entra authentication.
5. Blob upload denied.
6. Successful read-only access to the storage account.
7. Container creation denied.

## Final Outcome

I successfully configured and tested a Reader access model for Charlie.

Charlie could view the Azure resources but could not list departmental Blob data, upload a document or create another container.

This project helped me understand how to apply least-privilege access and, more importantly, how to prove that the permissions work as expected.
