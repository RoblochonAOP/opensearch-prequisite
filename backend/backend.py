from flask import Flask, request, jsonify
from flask_cors import CORS

app = Flask(__name__)
CORS(app)  # Allow requests from React frontend

@app.route("/hi", methods=["POST"])
def hi():
    data = request.get_json()
    print("Received:", data)
    return jsonify({"reply": f"Hello! You said: {data.get('message', '')}"})

# app.py
if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)