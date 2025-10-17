import requests
import json

def call_api_and_save():
    """
    Calls a REST API and displays the response.
    """
    try:
        # Using JSONPlaceholder API as an example
        url = "https://jsonplaceholder.typicode.com/posts/1"
        response = requests.get(url)
        
        # Check if the request was successful
        response.raise_for_status()
        
        # Parse the JSON response
        data = response.json()
        
        print("API Response:")
        print(json.dumps(data, indent=2))
        
        return data
        
    except requests.exceptions.RequestException as e:
        print(f"An error occurred while calling the API: {e}")
        return None

if __name__ == "__main__":
    call_api_and_save()