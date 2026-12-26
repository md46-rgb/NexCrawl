<p align="center">
  <img src="assets/nexcrawl-banner.svg" alt="NexCrawl: a lightweight headless browser for AI agents and web scraping" width="100%">
</p>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-Apache_2.0-34d399?style=for-the-badge" alt="License: Apache 2.0"></a>
  <img src="https://img.shields.io/badge/built_with-Rust-f97316?style=for-the-badge&logo=rust&logoColor=white" alt="Built with Rust">
  <a href="AI-SETUP.md"><img src="https://img.shields.io/badge/MCP-ready-38bdf8?style=for-the-badge&logo=modelcontextprotocol&logoColor=white" alt="MCP ready"></a>
  <a href="https://github.com/h4ckf0r0day/obscura"><img src="https://img.shields.io/badge/fork_of-Obscura-64748b?style=for-the-badge&logo=github&logoColor=white" alt="Fork of Obscura"></a>
</p>

<p align="center">
  <b>Open web pages, run their JavaScript, and get text, links, screenshots and PDFs. No Chrome needed.</b>
</p>

<p align="center">
  <a href="#install">Install</a> ·
  <a href="#quick-start">Quick start</a> ·
  <a href="AI-SETUP.md">Set up with AI</a> ·
  <a href="examples/README.md">Examples</a> ·
  <a href="docs/README.md">Docs</a> ·
  <a href="docs/README.bn.md">বাংলা গাইড</a>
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

## Install

**Windows** (PowerShell, no administrator rights needed):

```powershell
irm https://raw.githubusercontent.com/md46-rgb/NexCrawl/main/setup.ps1 | iex
```

**Linux, macOS, WSL, Android (Termux):**

```bash
curl -fsSL https://raw.githubusercontent.com/md46-rgb/NexCrawl/main/setup.sh | sh
```

Both download the official Obscura release, check its SHA-256 and install it. Then try:

```bash
obscura fetch https://example.com --dump text
```

