from fastapi.testclient import TestClient
from main import app

client = TestClient(app)


def test_root():
    response = client.get("/")
    assert response.status_code == 200
    assert response.json()["service"] == "eks-platform-demo"


def test_health():
    assert client.get("/health").json() == {"status": "healthy"}


def test_ready():
    assert client.get("/ready").json() == {"status": "ready"}


def test_metrics_endpoint():
    response = client.get("/metrics")
    assert response.status_code == 200
    assert "http_requests_total" in response.text
