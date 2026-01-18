@echo off
REM Start all microservices in the correct order

echo ========================================
echo Starting Eureka Microservices Project
echo ========================================
echo.

echo [1/4] Starting Eureka Server (Port: 8761)...
start "Eureka Server" cmd /k "cd eureka-server && mvnw.cmd spring-boot:run"
timeout /t 30 /nobreak
echo Eureka Server starting... (waiting 30 seconds)
echo.

echo [2/4] Starting Service One (Port: 8080)...
start "Service One" cmd /k "cd service-one && mvnw.cmd spring-boot:run"
timeout /t 15 /nobreak
echo Service One starting... (waiting 15 seconds)
echo.

echo [3/4] Starting Service Two (Port: 8081)...
start "Service Two" cmd /k "cd service-two && mvnw.cmd spring-boot:run"
timeout /t 15 /nobreak
echo Service Two starting... (waiting 15 seconds)
echo.

echo [4/4] Starting API Gateway (Port: 8082)...
start "API Gateway" cmd /k "cd api-gateway && mvnw.cmd spring-boot:run"
echo API Gateway starting...
echo.

echo ========================================
echo All services are starting!
echo ========================================
echo.
echo Eureka Dashboard: http://localhost:8761
echo API Gateway:      http://localhost:8082
echo Service One:      http://localhost:8080
echo Service Two:      http://localhost:8081
echo.
echo Test via Gateway:
echo   http://localhost:8082/service1/get
echo   http://localhost:8082/service2/get
echo.
echo Press any key to close this window...
pause >nul
