from fastapi import FastAPI
from app.routers import fruits

app = FastAPI(title="Fruit API")

app.include_router(fruits.router)