from fastapi import APIRouter
from app.schemas import FruitCreate
from app import services

router = APIRouter(prefix="/fruits", tags=["Fruits"])

@router.post("/")
def create_fruit(fruit: FruitCreate):
    return services.add_fruit(fruit.name)

@router.get("/")
def get_fruit(): #reads and returns the fruit
    return services.get_fruits()

@router.put("/{fruit_index}")
def update_fruit(fruit_index: int, fruit: FruitCreate):
    return services.update_fruit(fruit_index, fruit.name)

@router.delete("/{fruit_index}")
def delete_fruit(fruit_index: int):
    return services.delete_fruit(fruit_index)