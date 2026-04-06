$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $root

Start-Process -FilePath "C:\Program Files\MariaDB 12.2\bin\mariadbd.exe" `
  -ArgumentList "--defaults-file=`"$root\local-mariadb-data\my.ini`" --console" `
  -WorkingDirectory "$root\local-mariadb-data"

Start-Process -FilePath "cmd.exe" -ArgumentList "/c", "npm.cmd start" -WorkingDirectory "$root\backend"
Start-Process -FilePath "cmd.exe" -ArgumentList "/c", "npm.cmd start" -WorkingDirectory "$root\frontend"

Start-Sleep -Seconds 10
Start-Process "http://localhost:3000"
