DROP DATABASE IF EXISTS blog_lab;
CREATE DATABASE blog_lab;
USE blog_lab;

-- =====================================================
-- Exercise 1: Normalize a Blog Database
-- =====================================================

-- Raw data problem:
-- The author name is repeated many times.
-- A normalized design separates authors from articles.
-- This avoids redundancy and makes updates easier.

CREATE TABLE authors (
                         id INT NOT NULL AUTO_INCREMENT,
                         name VARCHAR(100) NOT NULL UNIQUE,
                         PRIMARY KEY (id)
);

CREATE TABLE articles (
                          id INT NOT NULL AUTO_INCREMENT,
                          author_id INT NOT NULL,
                          title VARCHAR(255) NOT NULL,
                          word_count INT NOT NULL,
                          views INT NOT NULL,
                          PRIMARY KEY (id),
                          FOREIGN KEY (author_id) REFERENCES authors(id),
                          CHECK (word_count > 0),
                          CHECK (views >= 0)
);

INSERT INTO authors (name) VALUES
                               ('Maria Charlotte'),
                               ('Juan Perez'),
                               ('Gemma Alcocer');

INSERT INTO articles (author_id, title, word_count, views) VALUES
                                                               (1, 'Best Paint Colors', 814, 14),
                                                               (2, 'Small Space Decorating Tips', 1146, 221),
                                                               (1, 'Hot Accessories', 986, 105),
                                                               (1, 'Mixing Textures', 765, 22),
                                                               (2, 'Kitchen Refresh', 1242, 307),
                                                               (1, 'Homemade Art Hacks', 1002, 193),
                                                               (3, 'Refinishing Wood Floors', 1571, 7542);

-- Test query
SELECT
    a.name AS author_name,
    ar.title,
    ar.word_count,
    ar.views
FROM articles ar
         INNER JOIN authors a ON ar.author_id = a.id;