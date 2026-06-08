#!/bin/sh
# TokenRelief installer (macOS + Linux). Windows users: use Scoop (see README).
#   curl -fsSL https://raw.githubusercontent.com/sdkfile/homebrew-tap/main/install.sh | sh
set -eu

REPO="sdkfile/homebrew-tap"
BIN="tokenrelief"

os="$(uname -s)"
arch="$(uname -m)"
target=""
case "$os" in
  Darwin)
    case "$arch" in
      arm64|aarch64) target="aarch64-apple-darwin" ;;
      x86_64)        target="x86_64-apple-darwin" ;;
    esac ;;
  Linux)
    case "$arch" in
      aarch64|arm64) target="aarch64-unknown-linux-musl" ;;
      x86_64)        target="x86_64-unknown-linux-musl" ;;
    esac ;;
  *)
    echo "Unsupported OS: $os. On Windows install via Scoop — see https://github.com/$REPO" >&2
    exit 1 ;;
esac
[ -n "$target" ] || { echo "Unsupported architecture: $arch" >&2; exit 1; }

tag="$(curl -fsSL "https://api.github.com/repos/$REPO/releases/latest" \
  | grep '"tag_name"' | head -1 | cut -d'"' -f4)"
[ -n "$tag" ] || { echo "Could not resolve latest release of $REPO" >&2; exit 1; }

asset="${BIN}-${tag}-${target}.tar.gz"
url="https://github.com/$REPO/releases/download/$tag/$asset"

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
echo "Downloading $asset ..."
curl -fsSL "$url" -o "$tmp/pkg.tar.gz"

# Verify checksum if published alongside the asset.
if curl -fsSL "$url.sha256" -o "$tmp/pkg.sha256" 2>/dev/null; then
  ( cd "$tmp" && want="$(cut -d' ' -f1 pkg.sha256)" \
    && got="$(shasum -a 256 pkg.tar.gz | cut -d' ' -f1)" \
    && [ "$want" = "$got" ] || { echo "Checksum mismatch" >&2; exit 1; } )
fi

tar -C "$tmp" -xzf "$tmp/pkg.tar.gz"
dest="${TOKENRELIEF_BIN_DIR:-$HOME/.local/bin}"
mkdir -p "$dest"
install "$tmp/${BIN}-${tag}-${target}/${BIN}" "$dest/${BIN}"

echo "Installed ${BIN} ${tag} -> $dest/${BIN}"
case ":$PATH:" in
  *":$dest:"*) ;;
  *) echo "Add to PATH:  export PATH=\"$dest:\$PATH\"" ;;
esac