**iPhone or iPad:** use a [cloud terminal in Safari](AI-SETUP.md#iphone-and-ipad). **Using an AI agent?** Give it [AI-SETUP.md](AI-SETUP.md).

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

## Rendering

Official release archives and the Docker image include the rendering engine.
It provides CSS layout and paint, viewport and full-page screenshots,
scroll-aware fixed and sticky geometry, activity-driven CDP screencasting, and
raster PDF export without starting Chromium.

```javascript
await page.setViewport({ width: 1440, height: 1000 });
await page.goto('https://example.com', { waitUntil: 'load' });
await page.screenshot({ path: 'page.png', fullPage: true });
await page.pdf({ path: 'page.pdf', format: 'A4', printBackground: true });
```

The current implementation covers block, inline, flex, grid, table, float,
positioning, overflow, transform, text, image, SVG, canvas, background, border,
and animation paths. It remains an evolving independent
engine: long-tail CSS, some Web APIs, media playback, compositor effects, and
platform font rasterization may differ from Chromium. The existing
[Puppeteer](docs/Use-with-Puppeteer.md),
[Playwright](docs/Use-with-Playwright.md), and
[MCP](docs/Use-the-MCP-server.md) guides cover their capture APIs and limits.

### Start the CDP server

```bash
obscura serve --port 9222

# With stealth mode (anti-detection + tracker blocking)
obscura serve --port 9222 --stealth
```

### Scrape in parallel

```bash
obscura scrape url1 url2 url3 ... \
  --concurrency 25 \
  --eval "document.querySelector('h1').textContent" \
  --format json

# Suppress scrape progress on stderr for script-friendly output
obscura scrape https://example.com --quiet --format json

# Scrape workers inherit the global proxy
obscura --proxy http://127.0.0.1:8080 scrape https://example.com https://news.ycombinator.com
```

## Puppeteer / Playwright

[Media preference emulation](docs/CDP-media.md) covers color-scheme and reduced-motion overrides.

### Puppeteer

```bash
npm install puppeteer-core
```

```javascript
import puppeteer from 'puppeteer-core';

const browser = await puppeteer.connect({
  browserWSEndpoint: 'ws://127.0.0.1:9222/devtools/browser',
});

const page = await browser.newPage();
await page.goto('https://news.ycombinator.com');

const stories = await page.evaluate(() =>
  Array.from(document.querySelectorAll('.titleline > a'))
    .map(a => ({ title: a.textContent, url: a.href }))
);
console.log(stories);

await browser.disconnect();
```

### Playwright

```bash
npm install playwright-core
```

```javascript
import { chromium } from 'playwright-core';

const browser = await chromium.connectOverCDP({
  endpointURL: 'ws://127.0.0.1:9222',
});

const page = await browser.newContext().then(ctx => ctx.newPage());
await page.goto('https://en.wikipedia.org/wiki/Web_scraping');
console.log(await page.title());

await browser.close();
```

### Form submission & login

```javascript
await page.goto('https://quotes.toscrape.com/login');
await page.evaluate(() => {
  document.querySelector('#username').value = 'admin';
  document.querySelector('#password').value = 'admin';
  document.querySelector('form').submit();
});
// Obscura handles the POST, follows the 302 redirect, maintains cookies
```

## Benchmarks

Page load:

| Page | Obscura | Chrome |
|------|---------|--------|
| Static HTML | **51 ms** | ~500 ms |
| JS + XHR + fetch | **84 ms** | ~800 ms |
| Dynamic scripts | **78 ms** | ~700 ms |

The full benchmark suite (WPT conformance, obstacle course, real-world corpus, and vs-Chrome speed) lives in a separate repo: https://github.com/h4ckf0r0day/obscura-benchmark

## Stealth Mode

Build with `--features render,stealth`, then enable stealth at runtime with the
global `--stealth` flag. The stealth build includes the complete rendering
engine; enabling stealth does not remove screenshot, screencast, PDF, CDP, or
MCP functionality.

Use `--stealth --platform android` to test a [phone layout](docs/Configure-stealth-and-proxies.md#android-and-viewport-size)
with a 412 × 839 viewport, touch input, an Android User-Agent and mobile client hints.

### Anti-fingerprinting
- Per-session fingerprint randomization (GPU, screen, canvas, audio, battery)
- Realistic `navigator.userAgentData` (Chrome 145, high-entropy values)
- `event.isTrusted = true` for dispatched events
- Hidden internal properties (`Object.keys(window)` safe)
- Native function masking (`Function.prototype.toString()` → `[native code]`)
- `navigator.webdriver = false`

### Tracker Blocking
- 3,520 domains blocked
- Blocks analytics, ads, telemetry, and fingerprinting scripts
- Prevents trackers from loading entirely
- Enabled automatically with `--stealth`

## CDP API

Obscura implements the Chrome DevTools Protocol for Puppeteer/Playwright compatibility.

| Domain | Methods |
|--------|---------|
| **Target** | createTarget, closeTarget, attachToTarget, createBrowserContext, disposeBrowserContext |
| **Page** | navigate, getFrameTree, lifecycleEvents, captureScreenshot, start/stopScreencast, printToPDF |
| **Runtime** | evaluate, callFunctionOn, getProperties, addBinding |
| **DOM** | getDocument, querySelector, querySelectorAll, getOuterHTML, resolveNode |
| **Network** | enable, setCookies, getCookies, setExtraHTTPHeaders, setUserAgentOverride |
| **Fetch** | enable, continueRequest, fulfillRequest, failRequest (live interception), takeResponseBodyAsStream |
| **IO** | read, close (stream a large response body in chunks) |
| **Storage** | getCookies, setCookies, deleteCookies |
| **Input** | dispatchMouseEvent, dispatchKeyEvent |
| **LP** | getMarkdown (DOM-to-Markdown conversion) |

Fetch interception pauses matching main-document HTTP requests before transport. Fulfillment supplies the document body without contacting the server; continuation URL, method, body, and header overrides apply to that request only.

To download a large resource without one giant `Network.getResponseBody` blob, call `Fetch.takeResponseBodyAsStream` then read it in chunks with `IO.read` / `IO.close`. Response bodies over the cache limit (`OBSCURA_NETWORK_BODY_BUFFER_BYTES`, default 2 MiB) are not retained, so raise that limit when you intend to stream large downloads.
## CLI Reference

### Tuning V8

Obscura embeds V8 directly. Use `--v8-flags` to pass raw flags through to V8, same syntax as Chromium's `--js-flags` and Node's command-line flags. Most common use is raising the heap cap to fix `JavaScript heap out of memory` on JS-heavy pages:

```bash
obscura --v8-flags "--max-old-space-size=4096" fetch https://example.com
```

### Heavy SPAs (script execution budget)

Obscura caps the page's script-execution phase so one slow or hung page cannot stall a worker. The default budget is 30s; pages that finish sooner return immediately, so the cap only affects pages that keep running. A very heavy React/Vue/Angular SPA on a slow network can need more time to boot before it fires its data requests. Raise the budget with `OBSCURA_SCRIPT_DEADLINE_MS` (milliseconds), and pair it with a matching navigation timeout in your CDP client:

```bash
OBSCURA_SCRIPT_DEADLINE_MS=60000 obscura serve --port 9222
```

Modules that enhance an already-rendered page have a separate 3s per-module budget so one non-essential module cannot hold navigation open. Raise it for legitimate long-running modules such as a Vite HMR client:

```bash
OBSCURA_MODULE_BUDGET_MS=10000 obscura serve --port 9222
```

An unmounted SPA shell already gives its app modules the full `OBSCURA_SCRIPT_DEADLINE_MS` budget. `OBSCURA_FETCH_TIMEOUT_MS` controls the module's network request, not its evaluation time. See [Environment variables](docs/Environment-variables.md) for the complete timeout model.

### `obscura serve`

Start a CDP WebSocket server.

| Flag | Default | Description |
|------|---------|-------------|
| `--port` | `9222` | WebSocket port |
| `--proxy` | — | HTTP/SOCKS5 proxy URL |
| `--stealth` | off | Enable anti-detection + tracker blocking |
| `--workers` | `1` | Number of parallel worker processes |
| `--worker-max-connections` | off | Recycle a worker after N CDP connections (needs `--workers` > 1) |
| `--worker-max-rss` | off | Recycle a worker above this many MB resident (Linux) |
| `--worker-max-age` | off | Recycle a worker after this many seconds |
| `--worker-drain-timeout` | `120` | Seconds a replaced worker may finish its live connections before it is killed |
| `--font-dir` | — | Recursively load fonts once per worker (repeatable; render build) |

With multiple workers, exited children are reaped and restarted. New connections
use ready workers only. CDP connections prefer the worker with the fewest
active CDP connections, with round robin for ties. Discovery requests still
use round robin and do not count toward CDP load. A worker returns HTTP 503
at its CDP connection limit, and the balancer returns HTTP 503 if no worker
is ready. Clients must reconnect after a worker crash.

The `--worker-max-*` options recycle workers gracefully: a replacement starts
first, new connections go only to it, and the old worker keeps serving the
connections it already has until they close (or the drain timeout passes), then
exits. Each recycle is logged with its reason.
Worker errors remain visible on stderr.

### `obscura fetch <URL>`

Fetch and render a single page.

| Flag | Default | Description |
|------|---------|-------------|
| `--dump` | `html` | Output: `html`, `text`, `links`, `markdown`, `assets` (NDJSON of every sub-resource URL the page references), or `original` (raw response body) |
| `--eval` | — | JavaScript expression to evaluate |
| `--wait-until` | `load` | Wait: `load`, `domcontentloaded`, `networkidle0`. Network idle counts normal and stealth requests and requires a 500 ms quiet window within `--timeout`; an expired deadline is an error. |
| `--timeout` | `30` | Maximum navigation time in seconds |
| `--wait` | adaptive, up to `5` | Post-load settling; an explicit value is a fixed delay in seconds |
| `--selector` | — | Wait for CSS selector |
| `-s`, `--screenshot` | — | Write a PNG screenshot (single URL; render-enabled build) |
| `--stealth` | off | Anti-detection mode |
| `--output` | — | Write dump or eval output to a file |
| `--quiet` | off | Suppress banner |
| `--proxy` | — | Inherited global HTTP/SOCKS5 proxy URL |

### `obscura fetch --file <path>`

Check a list of URLs with raw HTTP requests. Supply one URL per line, or use
`--file -` to read from stdin. Blank lines and lines starting with `#` are
skipped. Batch mode defaults to `--dump original` and accepts only that format.

```bash
obscura fetch --file urls.txt --concurrency 4 --output results.ndjson
```

A single URL with `--dump original` writes the response body. Batch mode writes
one JSON status record per URL in input order, to stdout or the `--output` file.
HTTP responses include the status code and body size in bytes. Request errors
include an `error` message. Use `scrape` for rendered batch output.

### `obscura scrape <URL...>`

Scrape multiple URLs in parallel with worker processes.

`scrape` and `fetch --file ... --dump original` keep at most `--concurrency`
jobs active, starting the next URL as soon as a slot becomes available. Results
remain in input order. URL input and completed results are still held in memory.

| Flag | Default | Description |
|------|---------|-------------|
| `--concurrency` | `10` | Parallel workers |
| `--eval` | — | JS expression per page |
| `--format` | `json` | Output: `json` or `text` |
| `--quiet` | off | Suppress scrape progress on stderr |
| `--proxy` | — | Inherited global HTTP/SOCKS5 proxy URL for all workers |

## MCP (Model Context Protocol)

Obscura ships an MCP server that exposes browser automation tools to AI agents (Claude Desktop, Cursor, etc.).

### Start

**stdio** (default) — for Claude Desktop and MCP clients that launch a subprocess:

```bash
obscura mcp
```

**HTTP** — for clients that connect over the network:

```bash
obscura mcp --http --port 8080
# endpoint: http://127.0.0.1:8080/mcp
```

Optional flags (both transports):

| Flag | Description |
|------|-------------|
| `--proxy <URL>` | HTTP/SOCKS5 proxy |
| `--user-agent <UA>` | Custom User-Agent string |
| `--font-dir <DIR>` | Load additional fonts before rendering (repeatable; render build) |
| `--stealth` | Enable anti-detection mode |

### Claude Desktop config

```json
{
  "mcpServers": {
    "obscura": {
      "command": "obscura",
      "args": ["mcp"]
    }
  }
}
```

### Tools

| Tool | Description |
|------|-------------|
| `browser_navigate` | Navigate to a URL (`url`, optional `waitUntil`: `load` / `domcontentloaded` / `networkidle0`) |
| `browser_snapshot` | Return the current page URL, title, readable body text, and element references |
| `browser_screenshot` | Return the current page as an MCP PNG image (render-enabled build) |
| `browser_pdf` | Return the current page as an embedded PDF resource (render-enabled build) |
| `browser_click` | Click by current snapshot reference or CSS selector |
| `browser_fill` | Set an input value by reference or selector (triggers `input` + `change`) |
| `browser_type` | Append text to an input |
| `browser_press_key` | Dispatch a keyboard event (`key`, optional `selector`) |
| `browser_select_option` | Select an `<option>` by value or text |
| `browser_evaluate` | Evaluate a JavaScript expression and return the result |
| `browser_wait_for` | Wait for a CSS selector to appear (`selector`, optional `timeout` in seconds) |
| `browser_network_requests` | List network requests made by the current page |
| `browser_console_messages` | Return console messages logged by the page |
| `browser_close` | Close the page and reset browser state |

The MCP server exposes still-image and PDF output. Use CDP when you need the
streaming `Page.startScreencast` protocol.

## What this fork changes

- New name and a shorter README (`README.md` was modified from the original)
- Added a Bengali quick-start guide (`docs/README.bn.md`)
- Added ready-to-run Python scripts in [`examples/`](examples/README.md): scrape pages to CSV, and watch a page for changes
- Added one-command installers (`setup.sh`, and `setup.ps1` for Windows), a Codespaces setup, and a guide for AI agents ([`AI-SETUP.md`](AI-SETUP.md))
- Repository maintainer set to md46-rgb (`.github/CODEOWNERS`)

The engine code is unchanged from Obscura.

## License and credits

NexCrawl is released under the [Apache License 2.0](LICENSE), the same license as Obscura.
The engine was created by [h4ckf0r0day and the Obscura contributors](https://github.com/h4ckf0r0day/obscura).
This is an unofficial fork; it is not affiliated with or endorsed by the Obscura project.

---
