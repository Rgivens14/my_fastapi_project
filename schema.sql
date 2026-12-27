CREATE TABLE reviews (
    id int PRIMARY KEY,
    fruit_id int NOT NULL REFERENCES fruits (id) ON DELETE RESTRICT,
    reviewer_name TEXT NOT NULL,
    rating INT NOT NULL,
    CONSTRAINT chk_reviewer_rating CHECK (rating BETWEEN 1 AND 5),
    comment TEXT,
    created_at TIMESTAMP NOT NULL
);