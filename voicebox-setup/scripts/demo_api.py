"""Minimal portable demo client for a local Voicebox v0.7.1 server.

Runs three demos against http://127.0.0.1:17493:
  1. Kokoro 82M preset TTS (POST /generate, voice: af_heart)
  2. Spotify pedalboard effects (Deep Voice & Radio presets)
  3. OpenAI-compatible speech API (POST /v1/audio/speech, voice: am_michael)
"""

import json
import time
import urllib.request
from pathlib import Path

API = "http://127.0.0.1:17493"
OUT = Path("demo_outputs")
OUT.mkdir(exist_ok=True)


def api_req(method: str, path: str, body=None, timeout=300):
    data = json.dumps(body).encode("utf-8") if body is not None else None
    headers = {"Content-Type": "application/json"} if data is not None else {}
    req = urllib.request.Request(f"{API}{path}", data=data, headers=headers, method=method)
    with urllib.request.urlopen(req, timeout=timeout) as resp:
        raw = resp.read()
        if "json" in resp.headers.get("Content-Type", ""):
            return json.loads(raw.decode("utf-8"))
        return raw


def ensure_profile(name: str, voice_id: str, description: str):
    existing = {p["name"]: p for p in api_req("GET", "/profiles")}
    if name in existing:
        return existing[name]
    return api_req("POST", "/profiles", {
        "name": name,
        "description": description,
        "language": "en",
        "voice_type": "preset",
        "preset_engine": "kokoro",
        "preset_voice_id": voice_id,
        "default_engine": "kokoro",
    })


def main():
    print("Checking Voicebox server health...")
    print(api_req("GET", "/health"))

    presets = {p["name"]: p["effects_chain"] for p in api_req("GET", "/effects/presets")}
    p1 = ensure_profile("Heart (Demo)", "af_heart", "Warm female Kokoro 82M preset")
    p2 = ensure_profile("Michael (Demo)", "am_michael", "Clear male Kokoro 82M preset")

    # Demo 1: Text-to-Speech (Kokoro 82M)
    print("\n[Demo 1] Generating Kokoro 82M speech...")
    g = api_req("POST", "/generate", {
        "profile_id": p1["id"],
        "text": "Hello everyone! Welcome to AI Tools Daily. Today we are exploring Voicebox, an open-source AI voice studio.",
        "language": "en",
        "engine": "kokoro",
        "normalize": True,
    })
    gid = g["id"]
    for _ in range(180):
        rec = api_req("GET", "/history?limit=10")
        items = rec.get("items", rec) if isinstance(rec, dict) else rec
        match = next((x for x in items if x.get("id") == gid), None)
        if match and match.get("status") == "completed":
            break
        if match and match.get("status") in ("failed", "cancelled"):
            raise RuntimeError(f"Generation failed: {match.get('error')}")
        time.sleep(2.0)
    (OUT / "demo1_tts_kokoro.wav").write_bytes(api_req("GET", f"/audio/{gid}"))
    print("Saved demo_outputs/demo1_tts_kokoro.wav")

    # Demo 2: Pedalboard effects (Deep Voice & Radio)
    for preset_name, fname in [("Deep Voice", "demo2_deep_voice.wav"), ("Radio", "demo2_radio_effect.wav")]:
        print(f"\n[Demo 2] Applying '{preset_name}' effect...")
        ver = api_req("POST", f"/generations/{gid}/versions/apply-effects", {
            "effects_chain": presets[preset_name],
            "label": preset_name,
        })
        (OUT / fname).write_bytes(api_req("GET", f"/audio/version/{ver['id']}"))
        print(f"Saved demo_outputs/{fname}")

    # Demo 3: OpenAI-compatible speech API
    print("\n[Demo 3] Calling POST /v1/audio/speech ...")
    wav_bytes = api_req("POST", "/v1/audio/speech", {
        "model": "kokoro",
        "input": "This voice was generated locally using Voicebox's OpenAI compatible API, running completely offline on CPU.",
        "voice": p2["id"],
        "response_format": "wav",
    })
    (OUT / "demo3_openai_api.wav").write_bytes(wav_bytes)
    print("Saved demo_outputs/demo3_openai_api.wav")


if __name__ == "__main__":
    main()
