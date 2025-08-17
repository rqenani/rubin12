# ✅ FINAL Dockerfile for Koyeb (FastAPI + static) — module path fixed
FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    PYTHONPATH=/app \
    UVICORN_WORKERS=2

WORKDIR /app

# Install deps
COPY requirements.txt /app/requirements.txt
RUN pip install --no-cache-dir -r /app/requirements.txt

# Copy source
COPY . /app

# Koyeb provides PORT as env; fall back to 8000 for local tests
ENV PORT=8000

EXPOSE 8000

# 👇 Start FastAPI from your actual module path: qenani_client_db_app/app.py -> app
CMD ["sh","-c","uvicorn qenani_client_db_app.app:app --host 0.0.0.0 --port ${PORT} --workers ${UVICORN_WORKERS}"]
