from fastapi import FastAPI
from pydantic import BaseModel
from typing import Optional
import uuid

app = FastAPI()

class User(BaseModel):
    username: str
    email: str
    full_name: Optional[str] = None

@app.post("/users/")
async def create_user(user: User):
    """
    POST endpoint that accepts user data and returns the created user with a random ID
    """
    user_id = str(uuid.uuid4())
    return {
        "id": user_id,
        "username": user.username,
        "email": user.email,
        "full_name": user.full_name,
        "message": "User created successfully"
    }

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)