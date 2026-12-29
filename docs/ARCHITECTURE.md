# Architecture Overview

All Video Downloader uses a decoupled client-server architecture designed for local and same-network (LAN) use.

## System Flow

1. **Frontend (`frontend/`)**:
   - Built with **React 19, TypeScript, Vite, and Tailwind CSS v4**.
   - Listens on `0.0.0.0:5173` so both the host PC (`localhost:5173`) and other devices on the same Wi-Fi/LAN (`http://<LAN-IP>:5173`) can access the UI.
   - Vite proxies `/api/*` and `/health` requests to `http://127.0.0.1:8000`, keeping the backend bound locally.

2. **Backend (`backend/`)**:
   - Built with **FastAPI, Uvicorn, Pydantic v2, and `yt-dlp`**.
   - `app/main.py`: Initializes FastAPI, CORS middleware, global error handling, and routers.
   - `app/routes/health.py`: `GET /health` reports service status and `ffmpeg` availability.
   - `app/routes/downloader.py`: Handles `/api/info`, `/api/download`, `/api/download/{job_id}/status`, and `/api/download/{job_id}/file`.
   - `app/services/downloader.py`: Validates URLs (including SSRF protection against private/local IPs), sanitizes filenames, runs `yt-dlp` in background threads, and tracks job progress.
   - `app/models/schemas.py`: Pydantic request/response schemas.
   - `app/utils/config.py` & `logger.py`: Environment configuration and logging.

3. **Storage**:
   - `downloads/`: Stores completed media files.
   - `temp/`: Stores temporary stream fragments during `yt-dlp` / `FFmpeg` merging.
