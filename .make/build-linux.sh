#!/usr/bin/env bash
set -euo pipefail

BINARY_NAME="coati"
CMD_PATH="./coati/cmd/coati"
ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
TARGET_DIR="${TARGET_DIR:-$ROOT_DIR/target}"
LDFLAGS="-s -w"

mkdir -p "$TARGET_DIR/release"
cd "$ROOT_DIR"
CGO_ENABLED=0 GOOS=linux go build -trimpath -ldflags="$LDFLAGS" -o "$TARGET_DIR/release/$BINARY_NAME" "$CMD_PATH"
echo "Release binary ready at: $TARGET_DIR/release/$BINARY_NAME"
