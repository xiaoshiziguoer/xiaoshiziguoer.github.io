# Sourced by preview.sh and publish.sh (run from the project folder).
# The site's build tools need Node.js 22 or newer. If the system Node is older,
# this uses a private copy in .tools/ instead: downloaded once from nodejs.org,
# checked against a pinned SHA-256, and never installed system-wide.

# Do not send Next.js usage statistics from this project.
NEXT_TELEMETRY_DISABLED=1
export NEXT_TELEMETRY_DISABLED

NODE_VERSION="v22.24.0"
NODE_SHA256_DARWIN_ARM64="3c50870c74752340f1413be9b5005f1b1d71dbbe8e1a890a9425568614a75b5b"

node_major() {
  node -p 'process.versions.node.split(".")[0]' 2>/dev/null || echo 0
}

if [ "$(node_major)" -lt 22 ]; then
  NODE_DIR="$PWD/.tools/node-$NODE_VERSION-darwin-arm64"
  if [ ! -x "$NODE_DIR/bin/node" ]; then
    if [ "$(uname -s)-$(uname -m)" != "Darwin-arm64" ]; then
      echo "Node.js 22 or newer is required. Install it from https://nodejs.org and run this again." >&2
      exit 1
    fi
    echo "Downloading Node.js $NODE_VERSION into .tools/ (one time only)..."
    mkdir -p "$PWD/.tools"
    tarball="$PWD/.tools/node-$NODE_VERSION-darwin-arm64.tar.gz"
    curl -fsSL -o "$tarball" "https://nodejs.org/dist/$NODE_VERSION/node-$NODE_VERSION-darwin-arm64.tar.gz"
    if ! echo "$NODE_SHA256_DARWIN_ARM64  $tarball" | shasum -a 256 -c - >/dev/null; then
      echo "The Node.js download did not match its expected checksum; nothing was installed." >&2
      rm -f "$tarball"
      exit 1
    fi
    tar -xzf "$tarball" -C "$PWD/.tools"
    rm -f "$tarball"
  fi
  PATH="$NODE_DIR/bin:$PATH"
  export PATH
fi
