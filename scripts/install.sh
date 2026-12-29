#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

echo "=========================================="
echo " YashYT — Installing Dependencies (Linux)"
echo "=========================================="

# Check Python
if ! command -v python3 >/dev/null 2>&1; then
    echo "ERROR: python3 is not installed."
    exit 1
fi

# Check Node.js & npm
if ! command -v npm >/dev/null 2>&1; then
    echo "ERROR: npm is not installed."
    exit 1
fi

# Create required directories
mkdir -p "$PROJECT_DIR/downloads" "$PROJECT_DIR/temp"

# Setup Python venv
echo "Creating Python virtual environment in backend/venv..."
cd "$PROJECT_DIR/backend"
python3 -m venv venv
source venv/bin/activate
pip install --upgrade pip
pip install -r requirements.txt

# Setup Frontend
echo "Installing frontend dependencies..."
cd "$PROJECT_DIR/frontend"
npm install

echo
echo "=========================================="
echo " Installation Complete!"
echo " Run ./scripts/run.sh to start the app."
echo "=========================================="
