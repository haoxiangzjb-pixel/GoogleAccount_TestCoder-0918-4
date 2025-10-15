from fastapi import FastAPI
import uvicorn

app = FastAPI()

@app.post("/data")
async def create_item(data: dict):
    """
    Accepts a POST request with JSON data.
    """
    return {
        "received_data": data,
        "message": "POST request received successfully"
    }

if __name__ == "__main__":
    uvicorn.run(app, host="0.0.0.0", port=8000)
