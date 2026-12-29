#!/bin/sh
# Collects the files of a NexCrawl release: the official Obscura programs,
# checked against their published SHA-256, and the installers.
#   sh scripts/collect_release.sh v0.2.9 dist
set -eu
tag="$1"
out="$2"
base="https://github.com/h4ckf0r0day/obscura/releases/download/$tag"
root="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$out"
cd "$out"
sums="$(mktemp)"
trap 'rm -f "$sums"' EXIT
curl -fsSL --retry 3 -o "$sums" "$base/SHA256SUMS"
: > SHA256SUMS
for file in obscura-x86_64-windows.zip obscura-x86_64-linux.tar.gz \
    obscura-aarch64-linux.tar.gz obscura-x86_64-macos.tar.gz obscura-aarch64-macos.tar.gz; do
    curl -fsSL --retry 3 -o "$file" "$base/$file"
    awk -v f="$file" '$2 == f || $2 == "*" f { print $1 "  " f; n++ } END { exit n != 1 }' "$sums" >> SHA256SUMS ||
        { echo "No checksum listed for $file" >&2; exit 1; }
done
sha256sum -c SHA256SUMS
cp "$root/setup.sh" "$root/setup.ps1" "$root/LICENSE" .
sha256sum setup.sh setup.ps1 LICENSE >> SHA256SUMS
