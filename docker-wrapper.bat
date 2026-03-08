@echo off
set DOCKER_DESKTOP="C:\Program Files\Docker\Docker\Docker Desktop.exe"
set TIMEOUT=60

docker.exe info >nul 2>&1
if %errorlevel%==0 goto :run

echo Starting Docker Desktop...
start "" %DOCKER_DESKTOP%

set ELAPSED=0
:wait_loop
docker.exe info >nul 2>&1
if %errorlevel%==0 goto :ready
if %ELAPSED% GEQ %TIMEOUT% (
    echo Error: Docker failed to start within %TIMEOUT%s
    exit /b 1
)
timeout /t 2 /nobreak >nul
set /a ELAPSED+=2
echo Waiting for Docker... (%ELAPSED%/%TIMEOUT%)
goto :wait_loop

:ready
echo Docker is ready!

:run
docker.exe %*