CREATE DATABASE IF NOT EXISTS airport;
USE airport;

-- EXERCISE 1 --
#First we should add a PRIMARY KEY and then split the tables.

CREATE TABLE authors (
	id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL
);

CREATE TABLE blogs (
	id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    word_count INT NOT NULL,
    views BIGINT NOT NULL,
    author_id INT NOT NULL,
    CONSTRAINT fk_author_blog FOREIGN KEY (author_id) REFERENCES authors(id)
);

INSERT INTO authors (full_name)
VALUES
	('Maria Charlotte'),
    ('Juan Perez'),
    ('Gemma Alcocer');
    
    
INSERT INTO blogs (title, word_count, views, author_id)
VALUES
	('Best Paint Colors', 814, 14, 1),
    ('Small Space Decoration Tips', 1146, 221, 2),
    ('Hot Accessories', 986, 105, 1),
    ('Mixing Textures', 765, 22, 1),
    ('Kitchen Refresh', 1242, 307, 2),
    ('Homemade Wood Floors', 1002, 193, 1),
    ('Refinishing Wood Floors', 1571, 7542, 3);
    
    
    
    
    
    
    
    
