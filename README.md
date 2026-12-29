<p align="center">
  <img src="assets/nexcrawl-banner.svg" alt="NexCrawl: a lightweight headless browser for AI agents and web scraping" width="100%">
</p>

<h1 align="center">NexCrawl</h1>

<p align="center">
  <b>Open web pages, run their JavaScript, and get text, links, screenshots and PDFs. No Chrome needed.</b>
</p>

<h3 align="center">⭐ Star this repo if you find it helpful!</h3>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-Apache_2.0-2ea043?style=for-the-badge&logo=apache&logoColor=white" alt="License: Apache 2.0"></a>
  <img src="https://img.shields.io/badge/Built_with-Rust-f97316?style=for-the-badge&logo=rust&logoColor=white" alt="Built with Rust">
  <a href="https://github.com/h4ckf0r0day/obscura"><img src="https://img.shields.io/badge/Fork_of-Obscura-64748b?style=for-the-badge&logo=github&logoColor=white" alt="Fork of Obscura"></a>
  <a href="CONTRIBUTING.md"><img src="https://img.shields.io/badge/Contributions-Welcome-a855f7?style=for-the-badge&logo=githubsponsors&logoColor=white" alt="Contributions welcome"></a>
</p>

---

<p align="center">
  <a href="#install"><img src="https://img.shields.io/badge/One_command_install-0ea5e9?style=for-the-badge&logo=gnubash&logoColor=white" alt="One command install"></a>
  <img src="https://img.shields.io/badge/Real_JavaScript-eab308?style=for-the-badge&logo=javascript&logoColor=black" alt="Real JavaScript">
  <img src="https://img.shields.io/badge/Screenshots_and_PDF-ec4899?style=for-the-badge" alt="Screenshots and PDF">
  <a href="AI-SETUP.md"><img src="https://img.shields.io/badge/MCP_server-6366f1?style=for-the-badge&logo=modelcontextprotocol&logoColor=white" alt="MCP server"></a>
  <a href="#install"><img src="https://img.shields.io/badge/Termux_beta-334155?style=for-the-badge&logo=android&logoColor=white" alt="Termux beta"></a>
</p>

---

<p align="center">
  <img src="https://img.shields.io/badge/Claude-D97757?style=for-the-badge&logo=claude&logoColor=white" alt="Claude">
  <img src="https://img.shields.io/badge/Cursor-111827?style=for-the-badge&logo=cursor&logoColor=white" alt="Cursor">
  <img src="https://img.shields.io/badge/Puppeteer-40B5A4?style=for-the-badge&logo=puppeteer&logoColor=white" alt="Puppeteer">
  <img src="https://img.shields.io/badge/Playwright-2EAD33?style=for-the-badge" alt="Playwright">
  <img src="https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white" alt="Python">
  <img src="https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white" alt="Docker">
</p>

<p align="center">
  <a href="#install">Install</a> ·
  <a href="#quick-start">Quick start</a> ·
  <a href="AI-SETUP.md">Set up with AI</a> ·
  <a href="examples/README.md">Examples</a> ·
  <a href="docs/README.md">Docs</a>
</p>

## Runs on

<table align="center">
  <tr>
    <td align="center" width="150"><img src="https://cdn.jsdelivr.net/npm/devicon@2.18.0/icons/windows11/windows11-original.svg" width="44" height="44" alt="Windows"><br><b>Windows</b><br><sub>PowerShell</sub></td>
    <td align="center" width="150"><img src="https://cdn.jsdelivr.net/npm/devicon@2.18.0/icons/linux/linux-original.svg" width="44" height="44" alt="Linux"><br><b>Linux</b><br><sub>Terminal</sub></td>
    <td align="center" width="150"><img src="https://cdn.simpleicons.org/apple/888888" width="44" height="44" alt="macOS"><br><b>macOS</b><br><sub>Terminal</sub></td>
  </tr>
  <tr>
    <td align="center" width="150"><img src="https://cdn.jsdelivr.net/npm/devicon@2.18.0/icons/android/android-original.svg" width="44" height="44" alt="Android"><br><b>Android</b><br><sub>Termux (beta)</sub></td>
    <td align="center" width="150"><img src="https://cdn.simpleicons.org/ios/888888" width="44" height="44" alt="iPhone, iPad"><br><b>iPhone, iPad</b><br><sub>Cloud terminal</sub></td>
    <td align="center" width="150"><img src="https://cdn.jsdelivr.net/npm/devicon@2.18.0/icons/docker/docker-original.svg" width="44" height="44" alt="Docker"><br><b>Docker</b><br><sub>Obscura image</sub></td>
  </tr>
