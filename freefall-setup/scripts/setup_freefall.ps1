# Freefall v0.3.2 — Automated Safe Windows Source Setup (Python 3.11 venv via uv)
# Original repository: https://github.com/walidboulanouar/freefall (MIT License)

param(
    [string]$TargetDir = "Freefall"
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path $TargetDir)) {
    Write-Host "Cloning walidboulanouar/freefall into $TargetDir ..." -ForegroundColor Cyan
    git clone https://github.com/walidboulanouar/freefall.git $TargetDir
} else {
    Write-Host "$TargetDir already exists; skipping clone." -ForegroundColor Yellow
}

Push-Location $TargetDir
try {
    Write-Host "Setting up Python 3.11 virtual environment with uv ..." -ForegroundColor Cyan
    uv python install 3.11
    uv venv --python 3.11 .venv

    Write-Host "Installing Freefall editable package ..." -ForegroundColor Cyan
    uv pip install --python ".venv\Scripts\python.exe" -e .

    Write-Host "`nRunning freefall doctor ..." -ForegroundColor Green
    & ".\.venv\Scripts\freefall.exe" doctor
} finally {
    Pop-Location
}

Write-Host "`nSetup complete! Run .\scripts\run_safe_demos.ps1 to test safe Dry-run mode." -ForegroundColor Green
