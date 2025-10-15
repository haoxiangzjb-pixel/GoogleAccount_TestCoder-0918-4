import uuid
import os

def create_random_endpoint_file():
    """
    Creates a new FastAPI endpoint file with a random name.
    """
    # Generate a random filename
    random_filename = f"fastapi_endpoint_{uuid.uuid4().hex[:8]}.py"
    
    # FastAPI endpoint code
    endpoint_code = '''from fastapi import FastAPI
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
'''
    
    # Write the code to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(endpoint_code)
    
    print(f"Created new endpoint file: {random_filename}")
    return random_filename

if __name__ == "__main__":
    create_random_endpoint_file()