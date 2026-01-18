# Start all microservices in the correct order

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Starting Eureka Microservices Project" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "[1/4] Starting Eureka Server (Port: 8761)..." -ForegroundColor Green
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd eureka-server; ./mvnw.cmd spring-boot:run"
Start-Sleep -Seconds 30
Write-Host "Eureka Server starting... (waiting 30 seconds)" -ForegroundColor Yellow
Write-Host ""

Write-Host "[2/4] Starting Service One (Port: 8080)..." -ForegroundColor Green
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd service-one; ./mvnw.cmd spring-boot:run"
Start-Sleep -Seconds 15
Write-Host "Service One starting... (waiting 15 seconds)" -ForegroundColor Yellow
Write-Host ""

Write-Host "[3/4] Starting Service Two (Port: 8081)..." -ForegroundColor Green
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd service-two; ./mvnw.cmd spring-boot:run"
Start-Sleep -Seconds 15
Write-Host "Service Two starting... (waiting 15 seconds)" -ForegroundColor Yellow
Write-Host ""

Write-Host "[4/4] Starting API Gateway (Port: 8082)..." -ForegroundColor Green
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd api-gateway; ./mvnw.cmd spring-boot:run"
Write-Host "API Gateway starting..." -ForegroundColor Yellow
Write-Host ""

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "All services are starting!" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Eureka Dashboard: http://localhost:8761" -ForegroundColor White
Write-Host "API Gateway:      http://localhost:8082" -ForegroundColor White
Write-Host "Service One:      http://localhost:8080" -ForegroundColor White
Write-Host "Service Two:      http://localhost:8081" -ForegroundColor White
Write-Host ""
Write-Host "Test via Gateway:" -ForegroundColor Magenta
Write-Host "  http://localhost:8082/service1/get" -ForegroundColor White
Write-Host "  http://localhost:8082/service2/get" -ForegroundColor White
Write-Host ""
