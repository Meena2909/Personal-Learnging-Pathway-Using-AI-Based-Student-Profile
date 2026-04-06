@echo off
setlocal
set "ROOT=%~dp0"

echo Starting LMS in safe order: DB ^> Backend ^> Frontend...
echo.

start "LMS Local DB" cmd /k "cd /d \"%ROOT%\" && start-db-local.cmd"
echo Waiting for DB on 127.0.0.1:3306 ...
powershell -NoProfile -Command "$ok=$false; for($i=0;$i -lt 40;$i++){ try { if((Test-NetConnection -ComputerName 127.0.0.1 -Port 3306 -WarningAction SilentlyContinue).TcpTestSucceeded){ $ok=$true; break } } catch {}; Start-Sleep -Milliseconds 750 }; if(-not $ok){ exit 1 }"
if errorlevel 1 (
  echo DB did not start in time. Keep DB window open and run this file again.
  exit /b 1
)

start "LMS Backend" cmd /k "cd /d \"%ROOT%backend\" && npm.cmd start"
echo Waiting for backend health...
powershell -NoProfile -Command "$ok=$false; for($i=0;$i -lt 40;$i++){ try { $r=Invoke-WebRequest -Uri 'http://localhost:5000/health' -UseBasicParsing -TimeoutSec 3; if($r.StatusCode -eq 200){ $ok=$true; break } } catch {}; Start-Sleep -Milliseconds 750 }; if(-not $ok){ exit 1 }"
if errorlevel 1 (
  echo Backend did not become healthy in time.
  echo Check the "LMS Backend" window for errors.
  exit /b 1
)

start "LMS Frontend" cmd /k "cd /d \"%ROOT%frontend\" && npm.cmd start"

echo Frontend link: http://localhost:3000
echo.
echo Keep all 3 windows open while using LMS.
echo Demo login: student@lms.edu / Password@123

endlocal
