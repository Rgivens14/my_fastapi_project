from fastapi import APIRouter, Depends, HTTPException, status
from sqlalchemy import select
from sqlalchemy.orm import Session

from app.schemas import FruitCreate, FruitResponse
from app.models import Fruit
from app.database import get_db

router = APIRouter(prefix="/fruits", tags=["fruits"])

@router.get("/", response_model=list[FruitResponse])
def list_fruits(db: Session = Depends(get_db)):
    return db.scalars(select(Fruit).order_by(Fruit.id)).all()


@router.get("/{fruit_id}", response_model=FruitResponse)
def get_fruit(fruit_id: int, db: Session = Depends(get_db)):
    fruit = db.get(Fruit, fruit_id)
    if not fruit:
        raise HTTPException(status_code=404, detail="Fruit not found")
    return fruit


@router.post("/", response_model=FruitResponse, status_code=status.HTTP_201_CREATED)
def create_fruit(payload: FruitCreate, db: Session = Depends(get_db)):
    fruit = Fruit(**payload.model_dump())
    db.add(fruit)
    db.commit()
    db.refresh(fruit)
    return fruit


@router.delete("/{fruit_id}", status_code=status.HTTP_204_NO_CONTENT)
def delete_fruit(fruit_id: int, db: Session = Depends(get_db)):
    fruit = db.get(Fruit, fruit_id)
    if not fruit:
        raise HTTPException(status_code=404, detail="Fruit not found")
    db.delete(fruit)
    db.commit()

@router.patch("/{fruit_id}", response_model=FruitResponse)
def update_fruit(fruit_id: int, payload: FruitCreate, db: Session = Depends(get_db)):
    fruit = db.get(Fruit, fruit_id)
    if not fruit:
        raise HTTPException(status_code=404, detail="Fruit not found")

    for key, value in payload.model_dump(exclude_unset=True).items():
        setattr(fruit, key, value)

    db.commit()
    db.refresh(fruit)
    return fruit