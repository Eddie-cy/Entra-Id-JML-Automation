# Project 05.1 – Azure RBAC: Storage Access for Florence

## Overview

In this project, I worked on Azure RBAC using a realistic business scenario.

I wanted to understand how to give employees access to the resources and data they need without giving them more permissions than necessary.

I used Florence as my test user and created an Azure Storage Account with a private Blob container.

The main objective was to separate resource-level permissions from data-level permissions.

## Business scenario

Imagine Florence works in a company's storage operations team.

She needs to:
- View the Azure Storage Account.
- Access departmental documents.
- Upload documents.
- Download and read documents.
- Delete documents when required.

However, she does not need permission to administer the whole Azure subscription or change the storage infrastructure.

I used this scenario to build and test a least-privilege access model.

## Environment

- Microsoft Azure
- Microsoft Entra ID
- Azure RBAC
- Azure Storage Account
- Azure Blob Storage
- Microsoft Entra security groups

**Test user:** Florence

**Resource group:** `RBAC-PIM-LAB-RG`

**Storage account:** `storage779`

**Container:** `department-documents`

**Region:** East US

**Storage configuration:** Standard, StorageV2, LRS

## Access design

I used a security group for Florence rather than assigning the role directly to her account.

| Scope | Role | Purpose |
|---|---|---|
| Resource group | Reader | View the storage account and its configuration |
| department-documents container | Storage Blob Data Contributor | Read, upload and delete Blob data |

This separates two different permission areas.

Reader provides visibility into Azure resources, but does not grant access to the contents of Blob containers.

Storage Blob Data Contributor provides the data permissions required for Florence's work within the assigned container.

## Storage account security

I configured the storage account with the following settings:

- Standard performance.
- Locally redundant storage (LRS).
- Microsoft-managed encryption keys.
- Secure transfer required.
- Minimum TLS version 1.2.
- Anonymous Blob access disabled.
- Storage account key access disabled.
- Microsoft Entra authentication used for Blob operations.
- Blob and container soft delete enabled.
- Seven-day retention configured.
- Public network access enabled for this temporary lab.
- No private endpoint configured.

I kept the configuration simple to avoid unnecessary services and costs.

The container was created with private access. It was not configured for anonymous public access.

## Implementation

### 1. Created the storage environment

Created a dedicated resource group and deployed an Azure Storage Account.

I configured the account for standard Blob Storage rather than using a premium storage configuration.

### 2. Created the departmental container

Created the `department-documents` container with anonymous access set to Private.

This gave us a real resource on which to test data permissions.

### 3. Configured Florence's resource-level access

Created a dedicated Storage Operators security group and added Florence.

Assigned the Azure Reader role to the group at resource-group scope.

This allowed Florence to view the storage account without giving her permission to modify the resource.

### 4. Configured Florence's Blob data access

Assigned Storage Blob Data Contributor to the Storage Operators group at the `department-documents` container scope.

This gave Florence the data permissions required for her job.

The assignment was scoped to the departmental container instead of the entire subscription.

## Testing and results

I signed in as Florence and tested the permissions.

| Test | Expected behaviour | Result |
|---|---|---|
| View storage account | Read-only visibility | Passed |
| Open department-documents | Access container | Passed |
| Upload test document | Write Blob data | Passed |
| Download test document | Read Blob data | Passed |
| Delete test document | Delete Blob data | Passed |

For the upload test, I used:

`Florence-Test-Rbac.txt`

The document was successfully uploaded and downloaded.

I also tested the delete operation. Azure moved the deleted Blob into its soft-deleted state, allowing recovery during the configured retention period.

## What I learned

This project helped me understand an important difference in Azure RBAC.

Giving someone Reader access to a storage account does not automatically give them permission to read the files inside Blob Storage.

Azure management-plane access and data-plane access are different.

I also learned why assigning permissions at a specific resource scope is important.

Instead of giving Florence access across the subscription, I used a security group and assigned the required data role at the container scope.

This makes access easier to manage and reduces unnecessary permissions.

## Security considerations

This was a home lab, not a production deployment.

Public network access was enabled from all networks to make testing possible without deploying a private endpoint. Authentication and authorisation were still required, and anonymous Blob access remained disabled.

For a production environment, network restrictions, private connectivity, monitoring, access reviews and operational approval processes would need to be assessed.

## Evidence

The Evidence folder contains screenshots showing:

1. Storage account configuration.
2. Storage account security settings.
3. Successful storage account deployment.
4. Private Blob container creation.
5. Administrator Blob access testing.
6. Florence's Reader role assignment.
7. Florence's resource visibility.
8. Florence's Blob data role assignment.
9. Successful Blob upload.
10. Successful Blob download.
11. Blob deletion and soft-delete behaviour.

## Final outcome

I successfully built and tested a group-based Azure RBAC access model for Florence.

She could view the storage account using Reader and manage Blob data within the departmental container using Storage Blob Data Contributor.

The main lesson was understanding how to separate resource permissions from data permissions and apply each at the correct scope.

This is the type of access design I want to become confident with as I continue developing my Azure and IAM skills.
