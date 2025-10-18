# API Response saved from https://jsonplaceholder.typicode.com/posts/1
import json

# Data received from the API:
data = {'userId': 1, 'id': 1, 'title': 'sunt aut facere repellat provident occaecati excepturi optio reprehenderit', 'body': 'quia et suscipit\nsuscipit recusandae consequuntur expedita et cum\nreprehenderit molestiae ut ut quas totam\nnostrum rerum est autem sunt rem eveniet architecto'}

# Pretty printed version:
print('API Response:')
print(json.dumps(data, indent=2))
