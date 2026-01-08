# PowerShell script to start the Student Registration App with monitoring

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Student Registration App - Docker Setup" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if Docker is running
Write-Host "Checking Docker status..." -ForegroundColor Yellow
$dockerRunning = docker info 2>&1 | Select-String "Server Version"
if (-not $dockerRunning) {
    Write-Host "❌ Docker is not running. Please start Docker Desktop first." -ForegroundColor Red
    exit 1
}
Write-Host "✅ Docker is running" -ForegroundColor Green
Write-Host ""

# Check if .env file exists
if (-not (Test-Path ".env")) {
    Write-Host "⚠️  Warning: .env file not found" -ForegroundColor Yellow
    Write-Host "Creating .env from template..." -ForegroundColor Yellow
    Write-Host ""
}

# Start all services
Write-Host "Starting all services..." -ForegroundColor Yellow
docker-compose up -d

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "✅ All services started successfully!" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "Access your services at:" -ForegroundColor Cyan
    Write-Host "  📱 Application:  http://localhost:3000" -ForegroundColor White
    Write-Host "  📊 cAdvisor:     http://localhost:8080" -ForegroundColor White
    Write-Host "  📈 Prometheus:   http://localhost:9090" -ForegroundColor White
    Write-Host "  📉 Grafana:      http://localhost:3001" -ForegroundColor White
    Write-Host ""
    Write-Host "Grafana Login:" -ForegroundColor Yellow
    Write-Host "  Username: admin" -ForegroundColor White
    Write-Host "  Password: admin" -ForegroundColor White
    Write-Host ""
    Write-Host "To view logs: docker-compose logs -f" -ForegroundColor Cyan
    Write-Host "To stop:      docker-compose down" -ForegroundColor Cyan
    Write-Host ""
    
    # Wait a moment for containers to start
    Start-Sleep -Seconds 3
    
    # Check container status
    Write-Host "Container Status:" -ForegroundColor Yellow
    docker-compose ps
} else {
    Write-Host ""
    Write-Host "❌ Failed to start services" -ForegroundColor Red
    Write-Host "Check the logs with: docker-compose logs" -ForegroundColor Yellow
}
