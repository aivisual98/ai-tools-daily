# Automated Windows CPU Setup for Voicebox v0.7.1 (Kokoro 82M + Web UI)
# Upstream repo: https://github.com/jamiepine/voicebox (MIT License)

param(
    [string]$TargetDir = "Voicebox"
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path "$TargetDir\.git")) {
    Write-Host "Cloning jamiepine/voicebox into $TargetDir ..." -ForegroundColor Cyan
    git clone https://github.com/jamiepine/voicebox.git $TargetDir
} else {
    Write-Host "Repository already exists at $TargetDir" -ForegroundColor Yellow
}

Push-Location $TargetDir
try {
    Write-Host "Ensuring Python 3.12 via uv ..." -ForegroundColor Cyan
    uv python install 3.12
    if (-not (Test-Path "backend\venv\Scripts\python.exe")) {
        uv venv --python 3.12 backend\venv
    }

    Write-Host "Installing torch==2.10.0+cpu & torchaudio==2.10.0+cpu (required for Kokoro torch.jit.script) ..." -ForegroundColor Cyan
    uv pip install --python backend\venv\Scripts\python.exe `
        --index-url https://download.pytorch.org/whl/cpu `
        "torch==2.10.0" "torchaudio==2.10.0"

    Write-Host "Installing Voicebox core backend + Kokoro 82M + pedalboard ..." -ForegroundColor Cyan
    uv pip install --python backend\venv\Scripts\python.exe `
        "fastapi>=0.109.0" "uvicorn[standard]>=0.27.0" "pydantic>=2.5.0" `
        "sqlalchemy>=2.0.0" "alembic>=1.13.0" `
        "transformers>=4.36.0,<=4.57.6" "accelerate>=0.26.0" "huggingface_hub>=0.20.0" `
        "kokoro>=0.9.4" "misaki[en]>=0.9.4" `
        "https://github.com/explosion/spacy-models/releases/download/en_core_web_sm-3.8.0/en_core_web_sm-3.8.0-py3-none-any.whl" `
        "librosa>=0.10.0" "soundfile>=0.12.0" "numpy>=1.24.0,<2.0" "numba>=0.60.0,<0.61.0" `
        "pedalboard>=0.9.0,<0.9.21" "pydub" "httpx>=0.27.0" "sse-starlette>=2.0" `
        "opentelemetry-api>=1.20.0,<1.46" "python-multipart>=0.0.6" "Pillow>=11.0.0" `
        "onnxruntime>=1.20" "python-stretch>=0.3.1" "pyloudnorm" "fastmcp>=3.0,<4.0"

    Write-Host "Building React Web UI with bun ..." -ForegroundColor Cyan
    bun install --ignore-scripts
    Push-Location web
    bunx --bun vite build
    Pop-Location

    if (Test-Path "frontend") { Remove-Item "frontend" -Recurse -Force }
    Copy-Item -Path "web\dist" -Destination "frontend" -Recurse -Force

    Write-Host "`nSetup complete! Start Voicebox with:" -ForegroundColor Green
    Write-Host "  cd $TargetDir" -ForegroundColor White
    Write-Host "  backend\venv\Scripts\python.exe -m backend.main --host 127.0.0.1 --port 17493 --data-dir data" -ForegroundColor White
    Write-Host "Then open: http://127.0.0.1:17493" -ForegroundColor Green
} finally {
    Pop-Location
}
