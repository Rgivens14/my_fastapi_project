from decimal import Decimal
from pydantic import BaseModel, ConfigDict


class FruitBase(BaseModel):
    name: str
    price_per_lb: Decimal
    stock_qty: int = 0
    category_id: int | None = None
    supplier_id: int | None = None


class FruitCreate(FruitBase):
    pass


class FruitResponse(FruitBase):
    id: int

    model_config = ConfigDict(from_attributes=True)