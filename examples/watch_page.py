#!/usr/bin/env python3
"""Tell you what changed on a page since the last time you ran this.

    python watch_page.py https://example.com
    python watch_page.py https://example.com --selector ".price"

The last version of the text is kept in the watch_data folder.
Exit code: 0 = no change (or first run), 1 = changed, 2 = error.
Needs Python 3.8+ and `obscura` on your PATH (or pass --obscura PATH).
"""
import argparse
import difflib
import hashlib
import json
import subprocess
import sys
from pathlib import Path


def fail(message):
    print(message, file=sys.stderr)
    sys.exit(2)


def get_text(args):
    cmd = [args.obscura]
    if args.allow_private_network:
        cmd.append("--allow-private-network")
    cmd += ["fetch", args.url, "--quiet"]
    if args.selector:
        cmd += ["--eval", "Array.from(document.querySelectorAll(%s), e => e.textContent.trim())"
                          ".join('\\n')" % json.dumps(args.selector)]
    else:
        cmd += ["--dump", "text"]
    try:
        run = subprocess.run(cmd, stdout=subprocess.PIPE, encoding="utf-8")
    except FileNotFoundError:
        fail("obscura was not found. Add it to your PATH or use --obscura PATH.")
    if run.returncode != 0:
        fail("obscura could not open the page.")
    lines = [line.strip() for line in run.stdout.splitlines()]
    text = "\n".join(line for line in lines if line)
    if not text:
        fail("No text found. Check the URL or the selector.")
    return text


def main():
    parser = argparse.ArgumentParser(description="Show what changed on a page since the last run.")
    parser.add_argument("url")
    parser.add_argument("--selector", help="watch only elements matching this CSS selector")
    parser.add_argument("--data-dir", default="watch_data")
    parser.add_argument("--obscura", default="obscura", help="path to the obscura program")
    parser.add_argument("--allow-private-network", action="store_true",
                        help="allow localhost and LAN addresses")
    args = parser.parse_args()

    new = get_text(args)
    key = hashlib.sha256((args.url + "\n" + (args.selector or "")).encode()).hexdigest()[:16]
    saved = Path(args.data_dir) / (key + ".txt")
    saved.parent.mkdir(parents=True, exist_ok=True)
    old = saved.read_text(encoding="utf-8") if saved.exists() else None
    saved.write_text(new, encoding="utf-8")

    if old is None:
        print("First run: saved the page. Run again later to see changes.")
        return 0
    if old == new:
        print("No change.")
        return 0
    print("Changed:")
    for line in list(difflib.unified_diff(old.splitlines(), new.splitlines(), lineterm="", n=0))[2:]:
        if not line.startswith("@@"):
            print(line)
    return 1


if __name__ == "__main__":
    sys.exit(main())
