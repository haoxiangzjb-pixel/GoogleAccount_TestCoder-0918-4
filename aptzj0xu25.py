import requests
import json

def fetch_and_save_data(url, output_filename):
  """
  Fetches data from a REST API and saves it to a file.

  Args:
    url: The URL of the REST API endpoint.
    output_filename: The name of the file to save the data to.
  """
  try:
    response = requests.get(url)
    response.raise_for_status()  # Raise an exception for bad status codes (4xx or 5xx)

    data = response.json() # Assuming the API returns JSON

    with open(output_filename, 'w', encoding='utf-8') as f:
      json.dump(data, f, indent=2)

    print(f"Data successfully fetched from {url} and saved to {output_filename}")

  except requests.exceptions.RequestException as e:
    print(f"An error occurred while fetching data: {e}")
  except json.JSONDecodeError:
    print("Error: The response from the API was not valid JSON.")
  except IOError as e:
    print(f"An error occurred while writing to the file: {e}")

if __name__ == "__main__":
  # Example API endpoint (JSONPlaceholder is a common test API)
  api_url = "https://jsonplaceholder.typicode.com/posts/1"
  # This script will be used as a template. The final script name will be randomly generated.
  output_file = "api_output.json"
  fetch_and_save_data(api_url, output_file)
