#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

if [ ! -d "$PROJECT_DIR/backend/venv" ]; then
    echo "ERROR: backend/venv not found. Run ./scripts/install.sh first."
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

# Start Backend
cd "$PROJECT_DIR/backend"
source venv/bin/activate
uvicorn app.main:app --host 127.0.0.1 --port 8000 --reload &
BACKEND_PID=$!

sleep 2

# Start Frontend
cd "$PROJECT_DIR/frontend"
npm run dev -- --host 0.0.0.0 &
FRONTEND_PID=$!

LAN_IP=$(hostname -I 2>/dev/null | awk '{print $1}')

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
