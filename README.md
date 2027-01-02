uv add "fastapi[standard]"

uv run fastapi dev app/main.py

psql -U fruit_user -d fruit_db -h localhost

sudo service postgresql start

psql -U fruit_user -d fruit_db -c "DELETE FROM fruits WHERE name IN ('Gum-Gum Fruit', 'Gomu-Gomu No Mi');"

sudo -u postgres psql -d fruit_db -c "DELETE FROM fruits WHERE name IN ('Test Mango', 'Temp Delete Fruit', 'Gum-Gum Fruit', 'Gomu-Gomu No Mi');"