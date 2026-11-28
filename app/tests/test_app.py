from fastapi.testclient import TestClient
from main import app

client = TestClient(app)


def test_health_check():
    response = client.get("/health")
    assert response.status_code == 200
    assert response.json() == {"status": "ok"}


def test_version_endpoint():
    response = client.get("/version")
    assert response.status_code == 200
    data = response.json()
    assert "version" in data
    assert "environment" in data


def test_create_and_list_items():
    create_resp = client.post("/items", json={"name": "github-actions-oidc", "done": False})
    assert create_resp.status_code == 201
    created = create_resp.json()
    assert created["name"] == "github-actions-oidc"
    assert created["done"] is False

    list_resp = client.get("/items")
    assert list_resp.status_code == 200
    assert any(item["id"] == created["id"] for item in list_resp.json()["items"])