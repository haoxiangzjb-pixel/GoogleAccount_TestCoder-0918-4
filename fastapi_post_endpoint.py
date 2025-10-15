from fastapi import FastAPI
from pydantic import BaseModel
import uuid

app = FastAPI()

# Define a request model (example)
class Item(BaseModel):
    name: str
    description: str = None

@app.post("/items/")
async def create_item(item: Item):
    """
    POST endpoint that accepts JSON data and returns a confirmation
    """
    # Generate a random ID for the item
    item_id = str(uuid.uuid4())
    
    # Here you would typically save to a database
    # For this example, we'll just return the data with a new ID
    return {
        "id": item_id,
        "name": item.name,
        "description": item.description,
        "message": "Item created successfully"
    }

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)