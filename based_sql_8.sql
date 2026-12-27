CREATE TABLE "public".monuments (
    monument_id SERIAL PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    city VARCHAR(100) NOT NULL,
    arch_style VARCHAR(100) NOT NULL,
    build_year INT NOT NULL,
    registry_code VARCHAR(30) NOT NULL
);

INSERT INTO "public".monuments (title, city, arch_style, build_year, registry_code) VALUES
('Спасо-Преображенский собор', 'Переславль-Залесский', 'Древнерусское зодчество', 1150, '76141001'),
('Церковь Петра Митрополита', 'Переславль-Залесский', 'Шатровый стиль', 1585, '76141002'),
('Горицкий Успенский монастырь', 'Переславль-Залесский', 'Барокко', 1690, '76141003'),
('Даниловский Троицкий монастырь', 'Переславль-Залесский', 'Древнерусское зодчество', 1530, '76141004'),
('Церковь Сорока Мучеников', 'Переславль-Залесский', 'Барокко', 1750, '76141005'),
('Успенский собор Ростовского кремля', 'Ростов', 'Древнерусское зодчество', 1510, '76142001'),
('Церковь Иоанна Богослова', 'Ростов', 'Ростовское узорочье', 1680, '76142002'),
('Церковь Одигитрии', 'Ростов', 'Нарышкинское барокко', 1690, '00142003'),
('Церковь Воскресения Христова', 'Ростов', 'Ростовское узорочье', 1670, '76142004'),
('Церковь Царевича Дмитрия на Крови', 'Углич', 'Узорочье', 1690, '76143001'),
('Палаты угличских удельных князей', 'Углич', 'Древнерусское зодчество', 1480, '76143002'),
('Богоявленский собор', 'Углич', 'Классицизм', 1820, '76143003'),
('Церковь Ильи Пророка', 'Ярославль', 'Ярославское зодчество', 1650, '76140001');

CREATE OR REPLACE VIEW "public".ancient_stone_report AS
SELECT city,arch_style, COUNT(*) ,
STRING_AGG(title, ' , ')
FROM "public".monuments
WHERE build_year BETWEEN 1150 AND 1700
AND city ~ '^(Пере|Рост|Угл)'
AND registry_code NOT LIKE '%00'
AND build_year::text LIKE '%0'
GROUP BY city, arch_style
ORDER BY 1 ASC, 3 DESC;

SELECT * FROM "public".ancient_stone_report;

CREATE TABLE "public".museum_items (
item_id SERIAL PRIMARY KEY,
item_name VARCHAR(150) NOT NULL,
hall_name VARCHAR(100) NOT NULL,
creation_century INT NOT NULL,
insurance_value INT NOT NULL,
inventory VARCHAR(30) NOT NULL
);

INSERT INTO "public".museum_items(item_name, hall_name, creation_century, insurance_value, inventory) values
('Икона Спаса', 'Зал Живописи', '11', 445000, 1),
('Красивая картина', 'Зал Живописи', '18', 320000, 2),
('Картина с подвохом', 'Зал Живописи', '19', 1000000, 3),
('Шпага офицера', 'Зал Оружия', '17', 350000, 4),
('Золотой пистолет', 'Зал Оружия', '20', 1350000, 5),
('Древняя пушка', 'Зал Оружия', '16', 3500000, 6),
('Форма Офицера императорской гвардии', 'Парадный зал', '19', 2500000, 7);

CREATE OR REPLACE VIEW "public".valuable_halls_view AS
SELECT hall_name, COUNT(*),
STRING_AGG(item_name, '; ')
FROM "public".museum_items
WHERE insurance_value::text LIKE '______'
AND creation_century BETWEEN 17 AND 19
AND hall_name ~ '^(Зал)'
GROUP BY hall_name
ORDER BY hall_name DESC
LIMIT 4 OFFSET 1;

SELECT * FROM "public".valuable_halls_view

