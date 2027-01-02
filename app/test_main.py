from fastapi.testclient import TestClient

from .main import app

client = TestClient(app)

def test_read_main():
    response = client.get("/")
    assert response.status_code == 200
    #assert response.json() == {"fruit": "fruit description"}

def test_list_fruits():
    response = client.get("/fruits/")
    assert response.status_code == 200
    data = response.json()
    assert len(data) > 0

def test_create_fruit():
    new_fruit = {
        "name": "Gum-Gum Fruit",
        "price_per_lb": 2.99,
        "stock_qty": 1
    }

    response = client.post("/fruits/", json=new_fruit)
    assert response.status_code == 201

    data = response.json()
    assert data["name"] == "Gum-Gum Fruit"
    assert "id" in data

    #clean test data out of database
    client.delete(f"/fruits/{data['id']}")

def test_delete_fruit():

    new_fruit = {
        "name": "Gum-Gum Fruit",
        "price_per_lb": 2.99,
        "stock_qty": 1
    }

    create_response = client.post("/fruits/", json=new_fruit)
    assert create_response.status_code == 201
    fruit_id = create_response.json()["id"]

    delete_response = client.delete(f"/fruits/{fruit_id}")
    assert delete_response.status_code == 204

    #verifying that the fruit is missing from the list
    get_response = client.get(f"/fruits/{fruit_id}")
    assert get_response.status_code == 404

def test_update_fruit():
    
    new_fruit = {
        "name": "Gum-Gum Fruit",
        "price_per_lb": 2.99,
        "stock_qty": 1
    }
    
    create_response = client.post("/fruits/", json=new_fruit)
    assert create_response.status_code == 201
    fruit_id = create_response.json()["id"]

    updated_fruit = {
        "name": "Gomu-Gomu No Mi",
        "price_per_lb": 500.00,
        "stock_qty": 1
    }

    update_response = client.patch(f"/fruits/{fruit_id}", json=updated_fruit)
    assert update_response.status_code == 200
    assert update_response.json()["name"] == "Gomu-Gomu No Mi"

    client.delete(f"/fruits/{fruit_id}")

def test_get_nonexistent_fruit():
    response = client.get("/fruits/99999")
    assert response.status_code == 404
    assert response.json() == {"detail": "Fruit not found"}