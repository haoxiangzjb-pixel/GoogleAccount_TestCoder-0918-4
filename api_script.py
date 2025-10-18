import requests
import json
import random
import string

def call_rest_api():
    """
    Function to call a REST API and display the response
    """
    # Using JSONPlaceholder API for demonstration
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make a GET request to the API
        response = requests.get(url)
        
        # Check if the request was successful
        if response.status_code == 200:
            print("API call successful!")
            print("Response data:")
            print(json.dumps(response.json(), indent=2))
            return response.json()
        else:
            print(f"API call failed with status code: {response.status_code}")
            return None
            
    except requests.exceptions.RequestException as e:
        print(f"An error occurred while making the API call: {e}")
        return None

def save_to_random_file(content):
    """
    Function to save content to a randomly named .py file
    """
    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    
    with open(random_filename, 'w') as file:
        file.write(content)
    
    print(f"Content saved to {random_filename}")
    return random_filename

if __name__ == "__main__":
    # Call the API
    api_data = call_rest_api()
    
    if api_data:
        # Create the script content that would save the API response to a random file
        script_content = f'''# Auto-generated script that saves API response to a random file
import json
import random
import string

api_response = {repr(api_data)}

def save_to_random_file():
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    
    with open(random_filename, 'w') as file:
        file.write("# API Response Data\\n")
        file.write(f"api_data = {{repr(api_response)}}\\n")
    
    print(f"API response saved to {{random_filename}}")
    return random_filename

if __name__ == "__main__":
    save_to_random_file()
'''
        
        # Save the script to a randomly named file
        random_file = save_to_random_file(script_content)
        print(f"Python script saved as {random_file}")