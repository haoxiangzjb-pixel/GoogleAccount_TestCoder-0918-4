from fastapi import FastAPI
import uvicorn
from pydantic import BaseModel
from typing import Optional
import random
import string

# Generate a random filename for this file
def generate_random_filename():
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"fastapi_endpoint_{random_name}.py"

# Create FastAPI app
app = FastAPI()

# Define a request model
class Item(BaseModel):
    name: str
    description: Optional[str] = None
    price: float
    tax: Optional[float] = None

# POST endpoint
@app.post("/items/")
async def create_item(item: Item):
    """
    POST endpoint that accepts item data and returns processed information
    """
    item_dict = item.dict()
    if item.tax:
        price_with_tax = item.price + item.tax
        item_dict.update({"price_with_tax": price_with_tax})
    
    return {
        "message": "Item received successfully",
        "item": item_dict
    }

# Health check endpoint
@app.get("/health")
async def health_check():
    return {"status": "healthy"}

if __name__ == "__main__":
    # Run the server
    uvicorn.run(app, host="0.0.0.0", port=8000)