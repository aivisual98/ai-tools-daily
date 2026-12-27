# Voicebox v0.7.1 — Local AI Voice Studio (Windows Setup Guide)

Run **Voicebox** — an open-source, local-first alternative to ElevenLabs and WisprFlow — right on your Windows machine, **even without an NVIDIA GPU** (CPU-only using Kokoro 82M).

Featured on **AI Tools Daily by GSRP** ([ai-tools-daily](https://github.com/aivisual98/ai-tools-daily)).

> **YouTube Tutorial:** `https://youtu.be/YOUR_VIDEO_ID_HERE` *(coming soon — replace once live)*  
> **YouTube Short:** `https://youtube.com/shorts/YOUR_SHORT_ID_HERE` *(coming soon — replace once live)*  
> **Blog Post:** `https://YOUR_BLOG_URL_HERE` *(coming soon — replace once live)*

---

## Credit & Attribution

- **Original Repository:** [jamiepine/voicebox](https://github.com/jamiepine/voicebox) by Jamie Pine and Voicebox Contributors
- **Verified Commit:** `3448b18eb769349bf64a1e54737aa368a1446678` (Voicebox `v0.7.1`)
- **License:** MIT License (see upstream `LICENSE` in [jamiepine/voicebox](https://github.com/jamiepine/voicebox/blob/main/LICENSE))
- **Model Weights Note:**
  - `Kokoro 82M`: Apache-2.0
  - `k2-fsa/OmniVoice` (used optionally in Colab for zero-shot Telugu cloning): CC-BY-NC (non-commercial) — ungated on Hugging Face

This folder contains our **Windows CPU setup guide, helper scripts, and Google Colab notebook**. To avoid duplicating upstream source code, clone `jamiepine/voicebox` directly using Step 1 below.

---

## What Voicebox Does

- **9 TTS Engines** — Qwen3-TTS, Qwen CustomVoice, Qwen VoiceDesign, LuxTTS, Chatterbox Multilingual, Chatterbox Turbo, HumeAI TADA, **Kokoro 82M**, and **OmniVoice**
- **Voice Cloning & Presets** — zero-shot cloning from short samples, or 50+ preset voices (Kokoro & Qwen CustomVoice)
- **Post-Processing Effects** — Spotify `pedalboard` built-in presets (`Robotic`, `Radio`, `Echo Chamber`, `Deep Voice`)
- **OpenAI-Compatible API** — `POST /v1/audio/speech` and `GET /v1/models`
- **Built-in MCP Server & Stories Editor** — multi-track timeline plus `/mcp` endpoint for local AI agents
- **Language Note:** Voicebox's core profile schema covers 23 languages including English and Hindi (`hi`). **Telugu (`te`) is not yet in the core preset list** — for zero-shot Telugu voice cloning, see the included Colab notebook [`scripts/Voicebox_OmniVoice_Telugu_Clone_Colab.ipynb`](./scripts/Voicebox_OmniVoice_Telugu_Clone_Colab.ipynb) using `k2-fsa/OmniVoice`.

---

## Prerequisites (Windows)

- Windows 10/11 (PowerShell)
- **Git**, **FFmpeg**, **[`uv`](https://docs.astral.sh/uv/)**, and **[`bun`](https://bun.sh/)**
- **Python `3.12`** *(important: upstream `backend/pyproject.toml` strictly pins `requires-python = ">=3.12,<3.13"` because `kokoro`, `misaki`, `numpy<2`, and `numba<0.61` do not support 3.13+; if you prefer Python 3.11 for other tools, `uv` keeps Python 3.12 isolated cleanly inside the venv)*

---

## Step-by-Step Windows Setup (CPU-Friendly)

You can run [`scripts/setup_voicebox.ps1`](./scripts/setup_voicebox.ps1) directly, or follow the exact commands below:

### 1. Clone Upstream Voicebox

```powershell
git clone https://github.com/jamiepine/voicebox.git Voicebox
cd Voicebox
```

### 2. Create Python 3.12 Virtual Environment (`uv`)

```powershell
uv python install 3.12
uv venv --python 3.12 backend\venv
```

### 3. Install CPU PyTorch & Lean Backend Stack

> **Important Bug Fix:** Pin **`torch==2.10.0+cpu`** (and `torchaudio==2.10.0+cpu`). Newer PyTorch builds (`2.16+`) removed `torch.jit.script`, which breaks `kokoro 0.9.4`.

```powershell
uv pip install --python backend\venv\Scripts\python.exe `
  --index-url https://download.pytorch.org/whl/cpu `
  "torch==2.10.0" "torchaudio==2.10.0"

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
```

### 4. Build the React Web UI & Mount Into FastAPI

Copying `web\dist` into `frontend\` lets the backend serve both the API and the Web UI from the **same origin** (avoiding CORS errors / `"The Voicebox engine isn't running"` banners):

```powershell
bun install --ignore-scripts
Push-Location web
bunx --bun vite build
Pop-Location
Copy-Item -Path web\dist -Destination frontend -Recurse -Force
```

### 5. Launch Voicebox

```powershell
backend\venv\Scripts\python.exe -m backend.main --host 127.0.0.1 --port 17493 --data-dir data
```

Open **`http://127.0.0.1:17493`** in your browser!
- Interactive Swagger API Docs: **`http://127.0.0.1:17493/docs`**
- OpenAI-compatible TTS endpoint: **`POST http://127.0.0.1:17493/v1/audio/speech`**

---

## Included Scripts

| File | Purpose |
|---|---|
| [`scripts/setup_voicebox.ps1`](./scripts/setup_voicebox.ps1) | Automated Windows CPU setup script (`uv` Python 3.12 + `torch==2.10.0+cpu` + Kokoro + Web UI build) |
| [`scripts/demo_api.py`](./scripts/demo_api.py) | Minimal portable Python script to test Kokoro TTS, `Deep Voice` / `Radio` `pedalboard` effects, and `POST /v1/audio/speech` |
| [`scripts/Voicebox_OmniVoice_Telugu_Clone_Colab.ipynb`](./scripts/Voicebox_OmniVoice_Telugu_Clone_Colab.ipynb) | Ready-to-run Google Colab T4 notebook for zero-shot Telugu voice cloning with `k2-fsa/OmniVoice` |

---

## Quick Troubleshooting

- **`module 'torch.jit' has no attribute 'script'`** — pin `torch==2.10.0+cpu` and `torchaudio==2.10.0+cpu` (Step 3).
- **`The Voicebox engine isn't running` in Web UI** — ensure `web\dist` is copied into `Voicebox\frontend\` and open `http://127.0.0.1:17493` directly rather than standalone `vite preview`.
- **Slow first generation on CPU** — Kokoro 82M downloads `~313 MB` once on first run; subsequent clips take ~4–20 seconds depending on text length.
- **Python 3.13 / 3.14 install failures** — always use Python `3.12` via `uv venv --python 3.12`.
