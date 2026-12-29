CREATE TABLE "public".weather_stations (
station_id SERIAL PRIMARY KEY,
station_code VARCHAR(100) NOT NULL,
station_name VARCHAR(100) NOT NULL,
federal_district VARCHAR(100) NOT NULL,
elevation_m INT NOT NULL,
open_year INT NOT NULL,
CHECK(open_year > 0
AND elevation_m > 0)
);

INSERT INTO "public".weather_stations (station_code, station_name, federal_district, elevation_m, open_year) values
('RU-27514', 'Переславль-Залесский', 'Центральный ФО', 27, 1874),
('RU-28784', 'Рязань', 'Центральный ФО', 35, 1867),
('RU-12635', 'Москва', 'Центральный ФО', 50, 1830),
('RU-15717', 'Электросталь', 'Центральный ФО', 50, 1920),
('RU-23732', 'Санкт-Петербург', 'Северо-Западный ФО', 5, 1820),
('RU-87247', 'Великий Новгород', 'Северо-Западный ФО', 9, 1835),
('RU-37280', 'Вологда', 'Северо-Западный ФО', 75, 1896),
('RU-10293', 'Мурманск', 'Северо-Западный ФО', 64, 1915),
('RU-02933', 'Саратов', 'Приволжский ФО', 93, 1865),
('RU-46438', 'Нижний-Новгород', 'Приволжский ФО', 32, 1853),
('RU-21976', 'Казань', 'Приволжский ФО', 62, 1861),
('RU-98329', 'Самара', 'Приволжский ФО', 44, 1872);

ALTER TABLE "public".weather_stations
ADD COLUMN is_automated BOOLEAN NOT NULL DEFAULT FALSE;

UPDATE "public".weather_stations
SET is_automated = TRUE
WHERE open_year > 1950;

CREATE OR REPLACE VIEW "public".central_metro_report AS
SELECT federal_district, COUNT(*),
STRING_AGG(station_name, ', ')
FROM "public".weather_stations
WHERE open_year BETWEEN 1850 AND 1900
AND station_code ~ '^1|2'
AND federal_district NOT LIKE 'Поволжский%'
AND elevation_m::text LIKE '__'
GROUP BY federal_district
ORDER BY federal_district 2 DESC
LIMIT 3;

SELECT * FROM "public".central_metro_report

CREATE TABLE "public".historic_estates (
estate_id SERIAL PRIMARY KEY,
estate_name VARCHAR(100) NOT NULL,
region_name VARCHAR(100) NOT NULL,
foundation_year INT NOT NULL,
area_hectares INT NOT NULL,
cadastral_num VARCHAR(100) NOT NULL,
CHECK(foundation_year > 0
AND area_hectares > 0)
);

INSERT INTO "public".historic_estates(estate_name, region_name, foundation_year, area_hectares, cadastral_num) values
('Абрамцево', 'Московская область', 1644, 50, '50:13:0040211'),
('Тетерево', 'Московская область', 1907, 78, '28:91:8738948'),
('Аверино', 'Московская область', 1697, 45, '82:18:3729873'),
('Богородское', 'Московская область', 1828, 62, '89:78:4787482'),
('Евгеньево', 'Московская область', 1737, 94, '00:10:8237982'),
('Никольское', 'Ярославская область', 1652, 33, '09:93:8424793'),
('Ясная', 'Ярославская область', 1887, 24, '38:73:4629474'),
('Шатуново', 'Ярославская область', 1723, 84, '83:13:9392030'),
('Егорово', 'Ярославская область', 1922, 74, '74:19:4674299'),
('Зубцово', 'Ярославская область', 1645, 69, '65:29:9424748'),
('Суворово', 'Костромская область', 1701, 53, '37:73:7483573'),
('Архангельская', 'Костромская область', 1569, 47, '15:64:3478795'),
('Карабиха', 'Костромская область', 1853, 39, '93:27:3857398'),
('Матвеево', 'Костромская область', 1678, 29, '45:28:3897505'),
('Леоново', 'Костромская область', 1903, 93, '13:03:3478379');

CREATE OR REPLACE VIEW "public".estates_by_region_view AS
SELECT region_name, COUNT(*),
STRING_AGG(estate_name, ' | ')
FROM "public".historic_estates
WHERE foundation_year BETWEEN 1700 AND 1900
AND estate_name ~ '^(A|K)'
AND cadastral_num NOT LIKE '00:%'
AND area_hectares::text ~ '^[0-9] {2}$'
GROUP BY region_name
ORDER BY region_name DESC
LIMIT 3 OFFSET 1;

SELECT * FROM "public".estates_by_region_view

