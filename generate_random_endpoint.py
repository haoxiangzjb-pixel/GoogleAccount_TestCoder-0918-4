import os
import random
import string
from datetime import datetime

def generate_random_filename():
    """Generate a random filename with a timestamp"""
    timestamp = str(int(datetime.now().timestamp()))
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"fastapi_endpoint_{random_string}_{timestamp}.py"

def create_fastapi_endpoint_file():
    """Create a FastAPI endpoint file with random name"""
    random_filename = generate_random_filename()
    filepath = os.path.join("/workspace", random_filename)
    
    endpoint_code = '''from fastapi import FastAPI
from pydantic import BaseModel
from typing import Optional
import uuid

app = FastAPI()

class Item(BaseModel):
    name: str
    description: Optional[str] = None
    price: float
    tax: Optional[float] = None

@app.post("/items/")
async def create_item(item: Item):
    """
    POST endpoint that accepts item data and returns the created item with a generated ID
    """
    item_id = str(uuid.uuid4())
    return {
        "id": item_id,
        "name": item.name,
        "description": item.description,
        "price": item.price,
        "tax": item.tax
    }

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
'''
    
    with open(filepath, 'w') as f:
        f.write(endpoint_code)
    
    print(f"FastAPI endpoint saved to: {filepath}")
    return filepath

if __name__ == "__main__":
    create_fastapi_endpoint_file()