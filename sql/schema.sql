CREATE TABLE IF NOT EXISTS reviews (
    id int PRIMARY KEY,
    fruit_id int NOT NULL REFERENCES fruits (id) ON DELETE RESTRICT,
    reviewer_name TEXT NOT NULL,
    rating INT NOT NULL,
    CONSTRAINT chk_reviewer_rating CHECK (rating BETWEEN 1 AND 5),
    comment TEXT,
    created_at TIMESTAMP NOT NULL
);

-- 1. Categories
INSERT INTO categories (name) VALUES
    ('Berry'),
    ('Citrus'),
    ('Melons'),
    ('Pome'),
    ('Stone Fruit'),
    ('Tropical');

-- 2. Suppliers
INSERT INTO suppliers (id, name, contact_email, state) VALUES
    (1, 'Coastal Orchards', 'orders@coastalorchards.com', 'NC'),
    (2, 'SunRidge Farms', 'sales@sunridgefarms.com', 'FL'),
    (3, 'Valley Harvest Co.', 'info@valleyharvest.com', 'CA'),
    (4, 'Blue Ridge Growers', 'hello@blueridgegrowers.com', 'VA');

-- 3. Fruits
INSERT INTO fruits (id, name, price_per_lb, stock_qty, category_id, supplier_id) VALUES
    (1, 'Apple', 1.99, 120, 4, 4),
    (2, 'Banana', 0.69, 200, 6, 2),
    (3, 'Cherry', 4.99, 45, 5, 3),
    (4, 'Dragonfruit', 5.49, 25, 6, 2),
    (5, 'Elderberry', 7.99, 15, 1, 1),
    (6, 'Fig', 3.99, 30, 6, 3),
    (7, 'Grape', 2.49, 90, 1, 3),
    (8, 'Honeydew', 1.29, 40, 3, 2),
    (9, 'Orange', 1.49, 150, 2, 2),
    (10, 'Peach', 2.99, 60, 5, 1),
    (11, 'Watermelon', 0.89, 35, 3, 1),
    (12, 'Lemon', 1.99, 80, 2, 3);

-- 4. Reviews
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


--Fixing auto-increment issue in reviews table
ALTER TABLE reviews
ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY;

ALTER TABLE reviews
ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;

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


-- Making sure that all tables have the expected number of rows
SELECT 'categories' AS table_name, COUNT(*) FROM categories
UNION ALL SELECT 'suppliers', COUNT(*) FROM suppliers
UNION ALL SELECT 'fruits', COUNT(*) FROM fruits
UNION ALL SELECT 'reviews', COUNT(*) FROM reviews;

-- Individual view statements
SELECT * FROM categories ORDER BY id;
SELECT * FROM suppliers ORDER BY id;
SELECT * FROM fruits ORDER BY id;
SELECT * FROM reviews ORDER BY id;

SELECT
    f.NAME AS fruit,
    c.NAME AS category,
    s.name AS supplier,
    s.state,
    f.price_per_lb,
    f.stock_qty,
    ROUND(AVG(r.rating), 1) AS avg_rating,
    COUNT(r.id) AS review_count
FROM fruits f
JOIN categories c on f.category_id = c.id
JOIN suppliers s on f.supplier_id = s.id
LEFT JOIN reviews r on f.id = r.fruit_id -- left join will show fruits with no reviews
GROUP BY f.id, c.name, s.name, s.state
ORDER BY f.name;

--Indexing for query optimization
CREATE INDEX idx_fruits_category ON fruits(category_id);
CREATE INDEX idx_reviews_fruit ON reviews(fruit_id);

--Testing stock updates
BEGIN;
UPDATE fruits SET stock_qty = stock_qty - 10 WHERE name = 'Apple';
SELECT name, stock_qty FROM fruits WHERE name = 'Apple';
ROLLBACK; -- Undoes the change so your data stays clean (use COMMIT to save)