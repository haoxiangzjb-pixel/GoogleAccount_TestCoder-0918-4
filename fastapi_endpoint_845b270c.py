from fastapi import FastAPI
from pydantic import BaseModel
import uuid
import os

app = FastAPI()

class Item(BaseModel):
    name: str
    description: str = None

@app.post("/items/")
async def create_item(item: Item):
    """
    POST endpoint that accepts JSON data and returns a confirmation
    """
    # Generate a random filename
    result_filename = f"item_{uuid.uuid4().hex}.json"
    
    # Save the item data to a file with the random name
    with open(result_filename, "w") as f:
        import json
        json.dump(item.dict(), f)
    
    return {
        "message": "Item created successfully",
        "item": item,
        "saved_to": result_filename
    }

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
