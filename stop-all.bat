@echo off
REM Stop all microservices

echo ========================================
echo Stopping all microservices...
echo ========================================
echo.

echo Stopping Java processes on ports 8761, 8080, 8081, 8082...
for /f "tokens=5" %%a in ('netstat -aon ^| findstr :8761') do taskkill /F /PID %%a 2>nul
for /f "tokens=5" %%a in ('netstat -aon ^| findstr :8080') do taskkill /F /PID %%a 2>nul
for /f "tokens=5" %%a in ('netstat -aon ^| findstr :8081') do taskkill /F /PID %%a 2>nul
for /f "tokens=5" %%a in ('netstat -aon ^| findstr :8082') do taskkill /F /PID %%a 2>nul

echo.
echo All services stopped!
echo.
pause
