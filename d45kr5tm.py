from fastapi import FastAPI, Request

app = FastAPI()


@app.post("/endpoint")
async def post_endpoint(request: Request):
    """
    Accepts a POST request and returns the received data.
    """
    data = await request.json()
    return {"received": data}


if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
