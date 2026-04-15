#!/bin/bash
set -e
# Step 1: Write the API Locally First
sudo apt update
sudo apt install -y python3 python3-pip python3-venv
mkdir -p /home/hngdevops/stage1-api
cd /home/hngdevops/stage1-api
python3 -m venv venv
source venv/bin/activate
pip install fastapi uvicorn
pip freeze > requirements.txt

cat << 'INNER_EOF' > main.py
from fastapi import FastAPI
from fastapi.responses import JSONResponse

app = FastAPI()


@app.get("/", response_class=JSONResponse)
async def root():
    return JSONResponse(
        status_code=200,
        content={"message": "API is running"}
    )


@app.get("/health", response_class=JSONResponse)
async def health():
    return JSONResponse(
        status_code=200,
        content={"message": "healthy"}
    )


@app.get("/me", response_class=JSONResponse)
async def me():
    return JSONResponse(
        status_code=200,
        content={
            "name": "Abuchi Nwajagu Collins",
            "email": "abuchicollins449@gmail.com",
            "github": "https://github.com/Collinsthegreat"
        }
    )
INNER_EOF
