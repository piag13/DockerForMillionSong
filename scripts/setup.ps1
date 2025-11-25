# PowerShell setup script for Windows

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "Database Optimization Project Setup" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan

# Check if Docker is installed
try {
    docker --version | Out-Null
    Write-Host "Docker found" -ForegroundColor Green
} catch {
    Write-Host "Error: Docker is not installed. Please install Docker Desktop first." -ForegroundColor Red
    exit 1
}

# Check if Docker Compose is installed
try {
    docker-compose --version | Out-Null
    Write-Host "Docker Compose found" -ForegroundColor Green
} catch {
    Write-Host "Error: Docker Compose is not installed." -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "1. Creating .env file (if not exists)..." -ForegroundColor Yellow
if (-not (Test-Path .env)) {
    if (Test-Path .env.example) {
        Copy-Item .env.example .env
        Write-Host "   Created .env from .env.example" -ForegroundColor Gray
        Write-Host "   Please edit .env to set your password" -ForegroundColor Yellow
    } else {
        Write-Host "   .env.example not found, using default values" -ForegroundColor Gray
    }
} else {
    Write-Host "   .env file already exists" -ForegroundColor Gray
}

Write-Host ""
Write-Host "2. Starting Docker containers..." -ForegroundColor Yellow
docker-compose up -d

Write-Host ""
Write-Host "3. Waiting for database to be ready..." -ForegroundColor Yellow
Start-Sleep -Seconds 5

Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "Setup complete!" -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host "  1. Connect to database:"
Write-Host "     docker exec -it db_optimization_postgres psql -U postgres -d music_db" -ForegroundColor Gray
Write-Host ""
Write-Host "  2. Run queries:"
Write-Host "     \i queries/th1_where_simple.sql" -ForegroundColor Gray
Write-Host "     \i queries/th1_where_complex.sql" -ForegroundColor Gray
Write-Host "     \i queries/th1_where_optimize.sql" -ForegroundColor Gray
Write-Host "     (và các file khác trong thư mục queries/)" -ForegroundColor Gray
Write-Host ""
Write-Host "To stop the database: docker-compose down" -ForegroundColor Gray
Write-Host ""
