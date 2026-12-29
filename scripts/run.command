#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

if [ ! -d "$PROJECT_DIR/backend/venv" ]; then
    echo "ERROR: backend/venv not found. Run scripts/install.command first."
    read -n 1 -s -r -p "Press any key to exit..."
    exit 1
fi

cleanup() {
    echo
    echo "Stopping YashYT..."
    [ -n "${BACKEND_PID:-}" ] && kill "$BACKEND_PID" 2>/dev/null || true
    [ -n "${FRONTEND_PID:-}" ] && kill "$FRONTEND_PID" 2>/dev/null || true
    exit 0
}
trap cleanup EXIT INT TERM

cd "$PROJECT_DIR/backend"
source venv/bin/activate
uvicorn app.main:app --host 127.0.0.1 --port 8000 --reload &
BACKEND_PID=$!

sleep 2

cd "$PROJECT_DIR/frontend"
npm run dev -- --host 0.0.0.0 &
FRONTEND_PID=$!

LAN_IP=$(ipconfig getifaddr en0 2>/dev/null || ipconfig getifaddr en1 2>/dev/null || true)

echo
echo "=========================================="
echo " YashYT is Running"
echo "=========================================="
echo " Local:   http://localhost:5173"
[ -n "$LAN_IP" ] && echo " LAN:     http://$LAN_IP:5173"
echo " Backend: http://127.0.0.1:8000"
echo " Press Ctrl+C to stop."
echo "=========================================="

wait
