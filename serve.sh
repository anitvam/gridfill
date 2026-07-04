#!/usr/bin/env bash
# Serves the GridFill app on localhost.
# Usage: ./serve.sh [port]   (default port: 8000)

set -e

PORT="${1:-8000}"
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

cd "$DIR"

echo "Serving GridFill from $DIR"
echo "Open: http://localhost:$PORT"
echo "(Ctrl+C to stop)"
echo

if command -v python3 &> /dev/null; then
    python3 -m http.server "$PORT"
elif command -v python &> /dev/null; then
    python -m SimpleHTTPServer "$PORT"
elif command -v npx &> /dev/null; then
    npx --yes serve -l "$PORT" .
else
    echo "No suitable runtime found. Install Python 3 (or Node.js) and try again."
    exit 1
fi
