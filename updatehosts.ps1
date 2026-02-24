# Requires Admin privileges to run

# Defining the IP address and hostname
$ipAddress= "192.168.1.150"
$hostname= "example.com"

# File path to hosts file directory
$filepath= "$env:SystemRoot\System32\drivers\etc\hosts"

# New entry to add
$newEntry="`n# Example Header`n$ipAddress`t$hostname"

# Check if entry exists
if ((Get-Content -Path $filepath -Raw) -notmatch [regex]::Escape($newEntry)) {
    # If entry does not exist, add
    Add-Content -Path $filepath -Value $newEntry -Force
    Write-Host "Entry added: $newEntry"
} else {
    Write-Host "Entry already exists: $newEntry"
}

# Refresh the dns directory
ipconfig /flushdns

# Testing to see if entry added to hosts file
Get-Content $filepath
