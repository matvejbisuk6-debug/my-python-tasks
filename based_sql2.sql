DROP TABLE IF EXISTS "public".current_name CASCADE;
DROP TABLE IF EXISTS "public".IATA_code CASCADE

CREATE TABLE "public".current_name (
city_id INT NOT NULL,
current_name TEXT UNIQUE,
region TEXT NOT NULL,
population_k INTEGER NOT NULL,
foundation_year INTEGER NOT NULL,
CHECK(population_k > 0),
PRIMARY KEY (city_id)
);

INSERT INTO "public".current_name(city_id, current_name, region, population_k, foundation_year) values
(1, 'Санкт-Петербург', 'г Санкт-Петербург', 5600, 1703),
(2, 'Кингисепп', 'Ленинградская область', 49, 1384),
(3, 'Тутаев', 'Ярослаская область', 39, 1822),
(4, 'Киров', 'Кировская область', 471, 1374),
(5, 'Переславль-Залесский', 'Ярославская область', 37, 1152),
(6, 'Калининград', 'Калининградская область', 490, 1255),
(7, 'Ульяновск', 'Ульяновская область', 612, 1648),
(8, 'Волгоград', 'Волгоградская область', 1012, 1589),
(9, 'Краснодар', 'Краснодарский край', 1200, 1793),
(10, 'Энгельс', 'Саратовская область', 222, 1747),
(11, 'Ногинск', 'Московская область', 103, 1389),
(12, 'Тольятти', 'Самарская область', 662, 1737),
(13, 'Куйбышев', 'Новосибирская область', 41, 1722),
(14, 'Пугачев', 'Саратовская область', 39, 1764),
(15, 'Маркс', 'Саратовская область', 28, 1765),
(16, 'Буденновск', 'Ставропольский край', 56, 1799),
(17, 'Комсомольск-на-Амуре', 'Хабаровский край', 233, 1860),
(18, 'Анадырь', 'Чукотский автономный округ', 13, 1889),
(19, 'Артем', 'Приморский край', 108, 1908),
(20, 'Советская гавань', 'Хабаровский край', 23, 1853);

CREATE TABLE "public".name_history (
history_id INT NOT NULL,
city_id INT NOT NULL,
prerevolutionary_name TEXT UNIQUE,
year_from INT NOT NULL,
year_to INT NOT NULL,
CHECK( year_to > year_from),
PRIMARY KEY(history_id),
FOREIGN KEY (city_id) REFERENCES "public".current_name(city_id) ON DELETE CASCADE
);

INSERT INTO "public".name_history(history_id, city_id, prerevolutionary_name, year_from, year_to) values
(1, 7, 'Симбирск', 1648, 1924),
(2, 14, 'Николаевск', 1764, 1918),
(3, 20, 'Императорская гавань', 1853, 1930),
(4, 1, 'Петроград', 1703, 1924),
(5, 9, 'Екатеринодар', 1793, 1920),
(6, 17, 'Пермское', 1860, 1932),
(7, 2, 'Ямбург', 1384, 1922),
(8, 8, 'Царицын', 1589, 1925),
(9, 13, 'Каинск', 1722, 1935),
(10, 18, 'Ново-Мариинск', 1889, 1924),
(11, 3, 'Романов-Борисоглебск', 1822, 1918),
(12, 6, 'Королевец', 1255, 1945),
(13, 10, 'Покровск', 1747, 1931),
(14, 16, 'Святой крест', 1899, 1921),
(15, 19, 'Зыбунные Копи', 1908, 1924),
(16, 15, 'Екатериненштадт', 1765, 1920),
(17, 11, 'Богородск', 1389, 1930),
(18, 4, 'Вятка', 1374, 1934),
(19, 12, 'Ставрополь-на-Волге', 1737, 1964);

SELECT * FROM "public".current_name;

SELECT * FROM "public".name_history;

SELECT current_name, region, population_k
FROM "public".current_name
ORDER BY population_k

SELECT current_name, region, population_k
FROM "public".current_name
WHERE population_k >= 100 AND population_k <= 1000
ORDER BY population_k

UPDATE "public".current_name SET population_k = 35
WHERE current_name = 'Тутаев' AND region = 'Ярославская область';

SELECT * FROM "public".current_name
WHERE current_name = 'Тутаев';

ALTER TABLE "public".current_name
ADD COLUMN area INT;

UPDATE "public".current_name SET area = 1439 WHERE current_name = 'Санкт-Петербург';
UPDATE "public".current_name SET area = 44 WHERE current_name = 'Кингисепп';
UPDATE "public".current_name SET area = 25 WHERE current_name = 'Тутаев';
UPDATE "public".current_name SET area = 169 WHERE current_name = 'Киров';
UPDATE "public".current_name SET area = 23 WHERE current_name = 'Переславль-Залесский';
UPDATE "public".current_name SET area = 224 WHERE current_name = 'Калининград';
UPDATE "public".current_name SET area = 316 WHERE current_name = 'Ульяновск';
UPDATE "public".current_name SET area = 859 WHERE current_name = 'Волгоград';
UPDATE "public".current_name SET area = 841 WHERE current_name = 'Краснодар';
UPDATE "public".current_name SET area = 113 WHERE current_name = 'Энгельс';
UPDATE "public".current_name SET area = 43 WHERE current_name = 'Ногинск';
UPDATE "public".current_name SET area = 314 WHERE current_name = 'Тольятти';
UPDATE "public".current_name SET area = 109 WHERE current_name = 'Куйбышев';
UPDATE "public".current_name SET area = 79 WHERE current_name = 'Пугачев';
UPDATE "public".current_name SET area = 16 WHERE current_name = 'Маркс';
UPDATE "public".current_name SET area = 62 WHERE current_name = 'Буденновск';
UPDATE "public".current_name SET area = 359 WHERE current_name = 'Комсомольск-на-Амуре';
UPDATE "public".current_name SET area = 122 WHERE current_name = 'Артем';
UPDATE "public".current_name SET area = 20 WHERE current_name = 'Анадырь';
UPDATE "public".current_name SET area = 69 WHERE current_name = 'Советская гавань';

SELECT * FROM "public".current_name
ORDER BY city_id, area;
ALTER TABLE "public".current_name ALTER COLUMN area SET NOT NULL;
SELECT * FROM "public".current_name;
ALTER TABLE "public".current_name ADD CHECK ( area >= 300);
SELECT * FROM "public".current_name;

CREATE TABLE "public".IATA_code (
IATA_id INT NOT NULL,
city_id INT NOT NULL,
IATA_code VARCHAR(10) NOT NULL,
PRIMARY KEY (IATA_id)
);

INSERT INTO "public".IATA_code (IATA_id, city_id, IATA_code) values
(1, 1, 'LED'),
(2, 4, 'KVX'),
(3, 6, 'KGD'),
(4, 7, 'ULV'),
(5, 8, 'VOG'),
(6, 9, 'KRR'),
(7, 18, 'DYR');

SELECT * FROM "public".IATA_code;

ALTER TABLE "public".IATA_code
ALTER COLUMN IATA_code SET DATA TYPE TEXT
USING (CASE WHEN IATA_code = 'LED' THEN 'SPB'
WHEN IATA_code = 'KVX' THEN 'VTK'
WHEN IATA_code = 'KGD' THEN 'KRL'
WHEN IATA_code = 'ULV' THEN 'SMB'
WHEN IATA_code = 'VOG' THEN 'TSY'
WHEN IATA_code = 'KRR' THEN 'EKD'
WHEN IATA_code = 'DYR' THEN 'NMR'
END );

SELECT * FROM "public".IATA_code
