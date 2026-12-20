from fastapi import FASTAPI
from lists.router import fruits

app = FASTAPI(title="Fruit API")

app.include_router(fruits.router)