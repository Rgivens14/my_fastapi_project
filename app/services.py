""" services.py
(The Business Logic): Holds the pure Python functions that actually manipulate your data
    (adding to the list, checking if an index is out of bounds, updating items).
It doesn't care about HTTP or URLs—just Python logic. """

from fastapi import HTTPException

fruits = [
    "Apple", "Banana", "Cherry", "Dragonfruit", 
    "Elderberry", "Fig", "Grape", "Honeydew"
]

def get_fruits():
    return {"fruits": fruits}


def add_fruit(new_fruit: str):
    fruits.append(new_fruit)
    return {"message": f"Added {new_fruit}", "fruits": fruits}


def delete_fruit(fruit_index: int):
    #guarding against invalid index
    if fruit_index < 0 or fruit_index >= len(fruits): 
        raise HTTPException(status_code=404, detail="Fruit index not found")
        
    removed_fruit = fruits.pop(fruit_index)
    return {"message": f"Removed {removed_fruit} from fruits", "fruits": fruits}


def update_fruit(fruit_index: int, updated_fruit: str):
    if fruit_index < 0 or fruit_index >= len(fruits):
        raise HTTPException(status_code=404, detail="Fruit index not found")
    
    old_fruit = fruits[fruit_index]
    fruits[fruit_index] = updated_fruit
    return {
        "message": f"Updated '{old_fruit}' to '{updated_fruit}'",
        "fruits": fruits
    }