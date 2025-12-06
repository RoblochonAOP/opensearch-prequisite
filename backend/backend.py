from flask import Flask, request, jsonify, send_from_directory
from flask_cors import CORS

app = Flask(__name__)
CORS(app)  # Enable CORS for all routes

@app.route('/api/hello', methods=['GET'])
def hello():
    return jsonify({'message': 'Hello from Python backend!'})

@app.route('/api/hi', methods=['POST'])
def hi():
    return print("Hello from React frontend")

if __name__ == '__main__':
    app.run(debug=True, port=5000)
