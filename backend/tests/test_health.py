from fastapi.testclient import TestClient

from app.main import app

client = TestClient(app)


def test_health_endpoint() -> None:
    response = client.get("/health")
    assert response.status_code == 200
    assert response.json() == {"status": "ok", "service": "api"}


def test_api_root() -> None:
    response = client.get("/api/v1")
    assert response.status_code == 200
    assert response.json()["name"] == "multi-website-content-automation"
