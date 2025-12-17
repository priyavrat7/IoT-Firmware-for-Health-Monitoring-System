#!/usr/bin/env bash
set -euo pipefail

SDK_DIR="gecko_sdk_4.3.2"

if [ -d "$SDK_DIR" ] && [ -n "$(ls -A "$SDK_DIR")" ]; then
  echo "SDK directory '$SDK_DIR' already exists and is not empty."
  echo "If you want to replace it with a submodule, remove or move the existing folder first."
  exit 1
fi

if [ $# -lt 1 ]; then
  echo "Usage: $0 <SDK_GIT_URL>"
  echo "Example:"
  echo "  $0 https://example.com/your/gecko_sdk_4.3.2.git"
  exit 1
fi

SDK_URL="$1"

echo "Adding submodule $SDK_URL -> $SDK_DIR"
git submodule add "$SDK_URL" "$SDK_DIR"
git submodule update --init --recursive
echo "Submodule added. Don't forget to commit .gitmodules and push."


