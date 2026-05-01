CREATE DATABASE IF NOT EXISTS blog_bd;
USE blog_bd;


CREATE TABLE authors(
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE posts(
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    word_count INT NOT NULL CHECK (word_count > 0),
    views INT NOT NULL CHECK (views >= 0),
    author_id INT NOT NULL,

    CONSTRAINT fk_posts_authors
        FOREIGN KEY (author_id)
            REFERENCES authors (id)
);