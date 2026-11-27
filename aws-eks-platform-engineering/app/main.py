from fastapi import FastAPI, Response
from prometheus_client import CONTENT_TYPE_LATEST, Counter, generate_latest

app = FastAPI(title="EKS Platform Demo", version="1.0.0")
REQUESTS = Counter("http_requests_total", "HTTP requests", ["path"])


@app.get("/")
def root():
    REQUESTS.labels(path="/").inc()
    return {"service": "eks-platform-demo", "status": "running"}


@app.get("/health")
def health():
    return {"status": "healthy"}


@app.get("/ready")
def ready():
    return {"status": "ready"}


@app.get("/metrics")
def metrics():
    return Response(generate_latest(), media_type=CONTENT_TYPE_LATEST)
