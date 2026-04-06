@echo off
setlocal

set "ROOT=%~dp0"
set "DATA_DIR=%ROOT%local-mariadb-data"
set "CONF_FILE=%DATA_DIR%\my.ini"
set "MARIADB_EXE=C:\Program Files\MariaDB 12.2\bin\mariadbd.exe"

if not exist "%DATA_DIR%" (
  echo Local MariaDB data directory not found: "%DATA_DIR%"
  exit /b 1
)

if not exist "%CONF_FILE%" (
  echo Local MariaDB config not found: "%CONF_FILE%"
  exit /b 1
)

cd /d "%DATA_DIR%"
echo Starting local MariaDB on 127.0.0.1:3306 ...
"%MARIADB_EXE%" --defaults-file="%CONF_FILE%" --console

endlocal
