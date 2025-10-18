import requests
import json
import random
import string

def call_rest_api():
    """
    Function to call a REST API and save the response to a randomly named .py file
    """
    # Using JSONPlaceholder API for demonstration
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make the API call
        response = requests.get(api_url)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Get the JSON response
        data = response.json()
        
        # Generate a random filename
        random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
        
        # Save the response data to the randomly named .py file
        with open(random_filename, 'w') as file:
            file.write(f"# API Response saved from {api_url}\n")
            file.write("import json\n\n")
            file.write("# Data received from the API:\n")
            file.write(f"data = {repr(data)}\n\n")
            file.write("# Pretty printed version:\n")
            file.write("print('API Response:')\n")
            file.write("print(json.dumps(data, indent=2))\n")
        
        print(f"API call successful!")
        print(f"Response saved to: {random_filename}")
        print(f"Data: {json.dumps(data, indent=2)}")
        
        return random_filename
        
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    call_rest_api()