</table>

## Works with

<table align="center">
  <tr>
    <td align="center" width="150"><img src="https://cdn.jsdelivr.net/npm/devicon@2.18.0/icons/puppeteer/puppeteer-original.svg" width="44" height="44" alt="Puppeteer"><br><b>Puppeteer</b><br><sub>CDP</sub></td>
    <td align="center" width="150"><img src="https://cdn.jsdelivr.net/npm/devicon@2.18.0/icons/playwright/playwright-original.svg" width="44" height="44" alt="Playwright"><br><b>Playwright</b><br><sub>CDP</sub></td>
    <td align="center" width="150"><img src="https://cdn.jsdelivr.net/npm/devicon@2.18.0/icons/python/python-original.svg" width="44" height="44" alt="Python"><br><b>Python</b><br><sub>Ready scripts</sub></td>
  </tr>
  <tr>
    <td align="center" width="150"><img src="https://cdn.simpleicons.org/claude/D97757" width="44" height="44" alt="Claude"><br><b>Claude</b><br><sub>MCP</sub></td>
    <td align="center" width="150"><img src="https://cdn.simpleicons.org/cursor/888888" width="44" height="44" alt="Cursor"><br><b>Cursor</b><br><sub>MCP</sub></td>
    <td align="center" width="150"><img src="https://cdn.simpleicons.org/modelcontextprotocol/888888" width="44" height="44" alt="MCP"><br><b>Any MCP client</b><br><sub>MCP</sub></td>
  </tr>
</table>

