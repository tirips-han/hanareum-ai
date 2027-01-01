#!/usr/bin/env sh
# TIRIPS Hanareum — Official macOS / Linux / Raspberry Pi 1-Line Installer
# Usage: curl -fsSL https://tirips-han.github.io/hanareum-ai/install.sh | sh
# Optional env vars:
#   HANAREUM_VERSION=v0.9.9           # Pin specific tag (default: latest)
#   HANAREUM_INSTALL_DIR=$HOME/.hanareum
#   HANAREUM_NO_PATH=1                # Skip shell profile PATH update

set -eu

REPO="tirips-han/hanareum-ai"
INSTALL_DIR="${HANAREUM_INSTALL_DIR:-$HOME/.hanareum}"
BIN_DIR="${HANAREUM_BIN_DIR:-$HOME/.local/bin}"

info() { printf '\033[1;36m[Hanareum]\033[0m %s\n' "$1"; }
ok()   { printf '\033[1;32m[Hanareum]\033[0m %s\n' "$1"; }
warn() { printf '\033[1;33m[Hanareum]\033[0m %s\n' "$1"; }
fail() { printf '\033[1;31m[Hanareum ERROR]\033[0m %s\n' "$1" >&2; exit 1; }

need_cmd() {
  command -v "$1" >/dev/null 2>&1 || fail "Required command '$1' not found. Please install it and retry."
}

download_file() {
  url="$1"
  out="$2"
  if command -v curl >/dev/null 2>&1; then
    curl -fL --retry 3 --silent --show-error "$url" -o "$out"
  elif command -v wget >/dev/null 2>&1; then
    wget -qO "$out" "$url"
  else
    fail "Either 'curl' or 'wget' is required."
  fi
}

resolve_latest_tag() {
  if [ -n "${HANAREUM_VERSION:-}" ]; then
    case "$HANAREUM_VERSION" in
      v*) printf '%s' "$HANAREUM_VERSION" ;;
      *)  printf 'v%s' "$HANAREUM_VERSION" ;;
    esac
    return 0
  fi
  # Method 1: Follow /releases/latest redirect (no anonymous GitHub API rate limit!)
  if command -v curl >/dev/null 2>&1; then
    loc=$(curl -fsSI "https://github.com/$REPO/releases/latest" 2>/dev/null | tr -d '\r' | awk 'tolower($1)=="location:" {print $2; exit}')
    tag=$(printf '%s' "$loc" | sed -n 's#.*/tag/\(v[0-9A-Za-z._-]*\)$#\1#p')
    if [ -n "$tag" ]; then
      printf '%s' "$tag"
      return 0
    fi
  fi
  # Method 2: GitHub API fallback
  if command -v curl >/dev/null 2>&1; then
    api_body=$(curl -fsSL "https://api.github.com/repos/$REPO/releases/latest")
  else
    api_body=$(wget -qO- "https://api.github.com/repos/$REPO/releases/latest")
  fi
  tag=$(printf '%s' "$api_body" | sed -n 's/.*"tag_name"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -n 1)
  [ -n "$tag" ] || fail "Could not resolve latest release tag from $REPO"
  printf '%s' "$tag"
}

compute_sha256() {
  f="$1"
  if command -v sha256sum >/dev/null 2>&1; then
    sha256sum "$f" | awk '{print tolower($1)}'
  elif command -v shasum >/dev/null 2>&1; then
    shasum -a 256 "$f" | awk '{print tolower($1)}'
  else
    fail "Neither 'sha256sum' nor 'shasum' is available for SHA-256 verification."
  fi
}

need_cmd tar
need_cmd uname

OS_RAW="$(uname -s)"
ARCH_RAW="$(uname -m)"

case "$OS_RAW" in
  Darwin)
    PLATFORM="macOS-Universal"
    ;;
  Linux)
    case "$ARCH_RAW" in
      x86_64|amd64)  PLATFORM="Linux-x64" ;;
      aarch64|arm64) PLATFORM="Linux-ARM64" ;;
      *) fail "Unsupported Linux architecture: $ARCH_RAW (supported: x86_64, aarch64/arm64)" ;;
    esac
    ;;
  *)
    fail "Unsupported OS: $OS_RAW. On Windows PowerShell, run: irm https://tirips-han.github.io/hanareum-ai/install.ps1 | iex"
    ;;
esac

printf '\n  ============================================================\n'
printf '   TIRIPS Hanareum — Official One-Line Installer (%s)\n' "$PLATFORM"
printf '   Ultra-Light Local AI Agent · Zero Sudo · SHA-256 Verified\n'
printf '  ============================================================\n\n'

TAG="$(resolve_latest_tag)"
ASSET="TIRIPS-Hanareum-${TAG}-${PLATFORM}.tar.gz"
BASE_URL="https://github.com/${REPO}/releases/download/${TAG}"

info "Latest version : $TAG"
info "Target package : $ASSET"
info "Install folder : $INSTALL_DIR"

