$ErrorActionPreference = 'SilentlyContinue'

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$dbExe = 'C:\Program Files\MariaDB 12.2\bin\mariadbd.exe'
$dbConfig = Join-Path $root 'local-mariadb-data\my.ini'
$backendDir = Join-Path $root 'backend'
$frontendDir = Join-Path $root 'frontend'

$dbOut = Join-Path $root 'mariadb-watch.out.log'
$dbErr = Join-Path $root 'mariadb-watch.err.log'
$beOut = Join-Path $root 'backend-watch.out.log'
$beErr = Join-Path $root 'backend-watch.err.log'
$feOut = Join-Path $root 'frontend-watch.out.log'
$feErr = Join-Path $root 'frontend-watch.err.log'

function Test-PortOpen {
  param(
    [string]$Host,
    [int]$Port
  )
  try {
    return (Test-NetConnection -ComputerName $Host -Port $Port -WarningAction SilentlyContinue).TcpTestSucceeded
  } catch {
    return $false
  }
}

function Test-HttpOk {
  param(
    [string]$Url
  )
  try {
    $resp = Invoke-WebRequest -Uri $Url -UseBasicParsing -TimeoutSec 4
    return $resp.StatusCode -eq 200
  } catch {
    return $false
  }
}

function Ensure-Db {
  if (Test-PortOpen -Host '127.0.0.1' -Port 3306) {
    return
  }

  if (-not (Test-Path $dbExe)) {
    Write-Host 'MariaDB binary not found. Install MariaDB 12.2 or update keep-lms-running.ps1.'
    return
  }

  if (-not (Test-Path $dbConfig)) {
    Write-Host "DB config missing: $dbConfig"
    return
  }

  Write-Host 'Starting DB...'
  Start-Process -FilePath $dbExe -ArgumentList "--defaults-file=`"$dbConfig`" --console" -WorkingDirectory (Join-Path $root 'local-mariadb-data') -RedirectStandardOutput $dbOut -RedirectStandardError $dbErr | Out-Null
}

function Ensure-Backend {
  if (Test-HttpOk -Url 'http://localhost:5000/health') {
    return
  }

  Write-Host 'Starting backend...'
  Start-Process -FilePath 'cmd.exe' -ArgumentList '/c','npm.cmd start' -WorkingDirectory $backendDir -RedirectStandardOutput $beOut -RedirectStandardError $beErr | Out-Null
}

function Ensure-Frontend {
  if (Test-HttpOk -Url 'http://localhost:3000') {
    return
  }

  Write-Host 'Starting frontend...'
  Start-Process -FilePath 'cmd.exe' -ArgumentList '/c','npm.cmd start' -WorkingDirectory $frontendDir -RedirectStandardOutput $feOut -RedirectStandardError $feErr | Out-Null
}

Write-Host 'LMS watchdog running. Keep this window open.'
Write-Host 'Website: http://localhost:3000'
Write-Host 'Demo login: student@lms.edu / Password@123'
Write-Host ''

while ($true) {
  Ensure-Db
  Start-Sleep -Seconds 2
  Ensure-Backend
  Start-Sleep -Seconds 2
  Ensure-Frontend

  $dbOk = Test-PortOpen -Host '127.0.0.1' -Port 3306
  $beOk = Test-HttpOk -Url 'http://localhost:5000/health'
  $feOk = Test-HttpOk -Url 'http://localhost:3000'
  $time = Get-Date -Format 'HH:mm:ss'
  Write-Host "[$time] db=$dbOk backend=$beOk frontend=$feOk"

  Start-Sleep -Seconds 8
}