> NexCrawl is an unofficial fork of [Obscura](https://github.com/h4ckf0r0day/obscura) by h4ckf0r0day, maintained by [md46-rgb](https://github.com/md46-rgb). The browser engine is their work. The commands are still named `obscura`, and the installers download the official Obscura releases. Product names and logos belong to their owners.

## Features

| | |
|---|---|
| **Real JavaScript** | Runs pages through V8, with no Chrome installation |
| **Puppeteer and Playwright** | Connect over the Chrome DevTools Protocol |
| **AI agents** | Built-in MCP server with browser tools |
| **Screenshots and PDF** | Capture pages straight from the command line |
| **Many pages at once** | Scrape a list of URLs in parallel, or [save them to CSV](examples/README.md) |
| **Page watcher** | [See what changed](examples/README.md#watch-a-page-for-changes) on a page, such as a price |

## See it work

<p align="center">
  <img src="assets/demo.svg" alt="Terminal: reading a title, the links and a screenshot from example.com" width="100%">
</p>

## How it works

<p align="center">
  <img src="assets/how-it-works.svg" alt="Give a link, the page runs, take the data, use it in a terminal, in Python or with your AI" width="100%">
</p>

## Install

1. Run one command.

   **Windows** (PowerShell, no administrator rights needed):

   ```powershell
   irm https://raw.githubusercontent.com/md46-rgb/NexCrawl/main/setup.ps1 | iex
   ```

   **Linux, macOS, WSL, Android (Termux):**

   ```bash
   curl -fsSL https://raw.githubusercontent.com/md46-rgb/NexCrawl/main/setup.sh | sh
   ```

   > It downloads the official Obscura release, checks its SHA-256 and installs it.

2. Check that it works.

   ```bash
   obscura fetch https://example.com --dump text
   ```

**iPhone or iPad:** use a [cloud terminal in Safari](AI-SETUP.md#iphone-and-ipad). **Using an AI agent?** Give it [AI-SETUP.md](AI-SETUP.md).

<details>
<summary><b>Other ways to install: manual download, Scoop, Docker, from source</b></summary>

### Manual download

Grab the latest binary from [Releases](https://github.com/h4ckf0r0day/obscura/releases):

```bash
# Linux x86_64
curl -LO https://github.com/h4ckf0r0day/obscura/releases/latest/download/obscura-x86_64-linux.tar.gz
tar xzf obscura-x86_64-linux.tar.gz
./obscura fetch https://example.com --eval "document.title"

# Linux ARM64 (aarch64)
curl -LO https://github.com/h4ckf0r0day/obscura/releases/latest/download/obscura-aarch64-linux.tar.gz
tar xzf obscura-aarch64-linux.tar.gz

# NixOS
nix-env -iA nixpkgs.obscura

# macOS Apple Silicon
curl -LO https://github.com/h4ckf0r0day/obscura/releases/latest/download/obscura-aarch64-macos.tar.gz
tar xzf obscura-aarch64-macos.tar.gz

# macOS Intel
curl -LO https://github.com/h4ckf0r0day/obscura/releases/latest/download/obscura-x86_64-macos.tar.gz
tar xzf obscura-x86_64-macos.tar.gz
```

### Windows

x86_64 Windows only (no 32-bit build).

Download `obscura-x86_64-windows.zip` from
[Releases](https://github.com/h4ckf0r0day/obscura/releases),
extract it, and add the folder to your PATH. Keep the bundled runtime DLLs beside
both executables. No C++ build tools are required.

Alternatively, with [Scoop](https://scoop.sh/) installed:

```powershell
# Direct manifest install:
scoop install https://raw.githubusercontent.com/h4ckf0r0day/obscura/main/scoop/obscura.json
```

Standard archives require no Chrome installation or Node.js. They include both
`obscura` and `obscura-worker`: manual zip installs should keep both in
the same directory for the parallel `scrape` command; scoop handles
placement automatically (both binaries land in the app dir with shims
on PATH).

| Archive suffix | Rendering | Stealth transport |
|----------------|-----------|-------------------|
| none | Yes | No |
| `-stealth` | Yes | Yes |
| `-no-render` | No | No |
| `-no-render-stealth` | No | Yes |

The separate Linux x86-64 WebGL 1 preview archive includes a sandboxed
graphics helper and bundled software graphics libraries. It needs
`bubblewrap` and unprivileged user namespaces; see the
[WebGL preview guide](docs/WebGL-preview.md). Standard archives do not include
WebGL.

The scoop install pulls the default variant (rendering, no stealth). For
stealth on Windows, download the `-stealth` archive manually.

Linux release builds target Ubuntu 22.04 so the downloaded binary remains
usable on common LTS servers with glibc 2.35+.

### Docker

```bash
export OBSCURA_CDP_TOKEN="$(openssl rand -hex 32)"
docker run -d --name obscura -p 127.0.0.1:9222:9222 \
  -e OBSCURA_CDP_TOKEN \
  h4ckf0r0day/obscura
```

Image on [Docker Hub](https://hub.docker.com/r/h4ckf0r0day/obscura). Multi-stage build on `distroless/cc:nonroot` — no shell, no package manager, runs as uid 65532, ~57 MB compressed. A mounted `--storage-dir` must be writable by uid 65532. Publish to host loopback as above; `-p 9222:9222` exposes the port on every interface.

### Build from source

```bash
git clone https://github.com/h4ckf0r0day/obscura.git
cd obscura

# Rendering
cargo build --release -p obscura-cli --bins --features render

# Rendering and stealth
cargo build --release -p obscura-cli --bins --features render,stealth

# No rendering
cargo build --release -p obscura-cli --bins --no-default-features

# No rendering, with stealth
cargo build --release -p obscura-cli --bins --no-default-features --features stealth
```

For the experimental Linux WebGL 1 source build, see
[WebGL preview](docs/WebGL-preview.md). It also needs the helper executable and
matching graphics runtime; `--features native-webgl` on the CLI alone is not
enough.

Requires current stable Rust ([rustup.rs](https://rustup.rs)). First build takes ~5 min (V8 compiles from source, cached after).
The stealth build also compiles BoringSSL and generates bindings, so it needs
CMake, Clang, and the libclang/LLVM development libraries. On Ubuntu/Debian:

```bash
sudo apt-get install build-essential cmake clang libclang-dev llvm-dev
```

The rendering build uses rustls. The rendering-and-stealth build uses
wreq/BoringSSL and therefore needs the additional build tools above.

</details>

## Quick Start

### Fetch a page

```bash
# Get the page title
obscura fetch https://example.com --eval "document.title"

# Extract all links
obscura fetch https://example.com --dump links

# Render JavaScript and dump HTML
obscura fetch https://news.ycombinator.com --dump html

# Write dump or eval output to a file
obscura fetch https://example.com --dump text --output page.txt

# Stream the raw response body verbatim (binary-safe; bypasses the JS/DOM layer).
# Use this for images, JSON, JS, CSS, or any non-HTML resource.
obscura fetch https://picsum.photos/200/300 --dump original > photo.jpg

# List every sub-resource URL the page would fetch (NDJSON; one record per asset)
obscura fetch https://example.com --dump assets

# Fetch through an HTTP or SOCKS proxy
obscura --proxy socks5://127.0.0.1:1080 fetch https://example.com --dump text

# Wait for dynamic content
obscura fetch https://example.com --wait-until networkidle0

# Bound navigation time for slow or broken pages
obscura fetch https://example.com --timeout 10

# Capture the settled page as PNG
obscura fetch https://example.com --screenshot page.png

# The screenshot flag also has a short form
obscura fetch https://example.com -s page.png
```

### Testing against localhost / LAN dev servers

Obscura blocks fetches to private/internal IPs by default (SSRF protection).
To point it at a local dev server, pass `--allow-private-network` (or set
`OBSCURA_ALLOW_PRIVATE_NETWORK=1`):

```bash
obscura fetch http://127.0.0.1:3000 --allow-private-network --dump text

# Works on any subcommand, e.g. the CDP server for local Puppeteer/Playwright:
obscura serve --port 9222 --allow-private-network
```

See [docs/Environment-variables.md](docs/Environment-variables.md) for the
full allow/deny rules (DNS-resolution-time checks included).

## Commands

```text
obscura fetch URL [options]        Open one page
    --dump text                    page text
    --dump markdown                page as Markdown
    --dump links                   all links
    --dump html                    HTML after JavaScript has run
    --eval "JS"                    result of a JavaScript expression
    --screenshot page.png          save a picture of the page
    --output file.txt              write the result to a file
    --wait-until networkidle0      wait for slow pages

obscura scrape URL URL ...         Open many pages in parallel
    --concurrency 4                pages at once
    --format json                  output as JSON

obscura serve --port 9222          Server for Puppeteer and Playwright
obscura mcp                        Server for Claude, Cursor and other AI apps

Works with every command:
    --proxy URL                    use an HTTP or SOCKS5 proxy
    --obey-robots                  follow robots.txt (fetch and scrape)
```

More: [full reference](docs/Reference.md), [all docs](docs/README.md).

## Requirements

| System | Needs |
|---|---|
| Windows | 64-bit Windows |
| Linux | glibc 2.35 or newer, such as Ubuntu 22.04 or Debian 12 |
| macOS | Apple Silicon or Intel |
| Android | 64-bit ARM phone with Termux (beta, first setup downloads about 240 MB) |

## What this fork changes

- New name and a shorter README (`README.md` was modified from the original)
- Added ready-to-run Python scripts in [`examples/`](examples/README.md): scrape pages to CSV, and watch a page for changes
- Added one-command installers (`setup.sh`, and `setup.ps1` for Windows), a Codespaces setup, and a guide for AI agents ([`AI-SETUP.md`](AI-SETUP.md))
- Added a workflow that tests the installers on Linux, macOS and Windows, and one that publishes releases with the official Obscura programs
- Moved the long reference to [`docs/Reference.md`](docs/Reference.md)
- Repository maintainer set to md46-rgb (`.github/CODEOWNERS`)

The engine code is unchanged from Obscura.

## Disclaimer

> [!WARNING]
> Use NexCrawl only on sites you are allowed to access. Follow each site's terms, its robots.txt and the law, and keep the number of parallel requests low. You are responsible for how you use it.

## License and credits

NexCrawl is released under the [Apache License 2.0](LICENSE), the same license as Obscura.
The engine was created by [h4ckf0r0day and the Obscura contributors](https://github.com/h4ckf0r0day/obscura).
This is an unofficial fork; it is not affiliated with or endorsed by the Obscura project.

<p align="center">
  <a href="https://github.com/md46-rgb"><img src="assets/footer.svg" alt="Made in Bangladesh by MD Mahfuj" width="100%"></a>
</p>
