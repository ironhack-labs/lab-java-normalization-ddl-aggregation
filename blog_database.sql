CREATE DATABASE blog_system;
USE blog_system;

CREATE TABLE author
(
    id          INT PRIMARY KEY AUTO_INCREMENT,
    author_name VARCHAR(100) NOT NULL
);

CREATE TABLE blog_post
(
    id         INT PRIMARY KEY AUTO_INCREMENT,
    title      VARCHAR(255) NOT NULL,
    word_count INT,
    views      INT,
    author_id  INT,
    FOREIGN KEY (author_id) REFERENCES author (id)
);

INSERT INTO author (author_name)
VALUES ('Maria Charlotte'),
       ('Juan Perez'),
       ('Gemma Alcocer');

INSERT INTO blog_post (title, word_count, views, author_id)
VALUES ('Best Paint Colors', 814, 14, 1),
       ('Small Space Decorating Tips', 1146, 221, 2),
       ('Hot Accessories', 986, 105, 1),
       ('Mixing Textures', 765, 22, 1),
       ('Kitchen Refresh', 1242, 307, 2),
       ('Homemade Art Hacks', 1002, 193, 1),
       ('Refinishing Wood Floors', 1571, 7542, 3);

