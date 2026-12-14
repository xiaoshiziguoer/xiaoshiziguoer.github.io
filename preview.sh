#!/bin/sh
# Preview the site on this computer at http://localhost:3000 (press Ctrl+C to stop).
set -e
cd "$(dirname "$0")"
. scripts/node-env.sh
[ -d node_modules ] || npm ci --ignore-scripts
npm run dev
