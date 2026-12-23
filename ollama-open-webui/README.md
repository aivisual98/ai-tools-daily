# Ollama + Open WebUI (Windows Setup)

Run open-source Large Language Models (LLMs) completely locally on Windows using **Ollama** and **Open WebUI** — no paid API keys or cloud inference required.

Part of [ai-tools-daily](https://github.com/aivisual98/ai-tools-daily).

---

## Verified Environment & Versions

- **OS:** Windows (PowerShell 5.1 & Command Prompt)
- **Ollama:** `0.40.25`
- **Model:** `gemma3:4b` (~2.5 GB)
- **Python (working venv):** `Python 3.11.9` *(do not use Python 3.14 — see Troubleshooting)*
- **pip:** `26.3.1`
- **PyTorch:** `torch-2.16.0+cpu` (`cp311-win_amd64`)
- **Open WebUI:** `v0.14.3`
- **Vector DB / Embedding Model:** Chroma + `sentence-transformers/all-MiniLM-L6-v2`
- **Local URL:** `http://localhost:8080`

---

## Prerequisites

- Windows 10/11 with PowerShell
- **Python 3.11** (or 3.12) accessible via the Python launcher (`py -3.11`)
- Internet connection for the initial downloads (Ollama, model weights, and Python packages)
- Enough disk space for the `gemma3:4b` model (~2.5 GB), Python virtual environment, and embedding model

---

## Step-by-Step Setup

### 1. Check / Install Ollama

Verify if Ollama is already installed:

```powershell
ollama --version
```

If you see `'ollama' is not recognized as an internal or external command`, install Ollama for Windows using PowerShell:

```powershell
irm https://ollama.com/install.ps1 | iex
```

Open a **new** Command Prompt or PowerShell window and confirm the installation:

```powershell
ollama --version
```

### 2. Pull a Local Model (`gemma3:4b`)

```powershell
ollama pull gemma3:4b
```

This downloads the ~2.5 GB `gemma3:4b` model to your local machine.

### 3. Create Project Folder & Python 3.11 Virtual Environment

```powershell
mkdir ollama-open-webui
cd ollama-open-webui
py -3.11 -m venv venv
.\venv\Scripts\activate
python --version
```

Confirm that `python --version` prints `Python 3.11.x` before continuing.

### 4. Upgrade pip & Install Dependencies

Upgrade `pip` and install the CPU build of PyTorch first, then install Open WebUI:

```powershell
python -m pip install --upgrade pip
pip install torch --index-url https://download.pytorch.org/whl/cpu
pip install open-webui
```

> **Note:** `pip install open-webui` downloads many packages (including `chromadb`, `sentence-transformers`, `fastapi`, and `onnxruntime`) and can take **10–15 minutes** depending on your internet speed. In our recorded setup, this step took ~13m 54s.

### 5. Configure `DATA_DIR` & Launch Open WebUI

Point Open WebUI's data directory to the local `data` folder and start the server:

```powershell
$env:DATA_DIR="$PWD\data"
open-webui serve
```

On the first launch, Open WebUI will:
1. Generate a local `.webui_secret_key` file
2. Run database migrations (Alembic)
3. Print the `OPEN WEBUI v0.14.3` startup banner
4. Download the default embedding model (`sentence-transformers/all-MiniLM-L6-v2`) from Hugging Face

### 6. Open the Chat Interface

Once startup finishes, open your browser and visit:

```text
http://localhost:8080
```

1. Create your local admin account on the first-run screen (all data stays on your machine).
2. Select **`gemma3:4b`** from the model dropdown.
3. Start chatting locally with zero API costs.

---

## Re-running Later

After the initial setup, you only need to activate the virtual environment, set `DATA_DIR`, and start the server:

```powershell
cd ollama-open-webui
.\venv\Scripts\activate
$env:DATA_DIR="$PWD\data"
open-webui serve
```

---

## Troubleshooting

### `No matching distribution found for open-webui` on Python 3.14
Open WebUI versions do not support Python 3.14 (you may see `Requires-Python >=3.11,<3.13.0a1`). Recreate the virtual environment using Python 3.11:

```powershell
deactivate
Remove-Item -Recurse -Force venv
py -3.11 -m venv venv
.\venv\Scripts\activate
python --version
```

### `.\.venv\Scripts\activate` is not recognized
If you created the environment with `py -3.11 -m venv venv` (without a leading dot), activate it with:

```powershell
.\venv\Scripts\activate
```

### `open-webui serve` is not recognized
Make sure your `venv` is activated (`(venv)` appears in your prompt) and that `pip install open-webui` has finished successfully before running `open-webui serve`.

### `huggingface_hub` symlink warning on Windows
During first startup, you may see a `UserWarning` about symlinks and cache storage. This warning is non-fatal on Windows; Open WebUI continues downloading and running normally.

---

## Folder Structure

```text
ollama-open-webui/
├── data/               # Local SQLite DB, uploads, and vector store (gitignored)
├── venv/               # Python 3.11 virtual environment (gitignored)
├── .webui_secret_key   # Auto-generated local session key (do NOT commit or share)
└── README.md
```

---

## Security Notes

- **Never commit or share `.webui_secret_key`** — it is generated locally on first launch. Consider adding `ollama-open-webui/.webui_secret_key` to your root `.gitignore` before pushing.
- On startup, Open WebUI logs a default warning that `CORS_ALLOW_ORIGIN` is set to `*`. That is fine for local single-user testing on `localhost:8080`, but do not expose this instance publicly without tightening security settings.
