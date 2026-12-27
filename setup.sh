#!/bin/sh
# NexCrawl setup: installs the official Obscura release for this device.
# Works on Linux, macOS, WSL and Android (Termux). In Git Bash on Windows it
# hands over to setup.ps1.
#
#   curl -fsSL https://raw.githubusercontent.com/md46-rgb/NexCrawl/main/setup.sh | sh
#   wget -qO- https://raw.githubusercontent.com/md46-rgb/NexCrawl/main/setup.sh | sh
#
# Options (environment variables):
#   OBSCURA_INSTALL_DIR   where to put the programs (default: ~/.local/bin)
#   OBSCURA_RELEASE_URL   where to download from (default: latest Obscura release)
#   OBSCURA_NO_PATH=1     do not change your shell profile
set -eu

RELEASE_URL="${OBSCURA_RELEASE_URL:-https://github.com/h4ckf0r0day/obscura/releases/latest/download}"
SETUP_URL="https://raw.githubusercontent.com/md46-rgb/NexCrawl/main/setup.sh"
PS1_URL="https://raw.githubusercontent.com/md46-rgb/NexCrawl/main/setup.ps1"
CLOUD_HELP="Use the free cloud terminal instead: https://codespaces.new/md46-rgb/NexCrawl"
CONTAINER="nexcrawl"

say() { printf '%s\n' "$*"; }
die() { printf 'Error: %s\n' "$*" >&2; exit 1; }
have() { command -v "$1" >/dev/null 2>&1; }

download() { # URL FILE
    if have curl; then curl -fsSL --retry 3 -o "$2" "$1"
    else wget -q -O "$2" "$1"; fi
}

add_to_path() {
    dir="$1"
    case ":$PATH:" in *":$dir:"*) return ;; esac
    line="export PATH=\"$dir:\$PATH\""
    if [ "${OBSCURA_NO_PATH:-}" != 1 ]; then
        case "${SHELL:-}" in
            */zsh) profile="${ZDOTDIR:-$HOME}/.zshrc" ;;
            */bash) if [ "$(uname -s)" = Darwin ]; then profile="$HOME/.bash_profile"; else profile="$HOME/.bashrc"; fi ;;
            */fish) profile="${XDG_CONFIG_HOME:-$HOME/.config}/fish/conf.d/nexcrawl.fish"
                    line="set -gx PATH \"$dir\" \$PATH" ;;
            *) profile="$HOME/.profile" ;;
        esac
        if grep -qF "$line" "$profile" 2>/dev/null ||
            { mkdir -p "$(dirname "$profile")" && printf '\n# NexCrawl\n%s\n' "$line" >> "$profile"; } 2>/dev/null; then
            say "Added to your PATH in $profile. New terminals will find it."
            say "For this terminal, run:"
            say "  $line"
            return
        fi
    fi
    say "Add it to your PATH:"
    say "  $line"
}

setup_termux() {
    case "$(uname -m)" in
        aarch64|arm64|x86_64) ;;
        *) die "this device is not 64-bit, so Obscura cannot run on it. $CLOUD_HELP" ;;
    esac
    # Obscura needs glibc, which Android does not have, so it runs inside Ubuntu.
    if ! have proot-distro; then
        say "Installing proot-distro..."
        pkg install -y proot-distro || die "could not install proot-distro. Run 'pkg update' and try again."
    fi
    if ! proot-distro login "$CONTAINER" -- true >/dev/null 2>&1; then
        say "Installing Ubuntu (this can take a few minutes)..."
        # The second source is a mirror, for when Docker Hub refuses the download.
        proot-distro install ubuntu:24.04 --name "$CONTAINER" ||
            proot-distro install public.ecr.aws/docker/library/ubuntu:24.04 --name "$CONTAINER" ||
            die "could not install Ubuntu. Run 'pkg upgrade' to get the newest proot-distro and try again."
    fi
    proot-distro login "$CONTAINER" -- sh -c "
        set -e
        export DEBIAN_FRONTEND=noninteractive
        apt-get update
        apt-get install -y curl ca-certificates
        curl -fsSL '$SETUP_URL' -o /tmp/nexcrawl-setup.sh
        OBSCURA_INSTALL_DIR=/usr/local/bin OBSCURA_RELEASE_URL='$RELEASE_URL' sh /tmp/nexcrawl-setup.sh
    " || die "setup inside Ubuntu failed."

    # A normal 'obscura' command in Termux that runs the one inside Ubuntu.
    cat > "$PREFIX/bin/obscura" <<WRAP
