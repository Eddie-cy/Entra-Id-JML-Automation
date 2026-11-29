             
function ed-temp-password {

    $bytes = New-Object byte[] 24

    $rng = [System.Security.Cryptography.RandomNumberGenerator]::Create()

    try {
        $rng.GetBytes($bytes)

        $RandomNumber = [Convert]::ToBase64String($bytes)
    }
    finally {
        $rng.Dispose()
    }

    return $RandomNumber
}

            
            
            
            $ProvisionalResults = @()

                foreach($employee in $Bulkusers){
                
                $upn = $employee.NewUpn

                try{
                $entrauser = Get-MgUser `
                -Filter "userprincipalname eq '$upn'" `
               -Property userprincipalname,id `
               -ErrorAction Stop
            
                if($entrauser.count -gt 0){
                Write-Host "user Already Exist: $upn" -ForegroundColor Yellow

                $ProvisionalResults +=[pscustomobject]@{
                                   Upn =$upn
                                   employeeid = $employee.EmployeeID
                                   Results = "Exist"}

                        continue }

                $password = ed-temp-password

                $PasswordProfile = @{
                password = $password
                forcechangepasswordnextsignin = $true}

               $UsersParameters = @{
               Displayname = $employee.DisplayName
               Givenname = $employee.FirstName
               Surname = $employee.LastName
               userprincipalname = $employee.NewUpn
               Mailnickname = $employee.EmployeeID
               Employeeid = $employee.EmployeeID
               Employeehiredate = [datetime]$employee.StartDate
               Jobtitle = $employee.JobTitle
               Department = $employee.Department
               Accountenabled = $true
               PasswordProfile = $PasswordProfile}

                $entrausers = New-MgUser `
                -BodyParameter $UsersParameters `
                -ErrorAction Stop 
                
                  Write-Host "User Created : $upn" -ForegroundColor Green

                $ProvisionalResults +=[pscustomobject]@{
                              upn = $upn
                              employeeid = $employee.EmployeeID
                              Results = "Created"}}

                 Catch{
                  Write-Host "user provisioning Failed: $upn" -ForegroundColor Red
                  Write-Host $_.Exception.Message}

                  $provisionalResults +=[pscustomobject]@{
                      upn =$upn
                       employeeid = $employee.EmployeeId
                      Results = "Failed"}}

                      $ProvisionalResults | Format-Table -AutoSize
                      
                      
