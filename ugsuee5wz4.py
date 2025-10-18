# Auto-generated script that saves API response to a random file
import json
import random
import string

api_response = {'userId': 1, 'id': 1, 'title': 'sunt aut facere repellat provident occaecati excepturi optio reprehenderit', 'body': 'quia et suscipit\nsuscipit recusandae consequuntur expedita et cum\nreprehenderit molestiae ut ut quas totam\nnostrum rerum est autem sunt rem eveniet architecto'}

def save_to_random_file():
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    
    with open(random_filename, 'w') as file:
        file.write("# API Response Data\n")
        file.write(f"api_data = {repr(api_response)}\n")
    
    print(f"API response saved to {random_filename}")
    return random_filename

if __name__ == "__main__":
    save_to_random_file()
