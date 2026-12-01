
# ==========================================================
# PROJECT 02 - ENTRA ID MOVER AUTOMATION
# Microsoft Graph PowerShell
# Single employee demonstration
# ==========================================================

# STEP 1 - SELECT EMPLOYEE FROM HR DATA

$Mover = $BulkUsers |
    Where-Object { $_.EmployeeID -eq "EMP0001" } |
    Select-Object *

# STEP 2 - SIMULATE APPROVED HR CHANGES

$Mover.Department = "Security"
$Mover.JobTitle = "Security Analyst"

# STEP 3 - RETRIEVE EXISTING ENTRA ACCOUNT

$EntraUser = Get-MgUser `
    -UserId $Mover.NewUpn `
    -Property Id,DisplayName,UserPrincipalName,EmployeeId,Department,JobTitle

# STEP 4 - VALIDATE EMPLOYEE IDENTITY