#!$PREFIX/bin/sh
exec proot-distro login $CONTAINER -- env OBSCURA_MCP_TOKEN="\${OBSCURA_MCP_TOKEN:-}" \\
    sh -c 'cd "\$1" 2>/dev/null || true; shift; exec /usr/local/bin/obscura "\$@"' sh "\$PWD" "\$@"
WRAP
    chmod 755 "$PREFIX/bin/obscura"
    say "Done. Try: obscura fetch https://example.com --dump text"
}

setup_native() {
    case "$(uname -s)" in
        Linux) os=linux ;;
        Darwin) os=macos ;;
        MINGW*|MSYS*|CYGWIN*)
            say "Windows found, starting the PowerShell setup..."
            exec powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "irm $PS1_URL | iex" ;;
        *) die "this system ($(uname -s)) is not supported. $CLOUD_HELP" ;;
    esac
    case "$(uname -m)" in
        x86_64|amd64) arch=x86_64 ;;
        aarch64|arm64) arch=aarch64 ;;
        *) die "this processor ($(uname -m)) is not supported. $CLOUD_HELP" ;;
    esac
    have curl || have wget || die "curl or wget is needed. Install one and try again."
    if [ "$os" = linux ] && { ldd --version 2>&1 || true; } | grep -qi musl; then
        die "this Linux uses musl (such as Alpine), and Obscura needs glibc. $CLOUD_HELP"
    fi
    if have sha256sum; then sha="sha256sum"; elif have shasum; then sha="shasum -a 256"
    else die "sha256sum or shasum is needed to check the download."; fi

    dir="${OBSCURA_INSTALL_DIR:-$HOME/.local/bin}"
    file="obscura-$arch-$os.tar.gz"
    tmp="$(mktemp -d)"
    trap 'rm -rf "$tmp"' EXIT

    say "Downloading $file (about 70 MB)..."
    download "$RELEASE_URL/$file" "$tmp/$file" || die "download failed."
    download "$RELEASE_URL/SHA256SUMS" "$tmp/SHA256SUMS" || die "checksum download failed."
    want="$(awk -v f="$file" '$2 == f || $2 == "*" f { print $1 }' "$tmp/SHA256SUMS")"
    got="$($sha "$tmp/$file" | awk '{ print $1 }')"
    [ -n "$want" ] || die "no checksum listed for $file."
    [ "$want" = "$got" ] || die "checksum does not match, so nothing was installed."

    tar xzf "$tmp/$file" -C "$tmp"
    "$tmp/obscura" --help >/dev/null ||
        die "the program does not run here. Linux needs glibc 2.35 or newer (Ubuntu 22.04+, Debian 12+)."
    mkdir -p "$dir"
    for name in obscura obscura-worker; do
        cp "$tmp/$name" "$dir/$name.new"
        chmod 755 "$dir/$name.new"
        mv -f "$dir/$name.new" "$dir/$name"
    done

    say "Installed to $dir"
    add_to_path "$dir"
    say "Try: obscura fetch https://example.com --dump text"
}

main() {
    if [ -n "${TERMUX_VERSION:-}" ] || [ -d /data/data/com.termux/files/usr ] && [ -n "${PREFIX:-}" ]; then
        setup_termux
    else
        setup_native
    fi
}

# Everything runs from here, so a half-finished download does nothing.
main
