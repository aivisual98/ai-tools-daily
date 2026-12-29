# Fit to 80 (`fit_80`) — Offline-First Fitness Coach PWA

A **100% offline-first, ad-free, privacy-first Progressive Web App (PWA)** designed to help reach an **80 kg target weight** with **Badminton, Strength, and HIIT timers**, **22 built-in Indian / Telangana foods**, **23 illustrated exercises**, **IndexedDB offline storage**, and **one-click JSON backup & restore**.

Featured on **AI Tools Daily by GSRP** ([ai-tools-daily](https://github.com/aivisual98/ai-tools-daily)).

> **YouTube Tutorial:** `https://youtu.be/YOUR_VIDEO_ID_HERE` *(replace once live)*  
> **YouTube Short:** `https://youtube.com/shorts/YOUR_SHORT_ID_HERE` *(replace once live)*  
> **Blog Post:** `https://YOUR_BLOG_URL_HERE` *(replace once live)*

---

## Credit & Attribution

- **Original Repository:** [GSRP1998/Personalizedapp](https://github.com/GSRP1998/Personalizedapp) (`fit_80/` folder) by **Gangarapu Sriram Prasad (GSRP1998)**
- **Verified Commit:** `5d892f06718a6ead501682704beed8df3b471f0d`
- **Voice Cloning Notebook Note:** [`scripts/fit_80_OmniVoice_Colab.ipynb`](./scripts/fit_80_OmniVoice_Colab.ipynb) uses `k2-fsa/OmniVoice` (CC-BY-NC, non-commercial) on a free Google Colab T4 GPU for Telugu narration.

---

## Tech Stack

- **Frontend:** React `19.2.7`, TypeScript `6.0.2`, Vite `8.1.1`
- **Icons:** `lucide-react` `1.23.0`
- **Linter:** `oxlint` `1.71.0`
- **PWA:** `public/manifest.json` (`standalone`, portrait) + cache-first `public/sw.js`
- **Storage:** **100% Local Browser Storage** — **IndexedDB (`FitTo80DB` v2, 7 stores)** + `localStorage` (`fit_to_80_calorie_target`). Zero backend, zero login, zero cloud tracking.

---

## All 7 Screens & Features

| Screen | What It Does |
| --- | --- |
| **Home** | Weight, 80 kg goal, BMI, daily calorie balance, 5-item daily checklist, active streak & motivational quote |
| **Workout** | **Badminton timer** (`9.5 kcal/min` + 15-min water reminder), **Strength logger** (`6 kcal/min`), **HIIT 3-round timer** (10 exercises) |
| **Diet** | **22 built-in Indian / Telangana foods** (`Rice/Annam`, `Chapati`, `Pappu`, `Telangana Chicken Curry`, `Mutton Curry`, `Idli`, `Dosa`, `Majjiga`, `Irani Chai`, `Yogabar Oats`, `Soya Chunks`, `Whey`, etc.) + **Custom Food creator** + automatic macro scaling |
| **Exercises** | **23 illustrated exercises** with custom SVG guides (chest, back, legs, shoulders, arms, core, pelvic tilt & stretching) |
| **Progress** | Weight/BMI history, waist/chest/hip/neck measurements, weekly calorie deficit math & smart coaching feedback |
| **Calendar** | Daily activity logs & active streak calendar |
| **Settings** | Dark/Light theme toggle, **1-click JSON database Export & Restore**, and Reset Data |

### Offline IndexedDB Stores (`FitTo80DB` v2)
- `weight_history`, `measurements_history`, `workout_history`, `daily_stats`, `achievements` (8 unlockable badges), `food_logs`, `custom_foods`

---

## Step-by-Step Local Setup

```powershell
git clone https://github.com/GSRP1998/Personalizedapp.git
cd Personalizedapp\fit_80
npm install
npm run dev      # Dev server (http://localhost:5173)
# Or build & preview with Service Worker active:
npm run build
npm run preview  # Preview server (http://localhost:4173)
```

---

## How to Install on Mobile (Android & iOS — No APK Needed!)

> **Why PWA instead of APK?** Wrapping the app as a sideloaded `32 MB` APK triggered **OPPO/Realme Payment Protection warnings** and blocked payment apps (GPay/Amazon Pay). Converting **Fit to 80** into a **0 MB offline-first PWA** keeps it sandboxed inside the browser with **zero security warnings**, instant updates, and persistent IndexedDB storage!

- **Android (Chrome):**
  1. Open the hosted app URL (or local preview URL on Wi-Fi) in **Google Chrome**.
  2. Tap the **⋮ menu** (top-right) → **Install app** or **Add to Home screen**.
  3. Launch **Fit to 80** from your home screen — runs full-screen in `standalone` mode and works **100% offline**!
- **iOS (Safari):**
  1. Open the app URL in **Safari**.
  2. Tap the **Share icon** (bottom bar) → **Add to Home Screen**.
  3. Tap **Add** — launches as a full-screen standalone app!

---

## Included Files

| File | Purpose |
| --- | --- |
| [`scripts/fit_80_OmniVoice_Colab.ipynb`](./scripts/fit_80_OmniVoice_Colab.ipynb) | Ready-to-run Google Colab T4 notebook for cloning Telugu narration using `k2-fsa/OmniVoice` |
