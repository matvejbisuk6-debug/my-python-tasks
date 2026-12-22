DROP TABLE IF EXISTS "public".actual_streets;
DROP TABLE IF EXISTS "public".new_history_street

CREATE TABLE "public".cities (
town_city_id INT NOT NULL,
town_city TEXT UNIQUE,
population INT NOT NULL,
region TEXT NOT NULL,
CHECK(population > 500),
PRIMARY KEY(town_city_id)
);

INSERT INTO "public".cities(town_city_id, town_city, population, region) values
(1, 'Пошехонье', 5031, 'Ярославская область'),
(2, 'Любим', 5060, 'Ярославская область'),
(3, 'Белозерск', 8183, 'Вологодская область'),
(4, 'Солигалич', 5534, 'Костромская область'),
(5, 'Кадников', 4022, 'Вологодская область'),
(6, 'Чухлома', 4252, 'Костромская область'),
(7, 'Каргополь', 8648, 'Архангельская область'),
(8, 'Шенкурск', 4365, 'Архангельская область'),
(9, 'Горбатов', 1925, 'Нижегородская область'),
(10, 'Сольвычегодск', 1768, 'Архангельская область');

CREATE TABLE "public".actual_streets(
street_id INT NOT NULL,
town_city_id INT NOT NULL,
street_name TEXT NOT NULL,
type_of_street TEXT NOT NULL,
PRIMARY KEY(street_id),
FOREIGN KEY(town_city_id) REFERENCES "public".cities(town_city_id)
);

INSERT INTO "public".actual_streets(street_id, town_city_id, street_name, type_of_street) values
(1, 1, 'Семенишина', 'Улица'),
(2, 1, 'Красноармейская', 'Улица'),
(3, 1, 'Володарского', 'улица'),
(4, 4, 'Советская', 'улица'),
(5, 4, 'Первомайская', 'улица'),
(6, 4, 'Зои Космодемьянской', 'улица'),
(7, 7, 'Калинина', 'улица'),
(8, 7, 'Октябрьский', 'проспект'),
(9, 7, '3-го интернационала', 'улица'),
(10, 6, 'Первомайская', 'улица'),
(11, 6, 'Максима Горького', 'улица'),
(12, 6, 'Калинина', 'улица');

CREATE TABLE "public".new_history_street(
new_street_id INT NOT NULL,
street_id INT NOT NULL,
new_old_street TEXT NOT NULL,
type_of_street TEXT NOT NULL,
PRIMARY KEY(new_street_id),
FOREIGN KEY(street_id) REFERENCES "public".actual_streets(street_id)
);

INSERT INTO "public".new_history_street (new_street_id, street_id, new_old_street, type_of_street) values
(1, 1, 'Мологская', 'улица'),
(2, 2, 'Георгиевская', 'улица'),
(3, 3, 'Княжеская', 'улица'),
(4, 4, 'Большая Воскресенская', 'улица'),
(5, 5, 'Бориса Годунова', 'улица'),
(6, 6, 'Ивана Сусанина', 'улица'),
(7, 7, 'Столыпина', 'улица'),
(8, 8, 'Санкт-Петербургский', 'проспект'),
(9, 9, 'генерала Миллера', 'улица'),
(10, 10, 'Преподобного Авраамия', 'улица'),
(11, 11, 'Михаила Пуговкина', 'улица'),
(12, 12, 'князя Святослава', 'улица'),

SELECT * FROM "public".cities

SELECT town_city, population FROM "public".cities;

SELECT town_city, population
FROM "public".cities
ORDER BY population;

SELECT town_city, population
FROM "public".cities
WHERE population >= 4000 AND population <= 8000;

UPDATE "public".cities
SET population = 5150
WHERE town_city = 'Пошехонье'

SELECT * FROM "public".cities
WHERE town_city = 'Пошехонье'

SELECT type_of_street, STRING_AGG(street_name, ', ')
FROM "public".actual_streets
GROUP BY type_of_street

SELECT type_of_street, COUNT(*)
FROM "public".actual_streets
GROUP BY type_of_street

ALTER TABLE "public".cities
ADD COLUMN area INT NOT NULL DEFAULT 1;

UPDATE "public".cities SET area = 6 WHERE town_city = 'Пошехонье';
UPDATE "public".cities SET area = 11 WHERE town_city = 'Любим';
UPDATE "public".cities SET area = 16 WHERE town_city = 'Белозерск';
UPDATE "public".cities SET area = 8 WHERE town_city = 'Солигалич';
UPDATE "public".cities SET area = 4 WHERE town_city = 'Кадников';
UPDATE "public".cities SET area = 7 WHERE town_city = 'Чухлома';
UPDATE "public".cities SET area = 13 WHERE town_city = 'Каргополь';
UPDATE "public".cities SET area = 4 WHERE town_city = 'Шенкурск';
UPDATE "public".cities SET area = 12 WHERE town_city = 'Горбатов';
UPDATE "public".cities SET area = 8 WHERE town_city = 'Сольвычегодск';

SELECT * FROM "public".cities;
ALTER TABLE "public".cities ALTER COLUMN area SET NOT NULL;

CREATE VIEW "public".towns AS
SELECT town_city,
population,
COUNT(*)
FROM "public".cities
GROUP BY town_city, population
ORDER BY town_city, population

SELECT * FROM "public".towns

DROP VIEW IF EXISTS "public".town;

CREATE OR REPLACE VIEW "public".town AS
SELECT town_city,
town_city_id,
COUNT(*) AS num_seats
FROM "public".cities
GROUP BY town_city, town_city_id
ORDER BY town_city, town_city_id;

SELECT * FROM "public".town;

DROP VIEW "public".town;

CREATE OR REPLACE VIEW "public".town (code, townes, num_seats) AS
SELECT town_city,
town_city_id,
COUNT(*)
FROM "public".cities
GROUP BY town_city, town_city_id
ORDER BY town_city, town_city_id;

SELECT * FROM "public".town;

SELECT * FROM "public".cities
WHERE region LIKE 'Ярославская область%';

SELECT * FROM "public".cities
WHERE region NOT LIKE 'Ярославская область%'
AND region NOT LIKE 'Архангельская область%';

SELECT * FROM "public".cities
WHERE population::text LIKE '____';

SELECT * FROM "public".cities
WHERE region ~ '^(Яр|Ар)';

SELECT * FROM "public".cities
WHERE population BETWEEN 3000 AND 6000;

SELECT * FROM "public".cities
ORDER BY population DESC;

SELECT region FROM "public".cities;

SELECT DISTINCT region FROM "public".cities
ORDER BY 1;

SELECT town_city, population, region
FROM "public".cities
ORDER BY region desc
LIMIT 3;

SELECT town_city, population, region
FROM "public".cities
ORDER BY region DESC
LIMIT 3
OFFSET 3;