[cmdletbinding()]
param
(
    $TenantId,
    $ClientId,
    $ClientSecret,
    $DeviceId
)

# Import Modules
Import-Module Microsoft.Graph.Authentication
Import-Module LAPS

# Convert Client Secret to Secure String and Create Credential Object
$SecuretClientSecret = ConvertTo-SecureString $ClientSecret -AsPlainText -Force
$SecureClientCredential = New-Object -TypeName System.Management.Automation.PSCredential -ArgumentList $ClientId, $SecuretClientSecret

# Connect to Microsoft Graph
Connect-MgGraph -TenantId $TenantId -ClientSecretCredential $SecureClientCredential -NoWelcome | Out-Null

# Get LAPS Password and Copy to Clipboard
$LapsPassword = Get-LapsAADPassword -DeviceIds $DeviceId -IncludePasswords -AsPlainText
$LapsPassword.Password | Set-Clipboard

# Disconnect from Microsoft Graph
Disconnect-MgGraph