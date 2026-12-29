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

CREATE TABLE "public".historic_estates: