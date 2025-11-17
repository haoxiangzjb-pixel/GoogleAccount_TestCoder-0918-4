#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API
and displays the response.
"""

import requests
import json

def call_rest_api():
    """
    Makes a GET request to a sample REST API and prints the response.
    """
    # Using JSONPlaceholder as a sample API
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make the API request
        response = requests.get(url)
        
        # Raise an exception for bad status codes
        response.raise_for_status()
        
        # Parse the JSON response
        data = response.json()
        
        # Print the response data
        print("API Response:")
        print(json.dumps(data, indent=2))
        
        return data
        
    except requests.exceptions.RequestException as e:
        print(f"An error occurred while making the API request: {e}")
        return None
    except json.JSONDecodeError as e:
        print(f"An error occurred while parsing the JSON response: {e}")
        return None

if __name__ == "__main__":
    call_rest_api()