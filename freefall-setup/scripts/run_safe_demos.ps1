# Freefall v0.3.2 — Safe Offline Dry-Run Demos (Zero Real Clicks)
# Original repository: https://github.com/walidboulanouar/freefall (MIT License)

param(
    [string]$TargetDir = "Freefall"
)

$ErrorActionPreference = "Continue"

if (-not (Test-Path "$TargetDir\.venv\Scripts\freefall.exe")) {
    throw "Freefall venv not found at $TargetDir\.venv. Run setup_freefall.ps1 first."
}

Push-Location $TargetDir
try {
    Write-Host "`n=== Demo 1: Environment Check (freefall doctor) ===" -ForegroundColor Cyan
    & ".\.venv\Scripts\freefall.exe" doctor

    Write-Host "`n=== Demo 2: Dry-Run 'scroll down' (zero OS events injected) ===" -ForegroundColor Cyan
    & ".\.venv\Scripts\freefall.exe" run --dry-run --provider fake:demo --decider local --text "scroll down"

    Write-Host "`n=== Demo 3: Dry-Run 'open calculator' (zero OS events injected) ===" -ForegroundColor Cyan
    & ".\.venv\Scripts\freefall.exe" run --dry-run --provider fake:demo --decider local --text "open calculator"

    $latest = Get-ChildItem "runs\*.jsonl" -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending | Select-Object -First 1
    if ($latest) {
        Write-Host "`n=== Replay 6-Clocks Timing Log ($($latest.Name)) ===" -ForegroundColor Green
        & ".\.venv\Scripts\freefall.exe" replay "runs\$($latest.Name)"
    }
} finally {
    Pop-Location
}
