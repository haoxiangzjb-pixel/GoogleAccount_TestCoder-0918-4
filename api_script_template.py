import requests
import json
import random
import string

def call_rest_api():
    """
    Function to call a REST API and save the response to a file
    """
    # Using JSONPlaceholder API as an example
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make the API call
        response = requests.get(api_url)
        
        # Check if the request was successful
        if response.status_code == 200:
            # Parse the JSON response
            data = response.json()
            
            # Generate a random filename
            random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
            
            # Save the response data to the randomly named file
            with open(random_filename, 'w') as file:
                file.write("# API Response Data\n")
                file.write(f"# Retrieved from: {api_url}\n\n")
                file.write("api_response = ")
                file.write(json.dumps(data, indent=2))
                file.write("\n")
            
            print(f"API response saved to {random_filename}")
            return random_filename
        else:
            print(f"Error: Received status code {response.status_code}")
            return None
            
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    filename = call_rest_api()
    if filename:
        print(f"Script saved as: {filename}")