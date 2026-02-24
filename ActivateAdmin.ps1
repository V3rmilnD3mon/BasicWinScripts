#Activate to allow running Powershell scripts
Get-ExecutionPolicy

if (Get-ExecutionPolicy -notmatch "RemoteSigned"){
    Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned
}

