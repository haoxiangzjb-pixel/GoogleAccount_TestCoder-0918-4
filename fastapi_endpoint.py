from fastapi import FastAPI, Request
import random
import string
import os

app = FastAPI()


def generate_random_filename(length: int = 8) -> str:
    """Generate a random filename with .py extension."""
    chars = string.ascii_lowercase + string.digits
    random_part = ''.join(random.choices(chars, k=length))
    return f"{random_part}.py"


@app.post("/save")
async def save_post_data(request: Request):
    """
    Accepts a POST request and saves it to a randomly named .py file.
    
    Returns the filename where the data was saved.
    """
    # Get the data from the request
    try:
        # Try to get JSON data first
        data = await request.json()
        content_type = "json"
    except:
        # Fallback to raw text
        body = await request.body()
        data = body.decode("utf-8")
        content_type = "raw"
    
    # Generate a random filename
    filename = generate_random_filename()
    filepath = os.path.join("/workspace", filename)
    
    # Ensure the file doesn't already exist (retry if needed)
    while os.path.exists(filepath):
        filename = generate_random_filename()
        filepath = os.path.join("/workspace", filename)
    
    # Create the .py file with the POST data
    with open(filepath, "w") as f:
        f.write(f"# POST data saved at {filename}\n")
        if content_type == "json":
            import json
            f.write(f"# Data type: JSON\n")
            f.write(f"# Raw data:\n")
            f.write(json.dumps(data, indent=2))
        else:
            f.write(f"# Data type: Raw text\n")
            f.write(f"# Raw data:\n")
            f.write(data)
    
    return {"message": f"Data saved to {filename}", "filename": filename}
