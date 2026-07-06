import os
from flask import Flask, render_template, jsonify

app = Flask(__name__)

ACCESS_LOG_PATH = "/app/xray_access.log"
ERROR_LOG_PATH = "/app/xray_error.log"

def read_last_lines(filepath, num_lines=100):
    if not os.path.exists(filepath):
        return []
    with open(filepath, "r", encoding="utf-8", errors="ignore") as f:
        lines = f.readlines()
        return lines[-num_lines:]

@app.route("/")
def index():
    return render_template("index.html")

@app.route("/api/logs")
def get_logs():
    access_logs = read_last_lines(ACCESS_LOG_PATH)
    error_logs = read_last_lines(ERROR_LOG_PATH)
    return jsonify({
        "access": "".join(access_logs),
        "error": "".join(error_logs)
    })

if __name__ == "__main__":
    app.run(host="127.0.0.1", port=5000)
