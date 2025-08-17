# Deploy on Koyeb — FINAL (module fixed)

This package assumes your FastAPI app lives in `qenani_client_db_app/app.py` and the ASGI instance is named `app`.

## Steps
1) Put these files in the **root of your GitHub repo** (same level as the folder `qenani_client_db_app/`):
   - Dockerfile
   - requirements.txt
   - .dockerignore
2) Commit & push.
3) In **Koyeb → Create Service → From Git → Build using Dockerfile**.
   - Region: Frankfurt (or Washington DC)
   - Instance: Free
   - Health check path: `/`
   - (Optional) Environment variables:
     - CLIENTS_DB_PATH=/tmp/clients.db  # for SQLite demo
     - UVICORN_WORKERS=2
4) Deploy. Open the URL given by Koyeb.

## Why this works
- We explicitly start: `uvicorn qenani_client_db_app.app:app` so there is no auto-detection.
- `PYTHONPATH=/app` ensures Python can import your package paths.
