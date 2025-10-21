import requests
import json
import random
import string

def call_api_and_save():
    """
    Calls a REST API and saves the response to a randomly named .py file
    """
    # Example API call - using JSONPlaceholder API for demonstration
    try:
        response = requests.get('https://jsonplaceholder.typicode.com/posts/1')
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Generate a random filename with .py extension
        random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
        
        # Create content for the new file
        file_content = f'''# API Response Data
# Generated file: {random_filename}

api_response = {repr(response.json())}

# You can process the response data here
print("API Response:")
print(api_response)
'''
        
        # Write the content to the randomly named file
        with open(random_filename, 'w') as f:
            f.write(file_content)
        
        print(f"API call successful. Data saved to {random_filename}")
        return random_filename
        
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None
    except IOError as e:
        print(f"Error writing file: {e}")
        return None

if __name__ == "__main__":
    call_api_and_save()