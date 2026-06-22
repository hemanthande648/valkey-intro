# Windows PowerShell startup script for AgentForge

# 1. Start Valkey Docker container
Write-Host "--------------------------------------------------" -ForegroundColor Cyan
Write-Host "1. Starting Valkey Backend via Docker Compose..." -ForegroundColor Cyan
Write-Host "--------------------------------------------------" -ForegroundColor Cyan
docker compose up -d

if ($LASTEXITCODE -ne 0) {
    Write-Host "Error: Failed to start Valkey Docker container." -ForegroundColor Red
    Exit 1
}

# Wait for Valkey to start
Start-Sleep -Seconds 2

# 2. Start FastAPI Backend in a new window
Write-Host ""
Write-Host "--------------------------------------------------" -ForegroundColor Cyan
Write-Host "2. Starting FastAPI Backend Server..." -ForegroundColor Cyan
Write-Host "--------------------------------------------------" -ForegroundColor Cyan
Start-Process powershell.exe -ArgumentList "-NoExit", "-Command", "cd backend; .venv\Scripts\python -m uvicorn app:app --host 0.0.0.0 --port 8000 --reload"

# 3. Start React Frontend in a new window
Write-Host ""
Write-Host "--------------------------------------------------" -ForegroundColor Cyan
Write-Host "3. Starting React Frontend Developer Server..." -ForegroundColor Cyan
Write-Host "--------------------------------------------------" -ForegroundColor Cyan
Start-Process powershell.exe -ArgumentList "-NoExit", "-Command", "cd frontend; npm run dev"

Write-Host ""
Write-Host "==================================================" -ForegroundColor Green
Write-Host "   AgentForge Application Started Successfully!"    -ForegroundColor Green
Write-Host "==================================================" -ForegroundColor Green
Write-Host " - Frontend Dashboard:  http://localhost:5173"      -ForegroundColor Yellow
Write-Host " - FastAPI Backend API: http://localhost:8000"      -ForegroundColor Yellow
Write-Host " - Swagger API Docs:    http://localhost:8000/docs" -ForegroundColor Yellow
Write-Host "==================================================" -ForegroundColor Green
Write-Host "Close the spawned PowerShell windows to stop servers." -ForegroundColor Gray
