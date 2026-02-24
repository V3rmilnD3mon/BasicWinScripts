#Activate to allow running Powershell scripts
Get-ExecutionPolicy

# Check condition - switch to allow PS1 to run elevated scripts
if (Get-ExecutionPolicy -notmatch "RemoteSigned"){
    Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned
}


