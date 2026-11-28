import os
from fastapi import FastAPI, HTTPException
from pydantic import BaseModel

APP_VERSION = os.getenv("APP_VERSION", "0.1.0")
APP_ENV = os.getenv("APP_ENV", "local")

app = FastAPI(title="End-to-End-Production-Grade-Platform", version=APP_VERSION)

# تخزين مؤقت في الذاكرة كبداية (Stateless-friendly للـ lab الأولي)
items_db: list[dict] = [
    {"id": 1, "name": "terraform-state-lab", "done": False},
    {"id": 2, "name": "ansible-docker-role", "done": False},
]


class ItemCreate(BaseModel):
    name: str
    done: bool = False

@app.get("/")
def root():
    return {
        "service": "End-to-End-Production-Grade-Platform",
        "version": APP_VERSION,
        "environment": APP_ENV,
        "docs": "/docs",
        "health": "/health",
        "items": "/items",
    }

@app.get("/health")
def health_check():
    return {"status": "ok"}


@app.get("/version")
def get_version():
    return {
        "version": APP_VERSION,
        "environment": APP_ENV,
    }


@app.get("/items")
def list_items():
    return {"items": items_db}


@app.post("/items", status_code=201)
def create_item(payload: ItemCreate):
    next_id = max((item["id"] for item in items_db), default=0) + 1
    new_item = {
        "id": next_id,
        "name": payload.name,
        "done": payload.done,
    }
    items_db.append(new_item)
    return new_item


@app.get("/items/{item_id}")
def get_item(item_id: int):
    for item in items_db:
        if item["id"] == item_id:
            return item
    raise HTTPException(status_code=404, detail="Item not found")