TMP_DIR="$(mktemp -d 2>/dev/null || mktemp -d -t hanareum)"
cleanup() { rm -rf "$TMP_DIR"; }
trap cleanup EXIT INT TERM

ARCHIVE_PATH="${TMP_DIR}/${ASSET}"
SUMS_PATH="${TMP_DIR}/SHA256SUMS.txt"

info "Downloading $ASSET ..."
download_file "${BASE_URL}/${ASSET}" "$ARCHIVE_PATH"
download_file "${BASE_URL}/SHA256SUMS.txt" "$SUMS_PATH"

info "Verifying SHA-256 integrity..."
EXPECTED_HASH="$(awk -v target="$ASSET" '{f=$2; sub(/^\*/, "", f); if (f == target) { print tolower($1); exit }}' "$SUMS_PATH")"
[ -n "$EXPECTED_HASH" ] || fail "SHA-256 entry for $ASSET not found in SHA256SUMS.txt! Aborting."
ACTUAL_HASH="$(compute_sha256 "$ARCHIVE_PATH")"
[ "$ACTUAL_HASH" = "$EXPECTED_HASH" ] || fail "SHA-256 mismatch! Expected $EXPECTED_HASH, got $ACTUAL_HASH"
ok "SHA-256 verified: $ACTUAL_HASH"

info "Extracting archive..."
mkdir -p "${TMP_DIR}/extract"
tar -xzf "$ARCHIVE_PATH" -C "${TMP_DIR}/extract"

BIN_FOUND="$(find "${TMP_DIR}/extract" -type f -name hanareum | head -n 1)"
[ -n "$BIN_FOUND" ] || fail "hanareum binary not found inside archive."
PKG_ROOT="$(dirname "$BIN_FOUND")"

mkdir -p "$INSTALL_DIR" "$BIN_DIR"

# Install binary, launchers & license while preserving any existing user workspace/
cp -f "$PKG_ROOT/hanareum" "$INSTALL_DIR/hanareum"
chmod +x "$INSTALL_DIR/hanareum"
for extra in start_hanareum.sh Start_Hanareum_macOS.command THIRD_PARTY_LICENSES.md; do
  if [ -f "$PKG_ROOT/$extra" ]; then
    cp -f "$PKG_ROOT/$extra" "$INSTALL_DIR/$extra"
    case "$extra" in *.sh|*.command) chmod +x "$INSTALL_DIR/$extra" ;; esac
  fi
done

if [ -d "$PKG_ROOT/workspace" ]; then
  if [ ! -d "$INSTALL_DIR/workspace" ]; then
    cp -R "$PKG_ROOT/workspace" "$INSTALL_DIR/workspace"
  else
    info "Existing workspace preserved at $INSTALL_DIR/workspace"
  fi
fi

# On macOS, clear Gatekeeper quarantine xattr on the freshly downloaded package
if [ "$OS_RAW" = "Darwin" ] && command -v xattr >/dev/null 2>&1; then
  xattr -dr com.apple.quarantine "$INSTALL_DIR" 2>/dev/null || true
fi

# Create clean launcher symlink in ~/.local/bin/hanareum
ln -sf "$INSTALL_DIR/hanareum" "$BIN_DIR/hanareum"

# Add ~/.local/bin to shell PATH if not already present
if [ "${HANAREUM_NO_PATH:-0}" != "1" ]; then
  case ":${PATH:-}:" in
    *":$BIN_DIR:"*) ;;
    *)
      EXPORT_LINE="export PATH=\"$BIN_DIR:\$PATH\""
      for rc in "$HOME/.zshrc" "$HOME/.bashrc" "$HOME/.profile"; do
        if [ -f "$rc" ]; then
          if ! grep -Fq "$BIN_DIR" "$rc" 2>/dev/null; then
            printf '\n# Added by TIRIPS Hanareum installer\n%s\n' "$EXPORT_LINE" >> "$rc"
            ok "Updated PATH in $rc"
          fi
        fi
      done
      ;;
  esac
fi

printf '\n'
ok "TIRIPS Hanareum $TAG installed successfully!"
printf '  Location : %s\n' "$INSTALL_DIR"
printf '  Binary   : %s/hanareum\n' "$BIN_DIR"
printf '\n  Start now:\n'
if [ -n "${SSH_CONNECTION:-}" ] || ([ "$OS_RAW" = "Linux" ] && [ -z "${DISPLAY:-}" ] && [ -z "${WAYLAND_DISPLAY:-}" ]); then
  printf '    %s/hanareum --no-open serve --host 127.0.0.1 --port 1900\n' "$BIN_DIR"
  printf '    (Headless / Raspberry Pi SSH detected — access via Tailscale or SSH tunnel on port 1900)\n\n'
else
  printf '    %s/hanareum\n' "$BIN_DIR"
  printf '    (Or open a new terminal and type: hanareum)\n\n'
fi
