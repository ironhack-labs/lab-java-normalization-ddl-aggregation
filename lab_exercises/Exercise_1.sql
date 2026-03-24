USE ironhack ;
CREATE TABLE IF NOT EXISTS author(
id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(100) NOT NULL UNIQUE
);


CREATE TABLE IF NOT
 EXISTS posts(
id INT AUTO_INCREMENT PRIMARY KEY,
author_id INT NOT NULL,
title VARCHAR(100) NOT NULL,
word_count INT NOT NULL,
views INT NOT NULL,
FOREIGN KEY (author_id) REFERENCES author(id)
);


INSERT INTO author (name) VALUES 
('Maria Charlotte'),
('Juan Perez'),
('Gemma Alcocer');

INSERT INTO posts (title , word_count , views, author_id ) VALUES
('Best Paint Colors', 814, 14, 1),
('Small Space Decorating Tips', 1146, 221, 2),
('Hot Accessories', 986, 105, 1),
('Mixing Textures', 765, 22, 1),
('Kitchen Refresh', 1242, 307, 2),
('Homemade Art Hacks', 1002, 193, 1),
('Refinishing Wood Floors', 1571, 7542, 3);

