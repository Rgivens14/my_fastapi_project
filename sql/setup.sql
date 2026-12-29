CREATE TABLE IF NOT EXISTS categories (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS suppliers (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    contact_email VARCHAR(255) UNIQUE,
    state VARCHAR(2)
);

CREATE TABLE IF NOT EXISTS fruits (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    price_per_lb NUMERIC(6, 2) NOT NULL CHECK (price_per_lb > 0),
    stock_qty INTEGER NOT NULL DEFAULT 0 CHECK (stock_qty >= 0),
    category_id INTEGER REFERENCES categories(id),
    supplier_id INTEGER REFERENCES suppliers(id)
);

CREATE TABLE IF NOT EXISTS reviews (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    fruit_id INTEGER NOT NULL REFERENCES fruits(id) ON DELETE CASCADE,
    reviewer_name VARCHAR(100) NOT NULL,
    rating INTEGER NOT NULL CHECK (rating BETWEEN 1 AND 5),
    comment TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_fruits_category ON fruits(category_id);
CREATE INDEX IF NOT EXISTS idx_reviews_fruit ON reviews(fruit_id);

INSERT INTO categories (name) VALUES
    ('Berry'), ('Citrus'), ('Melons'), ('Pome'), ('Stone Fruit'), ('Tropical')
ON CONFLICT (name) DO NOTHING;

INSERT INTO suppliers (name, contact_email, state) VALUES
    ('Coastal Orchards', 'orders@coastalorchards.com', 'NC'),
    ('SunRidge Farms', 'sales@sunridgefarms.com', 'FL'),
    ('Valley Harvest Co.', 'info@valleyharvest.com', 'CA'),
    ('Blue Ridge Growers', 'hello@blueridgegrowers.com', 'VA')
ON CONFLICT (contact_email) DO NOTHING;

INSERT INTO fruits (name, price_per_lb, stock_qty, category_id, supplier_id) VALUES
    ('Apple', 1.99, 120, 4, 4),
    ('Banana', 0.69, 200, 6, 2),
    ('Cherry', 4.99, 45, 5, 3),
    ('Dragonfruit', 5.49, 25, 6, 2),
    ('Elderberry', 7.99, 15, 1, 1),
    ('Fig', 3.99, 30, 6, 3),
    ('Grape', 2.49, 90, 1, 3),
    ('Honeydew', 1.29, 40, 3, 2),
    ('Orange', 1.49, 150, 2, 2),
    ('Peach', 2.99, 60, 5, 1),
    ('Watermelon', 0.89, 35, 3, 1),
    ('Lemon', 1.99, 80, 2, 3)
ON CONFLICT (name) DO NOTHING;

INSERT INTO reviews (fruit_id, reviewer_name, rating, comment) VALUES
    (1, 'Maya', 5, 'Crisp and sweet, great for snacking.'),
    (1, 'Derek', 4, 'Solid Honeycrisp flavor, arrived fresh.'),
    (2, 'Sam', 4, 'Good ripeness, lasted all week.'),
    (3, 'Elena', 5, 'Super juicy—worth the price.'),
    (4, 'Chris', 3, 'Looks cool, a little mild in flavor.'),
    (5, 'Jordan', 5, 'Hard to find fresh, awesome quality!'),
    (7, 'Tasha', 4, 'Seedless and crunchy.'),
    (8, 'Ben', 2, 'Slightly underripe on arrival.'),
    (10, 'Priya', 5, 'Smells amazing and super sweet.'),
    (11, 'Alex', 4, 'Huge melon, very refreshing.');