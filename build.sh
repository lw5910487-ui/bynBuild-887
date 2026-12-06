#!/usr/bin/env sh
# Production build for the React + Vite application.
set -eu
cd "$(dirname "$0")"
if ! command -v npm >/dev/null 2>&1; then
  echo "Error: Node.js and npm are required. Install Node.js first." >&2
  exit 1
fi
npm install
npm run build
printf '\nBuild completed. Production files are in: app/dist/\n'
