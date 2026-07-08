# Stop on error
$ErrorActionPreference = "Stop"

Write-Host "===================================================" -ForegroundColor Yellow
Write-Host "  Pushing Bakery (Static Site) to GitHub" -ForegroundColor Yellow
Write-Host "===================================================" -ForegroundColor Yellow
Write-Host ""

Write-Host "[1/5] Initializing Git repository..." -ForegroundColor Cyan
if (-not (Test-Path .git)) {
    git init
}

Write-Host ""
Write-Host "[2/5] Adding all files to staging..." -ForegroundColor Cyan
git add .

Write-Host ""
Write-Host "[3/5] Committing changes..." -ForegroundColor Cyan
git commit -m "Initial commit of static Bakery website"

Write-Host ""
Write-Host "[4/5] Setting branch and remote origin..." -ForegroundColor Cyan
git branch -M main
git remote remove origin 2>$null
git remote add origin https://github.com/shadab7264/Bakery2.git

Write-Host ""
Write-Host "[5/5] Pushing to GitHub..." -ForegroundColor Cyan
git push -u origin main --force

Write-Host ""
Write-Host "===================================================" -ForegroundColor Green
Write-Host "  Finished pushing successfully!" -ForegroundColor Green
Write-Host "===================================================" -ForegroundColor Green