CREATE TABLE "public".bus_routes (
route_id SERIAL PRIMARY KEY,
route_number VARCHAR(100) NOT NULL,
carrier_name VARCHAR(100) NOT NULL,
destination_city VARCHAR(150) NOT NULL,
distance_km INT NOT NULL,
ticket_price INT NOT NULL
);

INSERT INTO "public".bus_routes(route_number, carrier_name, destination_city, distance_km, ticket_price) values
('501', 'Автотранс', 'Переславль-Залесский', '120', 500),
('502', 'Автотранс', 'Вологда', '350', 900),
('503', 'Автотранс', 'Санкт-Петербург', '800', 1200),
('104A', 'Ярославское АТП', 'Ростов', '500', 1700),
('105A', 'Ярославское АТП', 'Пошехонье', '250', 1300),
('106A', 'Ярославское АТП', 'Плес', '200', 1000),
('902', 'Мострансавто', 'Сергиев-Посад', '150', 1000),
('902', 'Мострансавто', 'Верея', '100', 800),
('241Б', 'Восточныелинии', 'Иваново', '200', 1500),
('501', 'Восточныелинии', 'Владимир', '320', 1400),
('241Б', 'CеверныйПутб', 'Кострома', '300', 1000),
('915', 'Северныйпуть', 'Ярославль', '250', 1200),
('241Б', 'CеверныйПутб', 'Нижний Новгород', '600', 1500);

CREATE OR REPLACE VIEW "public".regional_buses_report AS
SELECT carrier_name, COUNT(*),
STRING_AGG(destination_city, ', ')
FROM "public".bus_routes
WHERE distance_km BETWEEN 200 AND 500
AND route_number ~ '^(5|9)'
AND carrier_name NOT LIKE 'Мос%'
AND ticket_price::text LIKE '____'
GROUP BY carrier_name
ORDER BY 2 col_description
LIMIT 3;

SELECT * FROM "public".regional_buses_report;

CREATE TABLE "public".library_books (
book_id SERIAL PRIMARY KEY,
book_title TEXT NOT NULL,
author_surname VARCHAR(100) NOT NULL,
genre VARCHAR(100) NOT NULL,
publish_year INT NOT NULL,
pages_count INT NOT NULL
);

INSERT INTO "public".library_books (book_title, author_surname, genre, publish_year, pages_count) values
('История государства Российского: очерки', 'Карамзин Н.М.', 'История', 1989, 480),
('Русь и Великая Степь', 'Гумилев Л. Н.', 'История', 1992, 640),
('Переславль-Залесский: путеводитель', 'Васильев С. Д.', 'Краеведение', 1975, 224),
('Тихий Дон', 'Шолохов М. А.', 'Классика', 1965, 890),
('Мастер и Маргарита', 'Булгаков М. А.', 'Классика', 1973, 416),
('Пикник на обочине', 'Стругацкий А. Н.', 'Фантастика', 1980, 256),
('Туманность Андромеды', 'Ефремов И. А.', 'Фантастика', 1957, 368),
('Древнерусское зодчество XII-XVII веков', 'Воронин Н. Н.', 'Архитектура', 1961, 512),
('Былое и думы', 'Герцен А. И.', 'Классика', 1938, 720),
('Всемирная история в одном томе', 'Петров А. В.', 'История', 2015, 1250),
('Зодчество северо-Восточной Руси', 'Янин В. Л.', 'Архитектура', 1995, 340);

UPDATE "public".library_books
SET pages_count = pages_count + 10
WHERE genre = 'Кравеведение';

CREATE OR REPLACE VIEW "public".library_catalog_summary AS
SELECT genre, COUNT(*),
STRING_AGG(book_title, '/ ')
FROM "public".library_books
WHERE publish_year >= 1960 AND publish_year <= 2025
AND author_surname !~ '^(Я|Ю)'
AND pages_count::text LIKE '___'
AND genre NOT LIKE 'Фантастика'
GROUP BY genre
ORDER BY genre ASC
LIMIT 3 OFFSET 1;

SELECT * FROM "public".library_catalog_summary