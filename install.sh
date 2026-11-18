#!/usr/bin/env bash
# usage: ./install.sh <host-dir>
# Upgrades the .glean/ at the host directory (it also makes one if absent).
# To install, copy the .glean/ directory; this script is the upgrade path.
# It refreshes what glean ships (glean.sh, README.md), seeds what is absent
# (the trays, distil.md), and never touches findings or the host-owned
# distil.md. Re-running changes nothing.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
target="${1:?usage: install.sh <host-dir>}"
[ -d "$target" ] || { echo "no such host dir: $target" >&2; exit 1; }

dest="$target/.glean"
mkdir -p "$dest"
# Source and destination can be the same file (./install.sh .): skip the copy.
[ "$REPO_DIR/.glean/glean.sh" -ef "$dest/glean.sh" ] ||
  cp -f "$REPO_DIR/.glean/glean.sh" "$dest/glean.sh"
chmod +x "$dest/glean.sh"
[ "$REPO_DIR/.glean/README.md" -ef "$dest/README.md" ] ||
  cp -f "$REPO_DIR/.glean/README.md" "$dest/README.md"
if [ ! -e "$dest/distil.md" ] && [ -e "$REPO_DIR/.glean/distil.md" ]; then
  cp "$REPO_DIR/.glean/distil.md" "$dest/distil.md"
fi
"$dest/glean.sh" init

echo "installed $dest"
