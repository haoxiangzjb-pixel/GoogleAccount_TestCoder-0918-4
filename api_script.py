import requests
import random
import string
import os

def call_rest_api_and_save():
    """
    Function to call a REST API and save the response to a randomly named .py file
    """
    # Example API call - using JSONPlaceholder API for demonstration
    try:
        response = requests.get('https://jsonplaceholder.typicode.com/posts/1')
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Generate a random filename with .py extension
        random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
        
        # Save the API response to the randomly named file
        with open(random_filename, 'w') as f:
            f.write(f"# API Response saved from {response.url}\n")
            f.write(f"api_response = {repr(response.json())}\n")
        
        print(f"API response saved to {random_filename}")
        return random_filename
        
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None
    except Exception as e:
        print(f"Error saving file: {e}")
        return None

if __name__ == "__main__":
    call_rest_api_and_save()