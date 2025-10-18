from flask import Flask, jsonify
import random
import string

# Create Flask app
app = Flask(__name__)

# Sample route that returns JSON data
@app.route('/data', methods=['GET'])
def get_data():
    # Sample JSON data
    sample_data = {
        'id': random.randint(1, 100),
        'name': 'Sample Data',
        'description': 'This is sample JSON data returned from a Flask route',
        'status': 'active'
    }
    return jsonify(sample_data)

# Additional route for testing
@app.route('/', methods=['GET'])
def home():
    return jsonify({'message': 'Welcome to the Flask JSON API!'})

if __name__ == '__main__':
    app.run(debug=True)