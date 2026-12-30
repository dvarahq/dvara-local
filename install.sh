#!/usr/bin/env sh
set -eu

REPO="dvarahq/dvara-local"
TARGET_DIR="${DVARA_LOCAL_DIR:-dvara-local}"
ARCHIVE_URL="https://github.com/${REPO}/releases/latest/download/dvara-local.tar.gz"

echo "==> Installing dvara-local into ./${TARGET_DIR}"

if ! command -v docker >/dev/null 2>&1; then
  echo "Error: Docker is required. Install Docker Desktop or Docker Engine first." >&2
  exit 1
fi

if ! docker compose version >/dev/null 2>&1; then
  echo "Error: Docker Compose v2 ('docker compose') is required." >&2
  exit 1
fi

if ! docker info >/dev/null 2>&1; then
  echo "Error: Docker daemon is not running. Start Docker and try again." >&2
  exit 1
fi

TMP_ARCHIVE="$(mktemp)"
trap 'rm -f "$TMP_ARCHIVE"' EXIT

echo "==> Downloading latest dvara-local bundle..."
curl -fsSL "$ARCHIVE_URL" -o "$TMP_ARCHIVE"

mkdir -p "$TARGET_DIR"
tar -xzf "$TMP_ARCHIVE" -C "$TARGET_DIR" --strip-components=1
chmod +x "${TARGET_DIR}/dvara-local"

cd "$TARGET_DIR"
exec ./dvara-local up "$@"
