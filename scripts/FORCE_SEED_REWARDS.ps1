# Force Seed Rewards - PowerShell Script
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "FORCE SEED REWARDS" -ForegroundColor Yellow
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "WARNING: This will DELETE all existing rewards" -ForegroundColor Red
Write-Host "and re-seed with default rewards!" -ForegroundColor Red
Write-Host ""
Write-Host "Press Ctrl+C to cancel, or any key to continue..." -ForegroundColor Yellow
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location "$scriptDir\backend"

if (-not (Test-Path "force_seed_rewards.py")) {
    Write-Host "ERROR: force_seed_rewards.py not found!" -ForegroundColor Red
    Write-Host "Current directory: $(Get-Location)" -ForegroundColor Yellow
    pause
    exit 1
}

Write-Host ""
Write-Host "Running force seed..." -ForegroundColor Green
Write-Host ""

python force_seed_rewards.py

if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "ERROR: Force seed failed" -ForegroundColor Red
    pause
    exit 1
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Force seed completed!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "IMPORTANT: Restart backend now!" -ForegroundColor Yellow
Write-Host ""
pause

