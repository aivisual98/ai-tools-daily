# Freefall v0.3.2 — Open-Source Voice & Screen AI Agent (Windows Preview Guide)

Run **Freefall** — an open-source, free alternative to **OpenAI Skydive** that listens to your voice, sees your screen, and clicks/types for you — safely on Windows using **Dry-run mode** and **local Ollama** (or any cloud API).

Featured on **AI Tools Daily by GSRP** ([ai-tools-daily](https://github.com/aivisual98/ai-tools-daily)).

> **YouTube Tutorial:** `https://youtu.be/YOUR_VIDEO_ID_HERE` *(replace once live)*  
> **YouTube Short:** `https://youtube.com/shorts/YOUR_SHORT_ID_HERE` *(replace once live)*  
> **Blog Post:** `https://YOUR_BLOG_URL_HERE` *(replace once live)*

---

## ⚠️ Official Links & Security Notice

- **Official Website:** [freefall.run](https://freefall.run) *(the only official Freefall site)*
- **Official Repository & Releases:** [github.com/walidboulanouar/freefall](https://github.com/walidboulanouar/freefall/releases)
- **Avoid look-alike domains:** `freefall.site`, `freefall.sh`, `freefallcheck.com`, and unofficial forks.
- **Windows Preview Status:** macOS is stable; **Windows and Linux are currently in preview**. The Windows installer (`Freefall-windows-x64.msi`) is **unsigned** — always verify its SHA-256 hash against `SHA256SUMS` from the official release page before installing.

---

## Credit & Attribution

- **Original Repository:** [walidboulanouar/freefall](https://github.com/walidboulanouar/freefall) by Walid Boulanouar and Freefall Contributors
- **Verified Commit:** `f5e19abac1d4d8f6868625b83ff0ccc30ab6e65d` (latest release checked: `v0.3.2` — safety fix release)
- **License:** MIT License (see upstream [`LICENSE`](https://github.com/walidboulanouar/freefall/blob/main/LICENSE))
- **Voice Cloning Notebook Note:** [`scripts/Freefall_OmniVoice_Colab.ipynb`](./scripts/Freefall_OmniVoice_Colab.ipynb) uses `k2-fsa/OmniVoice` (CC-BY-NC, non-commercial) on a free Google Colab T4 GPU for Telugu narration.

This folder contains our **portable Windows preview setup guide, safe Dry-run helper scripts, and Colab narration notebook**. To avoid duplicating upstream source code, clone `walidboulanouar/freefall` directly using Step 1 below.

---

## What Freefall Does (4 Safety Modes)

| Mode | Behavior |
|---|---|
| **Dry-run** *(start here!)* | Plans every click and keystroke, injects **zero** real OS events |
| **Guide** | Explains and points without acting (on-screen drawing is macOS only) |
| **Background** | Acts inside target app via Accessibility while your cursor stays put |
| **Drive** | Uses real mouse and keyboard; moving your mouse takes over immediately |

- **Emergency Stop:** Press **`Esc` twice** within 1 second in any mode to stop everything immediately.
- **v0.3.2 Safety Gate:** Enforces confirmations before sends, deletes, payments, passwords, system restart/shutdown/logout, and permission prompts.

---

## Prerequisites (Windows)

- Windows 10/11 (PowerShell)
- **Git** and **[`uv`](https://docs.astral.sh/uv/)** (or Python `3.11+`)
- *Optional:* **[Ollama](https://ollama.com/)** running locally on `http://localhost:11434/v1` (e.g., `gemma3:4b`) for private local inference

---

## Step-by-Step Windows Setup (From Source — Recommended for Safe Testing)

Run [`scripts/setup_freefall.ps1`](./scripts/setup_freefall.ps1) directly, or follow these exact commands:

### 1. Clone Upstream Freefall

```powershell
git clone https://github.com/walidboulanouar/freefall.git Freefall
cd Freefall
```

### 2. Create Python 3.11 Virtual Environment & Install

```powershell
uv python install 3.11
uv venv --python 3.11 .venv
uv pip install --python .venv\Scripts\python.exe -e .
```

*(Note: Upstream `pyproject.toml` requires Python `>=3.11`.)*

### 3. Check Environment (`freefall doctor`)

```powershell
.venv\Scripts\freefall.exe doctor
```

Verify that:
- `Screen capture` reports **`ok`** (`mss`)
- Local **Ollama** (if running) is detected at `http://localhost:11434/v1`
- If no safety-checker API key is set, Freefall safely falls back to the offline **`local`** checker

### 4. Run Safe Dry-Run Demos (Zero Real Clicks!)

```powershell
# Demo 1: Offline fake:demo dry-run
.venv\Scripts\freefall.exe run --dry-run --provider fake:demo --decider local --text "scroll down"

# Demo 2: Another offline command plan
.venv\Scripts\freefall.exe run --dry-run --provider fake:demo --decider local --text "open calculator"

# Demo 3: Inspect the JSONL replay & 6-clocks timing log
.venv\Scripts\freefall.exe replay runs\<session_file>.jsonl

# Optional: Try dry-run with local Ollama (replace with your installed model)
.venv\Scripts\freefall.exe run --dry-run --provider ollama:gemma3:4b --decider local --text "scroll down"
```

---

## Alternative: Official Windows Preview MSI (`v0.3.2`)

1. Download `Freefall-windows-x64.msi` and `SHA256SUMS` from [official Releases](https://github.com/walidboulanouar/freefall/releases/latest).
2. Verify the SHA-256 hash before installing:
   ```powershell
   (Get-FileHash Freefall-windows-x64.msi -Algorithm SHA256).Hash
   Select-String -Path SHA256SUMS -Pattern Freefall-windows-x64.msi -SimpleMatch
   ```
3. Launch safely in Demo mode first:
   ```powershell
   freefall-brain.cmd --provider fake:demo --decider local
   freefall-windows --fake --text hi
   ```

---

## Included Scripts

| File | Purpose |
|---|---|
| [`scripts/setup_freefall.ps1`](./scripts/setup_freefall.ps1) | Clones `walidboulanouar/freefall`, creates Python 3.11 `.venv` via `uv`, installs editable package, and runs `freefall doctor` |
| [`scripts/run_safe_demos.ps1`](./scripts/run_safe_demos.ps1) | Runs 3 safe offline Dry-run demos + `freefall replay` and logs results cleanly |
| [`scripts/Freefall_OmniVoice_Colab.ipynb`](./scripts/Freefall_OmniVoice_Colab.ipynb) | Ready-to-run Google Colab T4 notebook for cloning Telugu narration using `k2-fsa/OmniVoice` |

---

## Quick Troubleshooting

- **Windows SmartScreen warning on `.msi`** — Expected while the Windows preview installer is unsigned; always verify `SHA256SUMS` first.
- **`OPENROUTER_API_KEY is NOT set` in `freefall doctor`** — Normal when testing offline without paid API keys; pass `--provider fake:demo` or `--provider ollama:<model>` and `--decider local`.
- **`Input injection limited`** — Live control over administrator/elevated Windows apps requires running the terminal as administrator (not needed for Dry-run mode).
- **Space in folder path when using `uv pip install -e`** — Run `Push-Location Freefall` first and use `-e .`.
