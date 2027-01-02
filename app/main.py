from fastapi import FastAPI
from app.routers import fruits

app = FastAPI(title="Fruit API")

app.include_router(fruits.router)

@app.get("/")
def read_root():
    return {"message": "Fruit API is running"}