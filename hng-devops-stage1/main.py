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
