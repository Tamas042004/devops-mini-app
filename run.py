from flask import Flask, jsonify

app = Flask(__name__)

@app.route('/', methods=['GET'])
def home():
    return jsonify({"status": "success", "message": "Idopontfoglalo mini app elindult!"}), 200

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)
