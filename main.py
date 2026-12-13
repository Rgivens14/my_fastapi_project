from fastapi import FastAPI, HTTPException

app = FastAPI()

fruits = [
    "Apple", "Banana", "Cherry", "Dragonfruit", 
    "Elderberry", "Fig", "Grape", "Honeydew"
]

@app.get("/fruits")
def get_fruits():
    return {"fruits": fruits}

@app.post("/fruits")
def add_fruit(new_fruit: str):
    fruits.append(new_fruit)
    return {"message": f"Added {new_fruit}", "fruits": fruits}

@app.delete("/fruits/{fruit_index}") #using /{fruit_index} to put the index directly in url path
def delete_fruit(fruit_index: int):
    #guarding against invalid index
    if fruit_index < 0 or fruit_index >= len(fruits): 
        raise HTTPException(status_code=404, detail="Fruit index not found")
        
    removed_fruit = fruits.pop(fruit_index)
    return {"message": f"Removed {removed_fruit} from fruits", "fruits": fruits}

@app.put("/fruits/{fruit_index}")
def update_fruit(fruit_index: int, updated_fruit: str):
    if fruit_index < 0 or fruit_index >= len(fruits):
        raise HTTPException(status_code=404, detail="Fruit index not found")
    
    old_fruit = fruits[fruit_index]
    fruits[fruit_index] = updated_fruit
    return {
        "message": f"Updated '{old_fruit}' to '{updated_fruit}'",
        "fruits": fruits
    }