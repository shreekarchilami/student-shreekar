# PowerShell script to stop all monitoring services

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Stopping Student Registration App" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "Stopping all containers..." -ForegroundColor Yellow
docker-compose down

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "✅ All services stopped successfully!" -ForegroundColor Green
    Write-Host ""
    Write-Host "To remove volumes as well, run:" -ForegroundColor Cyan
    Write-Host "  docker-compose down -v" -ForegroundColor White
} else {
    Write-Host ""
    Write-Host "❌ Failed to stop services" -ForegroundColor Red
}
