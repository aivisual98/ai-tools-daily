# Opensky v0.9.18 — Open-Source AI Desktop Agent (Windows Setup Guide)

Run **Opensky** — the top open-source alternative to **OpenAI Skydive** — right on **Windows**, macOS, and Linux! Control your desktop by **voice or text**, open apps, click, scroll, type, and label UI controls using **local Ollama**, built-in **Whisper speech recognition**, **ChatGPT**, or **Gemini Live**.

Featured on **AI Tools Daily by GSRP** ([ai-tools-daily](https://github.com/aivisual98/ai-tools-daily)).

> **YouTube Tutorial:** `https://youtu.be/YOUR_VIDEO_ID_HERE` *(replace once live)*  
> **YouTube Short:** `https://youtube.com/shorts/YOUR_SHORT_ID_HERE` *(replace once live)*  
> **Blog Post:** `https://YOUR_BLOG_URL_HERE` *(replace once live)*

---

## Credit & Attribution

- **Original Repository:** [saadkamal/opensky](https://github.com/saadkamal/opensky) by **Saad Kamal** and Opensky Contributors
- **Verified Commit:** `7d55030310ab35fb589d6828b81d862f50d3c854` (release **`v0.9.18`**)
- **License:** **MIT License** (see upstream [`LICENSE`](https://github.com/saadkamal/opensky/blob/main/LICENSE))
- **Voice Cloning Notebook Note:** [`scripts/Opensky_OmniVoice_Colab.ipynb`](./scripts/Opensky_OmniVoice_Colab.ipynb) uses `k2-fsa/OmniVoice` (CC-BY-NC, non-commercial) on a free Google Colab T4 GPU for Telugu narration.

This folder contains our **portable Windows setup guide, SHA-256 verified installer script, and Colab narration notebook**. Official Windows and macOS releases are **code-signed** — download directly from GitHub Releases below.

---

## Why Opensky Is Great on Windows

- **Code-signed Windows installer & portable ZIP** (`Opensky-0.9.18-win-x64-Setup.exe` / `Opensky-0.9.18-win-x64.zip`)
- **Whisper voice recognition included** — voice works right out of the box on Windows (offline by default!)
- **Works with zero API key** — click **Decide later** and run instant local commands (`label Hello`, `open downloads`, `scroll down`, `open calculator`, `show numbers`)
- **One-click Private Local AI** — choose **Keep it on this PC** (1.9 GB download: Qwen3-VL 2B + built-in Whisper), OR connect your own **Ollama** server (`http://localhost:11434/v1`)
- **74 languages supported** & built-in workflow recorder (`save workflow` / `learn workflow`)
- **Safety first:** Asks before sending, buying, deleting, or moving; press **`Esc`** to stop anytime (press twice within 1 second to hide the bar)

---

## Step-by-Step Windows Setup

### Option 1: Automated Script (Portable ZIP + SHA-256 Verification)

Run [`scripts/setup_opensky.ps1`](./scripts/setup_opensky.ps1) in PowerShell:

```powershell
.\opensky-setup\scripts\setup_opensky.ps1
```

### Option 2: Manual Download & Verify (`v0.9.18`)

Download from [official Releases (`v0.9.18`)](https://github.com/saadkamal/opensky/releases/tag/v0.9.18):

| File | Official SHA-256 |
| --- | --- |
| `Opensky-0.9.18-win-x64.zip` *(portable)* | `50656742aa6783288046d7771e429aac7331e291744b4d913bd79780607f2b97` |
| `Opensky-0.9.18-win-x64-Setup.exe` *(installer)* | `181fd1cc132ceb249c05dd1a7f4c96eb0b8dad07abfcbe8af2565ea6434d5955` |

Verify in PowerShell before launching:

```powershell
(Get-FileHash Opensky-0.9.18-win-x64.zip -Algorithm SHA256).Hash
# Expected: 50656742aa6783288046d7771e429aac7331e291744b4d913bd79780607f2b97
```

Extract the **entire ZIP folder** and run `Opensky.exe` (press **`Ctrl + Space`** anytime to open the command bar!).

---

## Connecting Local Ollama (Free & Private)

1. Make sure **[Ollama](https://ollama.com/download)** is running locally on `http://localhost:11434`.
2. **Recommended vision model (from upstream Opensky benchmarks!):**
   ```powershell
   ollama pull qwen3-vl:2b-instruct
   ```
   | Model (Ollama) | Pointing Accuracy (Upstream 7-Control Test) | Median Wait |
   | --- | ---: | ---: |
   | **`qwen3-vl:2b-instruct`** | **7 / 7** | **1.14 s** |
   | `qwen3-vl:4b-instruct` | 7 / 7 | 2.33 s |
   | `qwen3-vl:8b-instruct` | 7 / 7 | 4.94 s |
   | `gemma3:4b` | 1 / 7 | 1.58 s |

   > *Tip:* `gemma3:4b` works for general questions, while **`qwen3-vl:2b-instruct`** is strongly recommended for accurate button clicking & pointing!
3. Inside Opensky setup (or **Settings → Your AI → Switch**):
   - Choose **Connect your own server**
   - Enter **`http://localhost:11434/v1`**
   - Click **Connect**, pick your model, and click **Continue** (Opensky tests it with a small color image).

---

## Safe First Commands to Try (No Account Needed!)

Press **`Ctrl + Space`** and type or speak each line:

```text
label Hello
open downloads
open calculator
scroll down
show numbers
check my computer
```

---

## Included Scripts

| File | Purpose |
| --- | --- |
| [`scripts/setup_opensky.ps1`](./scripts/setup_opensky.ps1) | Downloads `Opensky-0.9.18-win-x64.zip`, verifies exact SHA-256 against `SHA256SUMS`, extracts app, and checks Ollama |
| [`scripts/Opensky_OmniVoice_Colab.ipynb`](./scripts/Opensky_OmniVoice_Colab.ipynb) | Ready-to-run Google Colab T4 notebook for cloning Telugu narration with `k2-fsa/OmniVoice` |

---

## Quick Notes & Troubleshooting

- **Windows ARM PCs:** Use the exact same `v0.9.18` Windows download — it automatically includes ARM speech & local AI binaries.
- **No microphone prompt?** Open **Settings → Access → Microphone**.
- **Shortcut conflict (`Ctrl + Space`)?** Rebind under **Settings → Shortcut**.
- **Privacy tip:** Turn on **Settings → More → One window only** and run `use this window` to restrict Opensky to a single app window.
