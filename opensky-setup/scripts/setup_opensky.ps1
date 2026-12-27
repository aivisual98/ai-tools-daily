# Opensky v0.9.18 — Safe Windows Setup & SHA-256 Verification Script
# Original repository: https://github.com/saadkamal/opensky (MIT License)

param(
    [string]$Version = "v0.9.18",
    [string]$OutDir = "Opensky_Portable"
)

$ErrorActionPreference = "Stop"
$zipName = "Opensky-0.9.18-win-x64.zip"
$expectedHash = "50656742aa6783288046d7771e429aac7331e291744b4d913bd79780607f2b97"

New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

Write-Host "Downloading $zipName and SHA256SUMS from saadkamal/opensky ($Version) ..." -ForegroundColor Cyan
if (Get-Command gh -ErrorAction SilentlyContinue) {
    gh release download $Version -R saadkamal/opensky -p $zipName -p "SHA256SUMS" -D $OutDir --clobber
} else {
    $base = "https://github.com/saadkamal/opensky/releases/download/$Version"
    Invoke-WebRequest -Uri "$base/$zipName" -OutFile "$OutDir\$zipName"
    Invoke-WebRequest -Uri "$base/SHA256SUMS" -OutFile "$OutDir\SHA256SUMS"
}

$actual = (Get-FileHash "$OutDir\$zipName" -Algorithm SHA256).Hash.ToLower()
Write-Host "Expected SHA-256: $expectedHash"
Write-Host "Actual   SHA-256: $actual"
if ($actual -ne $expectedHash) {
    throw "SHA-256 mismatch! Deleting download."
}
Write-Host "SHA-256 VERIFIED OK!" -ForegroundColor Green

$appDir = Join-Path $OutDir "app"
New-Item -ItemType Directory -Force -Path $appDir | Out-Null
Write-Host "Extracting portable Opensky to $appDir ..." -ForegroundColor Cyan
Expand-Archive -Path "$OutDir\$zipName" -DestinationPath $appDir -Force

if (Get-Command ollama -ErrorAction SilentlyContinue) {
    Write-Host "`nInstalled Ollama models:" -ForegroundColor Cyan
    ollama list
    Write-Host "Recommended vision model for Opensky clicking/pointing: ollama pull qwen3-vl:2b-instruct" -ForegroundColor Yellow
} else {
    Write-Host "`nOllama not found. Install from https://ollama.com/download or use 'Keep it on this PC' inside Opensky." -ForegroundColor Yellow
}

Write-Host "`nDone! Launch $appDir\Opensky.exe and press Ctrl+Space anytime." -ForegroundColor Green
