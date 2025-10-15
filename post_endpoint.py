from fastapi import FastAPI
import uuid
import os

app = FastAPI()

@app.post("/data")
async def create_item(data: dict):
    """
    Accepts a POST request with JSON data and returns a confirmation.
    """
    # Generate a random filename
    random_filename = f"post_endpoint_{uuid.uuid4().hex[:8]}.py"
    
    # For demonstration purposes, we'll just return the data received
    # along with the randomly generated filename
    return {
        "received_data": data,
        "random_filename": random_filename,
        "message": "POST request received successfully"
    }

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)