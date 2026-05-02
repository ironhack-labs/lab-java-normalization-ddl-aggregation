-- ============================================
-- EXERCISE 1: BLOG DATABASE NORMALIZATION
-- ============================================

-- Tables: authors, posts (3NF)

CREATE TABLE authors (
    author_id INT PRIMARY KEY AUTO_INCREMENT,
    author_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE posts (
    post_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    word_count INT NOT NULL CHECK (word_count > 0),
    views INT NOT NULL DEFAULT 0 CHECK (views >= 0),
    author_id INT NOT NULL,
    FOREIGN KEY (author_id) REFERENCES authors(author_id)
);

-- Insert Data
INSERT INTO authors (author_name) VALUES
('Maria Charlotte'), ('Juan Perez'), ('Gemma Alcocer');

INSERT INTO posts (title, word_count, views, author_id) VALUES
('Best Paint Colors', 814, 14, 1),
('Small Space Decorating Tips', 1146, 221, 2),
('Hot Accessories', 986, 105, 1),
('Mixing Textures', 765, 22, 1),
('Kitchen Refresh', 1242, 307, 2),
('Homemade Art Hacks', 1002, 193, 1),
('Refinishing Wood Floors', 1571, 7542, 3);
