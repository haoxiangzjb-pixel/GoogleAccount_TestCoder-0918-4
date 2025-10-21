from fastapi import FastAPI
import uuid

app = FastAPI()

@app.post("/data")
async def create_item(item: dict):
    """
    Accepts a POST request with JSON data and returns a confirmation with a randomly generated ID
    """
    # Generate a random filename for saving the data
    random_filename = f"item_{uuid.uuid4().hex}.json"
    
    # Here you could save the item data to the randomly named file
    # For demonstration purposes, we're just returning the data received
    # with the random filename that would be used
    
    return {
        "message": "Data received successfully",
        "received_data": item,
        "random_filename": random_filename,
        "status": "success"
    }

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)