#!/bin/bash
set -e
cd /home/hngdevops/stage1-api
source venv/bin/activate
# Start uvicorn in background
nohup uvicorn main:app --host 127.0.0.1 --port 8000 > uvicorn.log 2>&1 &
APP_PID=$!
sleep 5

echo "--- Testing / ---"
curl -si http://127.0.0.1:8000/
echo ""
echo "--- Testing /health ---"
curl -si http://127.0.0.1:8000/health
echo ""
echo "--- Testing /me ---"
curl -si http://127.0.0.1:8000/me
echo ""

kill $APP_PID
