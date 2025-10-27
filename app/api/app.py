from flask import Flask, jsonify
from prometheus_client import Counter, Histogram, generate_latest
import time, random

app = Flask(__name__)
REQS = Counter("api_requests_total","Total requests",["endpoint","method"])
LAT  = Histogram("api_latency_seconds","Latency",["endpoint"])

@app.get("/health")
def health():
    REQS.labels("/health","GET").inc()
    with LAT.labels("/health").time():
        time.sleep(random.random()*0.05)
    return jsonify(status="ok"), 200

@app.get("/metrics")
def metrics():
    return generate_latest(), 200, {"Content-Type":"text/plain; version=0.0.4"}