-- Exercise 1: Blog Database

-- Drop tables if they exist
DROP TABLE IF EXISTS posts;
DROP TABLE IF EXISTS authors;

-- Create tables
CREATE TABLE authors (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE posts (
    id INT PRIMARY KEY AUTO_INCREMENT,
    author_id INT NOT NULL,
    title VARCHAR(200) NOT NULL UNIQUE,
    word_count INT,
    views INT,
    FOREIGN KEY (author_id) REFERENCES authors(id)
);


-- Optional: Insert sample data
-- INSERT INTO authors (name) VALUES (...);
-- INSERT INTO posts (author_id, title, word_count, views) VALUES (...);