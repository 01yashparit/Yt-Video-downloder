#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

echo "=========================================="
echo " YashYT — Installing Dependencies (macOS)"
echo "=========================================="

if ! command -v python3 >/dev/null 2>&1; then
    echo "ERROR: python3 is not installed."
    read -n 1 -s -r -p "Press any key to exit..."
    exit 1
fi

if ! command -v npm >/dev/null 2>&1; then
    echo "ERROR: npm is not installed."
    read -n 1 -s -r -p "Press any key to exit..."
    exit 1
fi

mkdir -p "$PROJECT_DIR/downloads" "$PROJECT_DIR/temp"

echo "Creating Python virtual environment in backend/venv..."
cd "$PROJECT_DIR/backend"
python3 -m venv venv
source venv/bin/activate
pip install --upgrade pip
pip install -r requirements.txt

echo "Installing frontend dependencies..."
cd "$PROJECT_DIR/frontend"
npm install

echo
echo "=========================================="
echo " Installation Complete!"
echo " Double-click scripts/run.command to start."
echo "=========================================="
read -n 1 -s -r -p "Press any key to close..."
