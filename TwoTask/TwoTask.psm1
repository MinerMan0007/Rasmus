# Laeme funktsioonid sisse alamkaustast
. "$PSScriptRoot\Function\Task01.ps1"
. "$PSScriptRoot\Function\Task02.ps1"

# Teeme funktsioonid kättesaadavaks
Export-ModuleMember -Function Task01, Task02