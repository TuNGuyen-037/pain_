#!/bin/sh
set -eu
APP_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
APP_FILE="$APP_DIR/index.html"

if command -v xdg-open >/dev/null 2>&1; then
    xdg-open "$APP_FILE"
elif command -v open >/dev/null 2>&1; then
    open "$APP_FILE"
else
    printf '%s\n' "No supported browser opener found. Open this file in a browser:" "$APP_FILE" >&2
    exit 1
fi
