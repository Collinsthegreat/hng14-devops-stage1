#!/bin/bash
set -e
cd /home/hngdevops/stage1-api
git init
git config user.name "Abuchi Nwajagu Collins"
git config user.email "abuchicollins449@gmail.com"

cat > .gitignore << 'IGEOF'
venv/
__pycache__/
*.pyc
*.pyo
.env
*.egg-info/
dist/
build/
.DS_Store
IGEOF

cat > README.md << 'RMEOF'
# HNG DevOps Stage 1 — Personal API

A lightweight REST API built with Python and FastAPI, deployed on a Linux VPS behind Nginx as a reverse proxy, managed by systemd for persistent uptime.

## Tech Stack

- **Language:** Python 3
- **Framework:** FastAPI
- **ASGI Server:** Uvicorn
- **Web Server / Reverse Proxy:** Nginx
- **Process Manager:** systemd
- **OS:** Ubuntu 22.04 LTS

## Running Locally

### Prerequisites
- Python 3.8+
- pip

### Setup

```bash
git clone https://github.com/Collinsthegreat/hng-devops-stage1.git
cd hng-devops-stage1
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
```

### Start the server

```bash
uvicorn main:app --host 127.0.0.1 --port 8000
```

The API will be available at `http://127.0.0.1:8000`

## API Endpoints

### `GET /`
Returns a confirmation that the API is running.

**Response:**
```json
{
  "message": "API is running"
}
```

---

### `GET /health`
Health check endpoint.

**Response:**
```json
{
  "message": "healthy"
}
```

---

### `GET /me`
Returns personal information.

**Response:**
```json
{
  "name": "Abuchi Nwajagu Collins",
  "email": "abuchicollins449@gmail.com",
  "github": "https://github.com/Collinsthegreat"
}
```

---

## Deployment

The API is deployed on an Ubuntu 22.04 VPS with the following architecture:

```
Internet → Nginx (port 443/80) → Uvicorn (localhost:8000) → FastAPI App
```

- Nginx handles SSL termination and reverse proxying
- The app runs on `localhost:8000` and is never exposed directly to the public
- systemd keeps the service running persistently across reboots

## Live URL

**[https://doflamingo.mooo.com]**
RMEOF

git add .
git commit -m "feat: HNG DevOps Stage 1 — FastAPI personal API with systemd and Nginx reverse proxy"
git branch -M main
