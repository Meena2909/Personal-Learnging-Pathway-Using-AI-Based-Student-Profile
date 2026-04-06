@echo off
setlocal
set "ROOT=%~dp0"
cd /d "%ROOT%frontend"

echo Starting LMS frontend on http://localhost:3000
echo Keep this window open while using the website.
echo.

npm.cmd start

endlocal
