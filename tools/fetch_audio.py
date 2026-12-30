#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Fetch the fan-extracted TFT stems needed by stage.html
(S10 early@140 native + late@90, S19 act1/act2 x bronze/silver/gold + Base + Baron monsterband).
Audio is NOT included in this repository (Riot Games assets, fan project, non-commercial).
Usage: python tools/fetch_audio.py [--force]
"""
import concurrent.futures
import json
import os
import sys
import time
import urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
# Optional download mirrors (used only after two direct GitHub attempts fail; comma separated).
# Set TFT_STEM_MIRRORS="" to force direct GitHub downloads.
MIRRORS = [m.strip() for m in os.environ.get("TFT_STEM_MIRRORS", "https://gh-proxy.com/,https://ghproxy.net/").split(",") if m.strip()]
JOBS = [
    ("data/xset90-assets.json", "library/stems/set10/xset90"),
    ("data/xset10-early-assets.json", "library/stems/set10/xset90"),
    ("data/xset19-assets.json", "library/stems/set19/xset19"),
]

def download(item, out_dir):
    name, url, size = item["name"], item["url"], item["size"]
    out = os.path.join(out_dir, name)
    for attempt in range(1, 41):
        if os.path.exists(out) and os.path.getsize(out) == size:
            return name, "OK", size
        have = os.path.getsize(out) if os.path.exists(out) else 0
        try:
            headers = {"User-Agent": "Mozilla/5.0 (tft-mix-studio fetch_audio)"}
            if have:
                headers["Range"] = "bytes=%d-" % have
            use_url = url if (attempt <= 2 or not MIRRORS) else (MIRRORS[(attempt - 3) % len(MIRRORS)] + url)
            if attempt == 3 and MIRRORS:
                print("  direct GitHub slow; trying mirror for %s" % name, flush=True)
            req = urllib.request.Request(use_url, headers=headers)
            with urllib.request.urlopen(req, timeout=30) as r:
                mode = "ab" if (have and getattr(r, "status", None) == 206) else "wb"
                with open(out, mode) as f:
                    while True:
                        chunk = r.read(128 * 1024)
                        if not chunk:
                            break
                        f.write(chunk)
        except Exception as e:
            if attempt in (1, 5, 10):
                print("  retry %s: %s" % (name, str(e)[:80]), flush=True)
            time.sleep(min(8, 1 + attempt * 0.25))
    ok = os.path.exists(out) and os.path.getsize(out) == size
    return name, "OK" if ok else "FAIL", (os.path.getsize(out) if os.path.exists(out) else 0)

def main():
    force = "--force" in sys.argv
    total = 0
    for manifest_rel, target_rel in JOBS:
        manifest = os.path.join(ROOT, manifest_rel)
        out_dir = os.path.join(ROOT, target_rel)
        if not os.path.exists(manifest):
            print("missing manifest:", manifest)
            continue
        os.makedirs(out_dir, exist_ok=True)
        items = json.load(open(manifest, encoding="utf-8-sig"))
        if force:
            for it in items:
                p = os.path.join(out_dir, it["name"])
                if os.path.exists(p):
                    os.remove(p)
        print("Fetching %d files -> %s" % (len(items), target_rel), flush=True)
        with concurrent.futures.ThreadPoolExecutor(max_workers=5) as ex:
            futs = [ex.submit(download, it, out_dir) for it in items]
            for f in concurrent.futures.as_completed(futs):
                name, status, size = f.result()
                total += 1
                print("[%s] %s %s" % (status, name, size), flush=True)
    print("Done. If any file failed, run again (downloads resume with HTTP Range).")

if __name__ == "__main__":
    main()
