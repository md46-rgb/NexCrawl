#!/usr/bin/env python3
"""Scrape a list of pages into a CSV file that opens in Excel or Google Sheets.

    python scrape_to_csv.py urls.txt -o pages.csv

urls.txt holds one URL per line. Blank lines and lines starting with # are skipped.
Needs Python 3.8+ and `obscura` on your PATH (or pass --obscura PATH).
"""
import argparse
import csv
import json
import subprocess
import sys

FIELDS = ["url", "title", "description", "h1", "links", "error"]

# Runs inside each page and returns one JSON string.
PAGE_JS = """JSON.stringify({
  title: document.title,
  description: (document.querySelector('meta[name="description"]') || {content: ''}).content,
  h1: (document.querySelector('h1') || {textContent: ''}).textContent.trim(),
  links: document.querySelectorAll('a[href]').length
})"""


def read_urls(path):
    with open(path, encoding="utf-8-sig") as f:
        lines = (line.strip() for line in f)
        return [line for line in lines if line and not line.startswith("#")]


def safe_cell(value):
    """Stop page text such as "=1+1" from running as a spreadsheet formula."""
    if isinstance(value, str) and value.startswith(("=", "+", "-", "@", "\t", "\r")):
        return "'" + value
    return value


def to_row(result):
    row = {"url": result.get("url", ""), "error": result.get("error", "")}
    data = result.get("eval")
    if isinstance(data, str):
        try:
            data = json.loads(data)
        except ValueError:
            data = None
    if isinstance(data, dict):
        row.update({k: data[k] for k in ("title", "description", "h1", "links") if k in data})
    elif not row["error"]:
        row["title"] = result.get("title", "")
        row["error"] = "page data could not be read"
    return row


def main():
    parser = argparse.ArgumentParser(description="Scrape a list of pages into a CSV file.")
    parser.add_argument("urls", help="text file with one URL per line")
    parser.add_argument("-o", "--output", default="pages.csv")
    parser.add_argument("-c", "--concurrency", type=int, default=4, help="pages at once (default 4)")
    parser.add_argument("--obscura", default="obscura", help="path to the obscura program")
    parser.add_argument("--allow-private-network", action="store_true",
                        help="allow localhost and LAN addresses")
    args = parser.parse_args()

    urls = read_urls(args.urls)
    if not urls:
        sys.exit("No URLs found in " + args.urls)

    cmd = [args.obscura]
    if args.allow_private_network:
        cmd.append("--allow-private-network")
    cmd += ["scrape", *urls, "--quiet", "--format", "json",
            "--concurrency", str(args.concurrency), "--eval", PAGE_JS]
    try:
        run = subprocess.run(cmd, stdout=subprocess.PIPE, encoding="utf-8")
    except FileNotFoundError:
        sys.exit("obscura was not found. Add it to your PATH or use --obscura PATH.")
    try:
        results = json.loads(run.stdout)["results"]
    except (ValueError, KeyError):
        sys.exit("obscura did not return results (exit code %d)." % run.returncode)

    rows = [to_row(r) for r in results]
    # utf-8-sig lets Excel show accented and other non-English text correctly.
    with open(args.output, "w", newline="", encoding="utf-8-sig") as f:
        writer = csv.DictWriter(f, FIELDS, restval="")
        writer.writeheader()
        writer.writerows({k: safe_cell(v) for k, v in row.items()} for row in rows)

    failed = sum(1 for row in rows if row["error"])
    print("Saved %d pages to %s (%d failed)" % (len(rows), args.output, failed))
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
