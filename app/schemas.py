""" schemas.py
(The Data Gatekeeper): Holds your Pydantic models (Bullet 1 of Week 2).
Instead of passing raw strings like new_fruit: str,
    you define the exact shape of the data coming in and going out (e.g., a fruit must have a name: str and a color: str). """

from pydantic import BaseModel

class FruitCreate(BaseModel):
    name: str
    #Can add colors and other attributes here

class FruitResponse(BaseModel):
    message : str
    fruits: list[str]