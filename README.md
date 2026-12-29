# All Video Downloader

A local-first, mobile-friendly web application for inspecting and downloading videos and audio from YouTube and 1,000+ supported sites using a **React 19 + TypeScript + Vite + Tailwind CSS v4** frontend and a **FastAPI + `yt-dlp` + FFmpeg** backend.

---

## Supported Sites

Powered by `yt-dlp`, **All Video Downloader** supports downloading from:
- **YouTube** (videos, Shorts, music)
- **Instagram** (Reels, posts, stories)
- **TikTok**
- **X (Twitter)**
- **Facebook**
- **Vimeo**
- **Reddit**
- **Twitch** (VODs & clips)
- **Dailymotion**
- **SoundCloud**
- *...and 1,000+ other sites supported by `yt-dlp`.*

---

## Features

- **Dynamic Format Discovery**: Inspects real available video and audio streams via `yt-dlp` (no hardcoded quality lists).
- **Automatic Stream Merging**: Merges separate high-resolution video and audio streams with `FFmpeg`.
- **Mobile-First UI & LAN Access**: Use on your PC (`localhost:5173`) or from your phone/tablet on the same Wi-Fi (`http://<LAN-IP>:5173`).
- **Real-Time Progress**: Live download percentage, speed, byte counts, and browser save-to-disk support.
- **Dark & Light Themes**: Clean, responsive interface with persistent theme selection.

---

## Prerequisites

- **Python** 3.10+
- **Node.js** 18+ and **npm** 10+
- **FFmpeg** installed and available on `PATH` (required for merging separate video/audio streams)

---

## Quick Start (Cross-Platform Scripts)

All install and run scripts are located in the [`scripts/`](scripts/) folder and use a standard Python virtual environment (`backend/venv`).

| OS | Install Dependencies | Run App |
| :--- | :--- | :--- |
| **Linux** | `./scripts/install.sh` | `./scripts/run.sh` |
| **Windows** | `scripts\install.bat` | `scripts\run.bat` |
| **macOS** | Double-click `scripts/install.command` | Double-click `scripts/run.command` |

---

## Manual Setup

### 1. Backend (`backend/venv`)

```bash
cd backend
python3 -m venv venv
source venv/bin/activate   # Windows: venv\Scripts\activate
pip install -r requirements.txt
uvicorn app.main:app --host 127.0.0.1 --port 8000 --reload
```

### 2. Frontend

```bash
cd frontend
npm install
npm run dev -- --host 0.0.0.0
```

---

## Accessing the App

- **Local PC**: `http://localhost:5173`
- **Same-Network Devices (Phone / Tablet)**: `http://<YOUR-PC-LAN-IP>:5173`
  - Both devices must be on the same Wi-Fi/LAN.
  - The FastAPI backend stays on `127.0.0.1:8000`; Vite proxies `/api` and `/health` requests.
  - If another device cannot connect, allow TCP port `5173` in your firewall.

---

## Documentation

- [Architecture Overview](docs/ARCHITECTURE.md)
- [Legal & Personal Use Notice](docs/LEGAL.md)

---

## Legal Disclaimer

This project is intended for **personal and authorized use only**. Only download content you own or have explicit permission to download, and respect YouTube's Terms of Service and applicable copyright laws. See [docs/LEGAL.md](docs/LEGAL.md) for details.
