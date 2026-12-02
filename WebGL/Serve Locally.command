#!/bin/bash
# Double-click this file (or run it) to serve the WebGL build locally.
cd "$(dirname "$0")" || exit 1

PORT=8123
# Find a free port in case something else is already using it
while lsof -nP -i :$PORT >/dev/null 2>&1; do
  PORT=$((PORT + 1))
done

echo "Serving Crochet at http://localhost:$PORT/  (press Ctrl-C to stop)"
( sleep 1; open "http://localhost:$PORT/" ) &
python3 -m http.server "$PORT"
