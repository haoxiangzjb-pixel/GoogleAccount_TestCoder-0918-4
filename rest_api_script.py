import requests
import random
import string

def call_rest_api_and_save():
    """
    Function to call a REST API and save the response to a randomly named .py file
    """
    # Example API endpoint (JSONPlaceholder is a free testing API)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make the API request
        response = requests.get(api_url)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Generate a random filename
        random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
        
        # Prepare the content to save
        content = f'''# API Response Data
# Generated from: {api_url}
# Status Code: {response.status_code}

api_response = {response.json()}

print("API Response:")
print(api_response)
'''
        
        # Save the response to the randomly named file
        with open(random_filename, 'w') as file:
            file.write(content)
        
        print(f"API response saved to: {random_filename}")
        return random_filename
        
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None
    except Exception as e:
        print(f"Error saving file: {e}")
        return None

if __name__ == "__main__":
    call_rest_api_and_save()