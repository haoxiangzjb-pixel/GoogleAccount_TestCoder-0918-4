from flask import Flask, jsonify

app = Flask(__name__)


@app.route('/api/data', methods=['GET'])
def get_data():
    """Return JSON data."""
    data = {
        "status": "success",
        "message": "Here is your JSON data",
        "items": [
            {"id": 1, "name": "Item One"},
            {"id": 2, "name": "Item Two"},
            {"id": 3, "name": "Item Three"}
        ]
    }
    return jsonify(data)


if __name__ == '__main__':
    app.run(debug=True)
