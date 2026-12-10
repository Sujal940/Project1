#!/usr/bin/env bash
set -euo pipefail

python3 server.py >/tmp/server.log 2>&1 &
SERVER_PID=$!
trap 'kill $SERVER_PID 2>/dev/null || true' EXIT

sleep 1
curl -fsS http://127.0.0.1:8000/index.html | grep -q "Service is running"
echo "Web test passed"
