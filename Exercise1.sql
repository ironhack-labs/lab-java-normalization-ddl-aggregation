CREATE TABLE authors (
    author_id INT PRIMARY KEY,
    author_name VARCHAR(100) NOT NULL
);

CREATE TABLE posts (
    post_id INT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    word_count INT,
    views INT,
    author_id INT,
    FOREIGN KEY (author_id) REFERENCES authors(author_id)
);

INSERT INTO authors (author_id, author_name) VALUES
(1, 'Maria Charlotte'),
(2, 'Juan Perez'),
(3, 'Gemma Alcocer');

INSERT INTO posts (post_id, title, word_count, views, author_id) VALUES
(1, 'Best Paint Colors', 814, 14, 1),
(2, 'Small Space Decorating Tips', 1146, 221, 2),
(3, 'Hot Accessories', 986, 105, 1),
(4, 'Mixing Textures', 765, 22, 1),
(5, 'Kitchen Refresh', 1242, 307, 2),
(6, 'Homemade Art Hacks', 1002, 193, 1),
(7, 'Refinishing Wood Floors', 1571, 7542, 3);
