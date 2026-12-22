CREATE TABLE "public".rail_stations (
    station_id SERIAL PRIMARY KEY,
    station_name VARCHAR(100) NOT NULL,
    railway_branch VARCHAR(100) NOT NULL,
    passengers_per_day INT NOT NULL,
    foundation_year INT NOT NULL
);

INSERT INTO "public".rail_stations (station_name, railway_branch, passengers_per_day, foundation_year) VALUES
('Ярославль-Главный', 'Северная железная дорога', 14500, 1870),
('Ростов-Ярославский', 'Северная железная дорога', 3200, 1870),
('Александров-1', 'Московская железная дорога', 9800, 1870),
('Арзамас-2', 'Горьковская железная дорога', 4100, 1901),
('Бологое-Московское', 'Октябрьская железная дорога', 6500, 1851),
('Переславль', 'Северная железная дорога', 450, 1958),
('Рыбинск-Пассажирский', 'Северная железная дорога', 5300, 1870),
('Ярославль-Московский', 'Северная железная дорога', 7900, 1870),
('Муром-1', 'Горьковская железная дорога', 4800, 1880),
('Тверь', 'Октябрьская железная дорога', 18200, 1850);


CREATE OR REPLACE VIEW "public".busy_branches_report AS
SELECT railway_branch, COUNT(*),
STRING_AGG(station_name, ' | ')
FROM "public".rail_stations
WHERE foundation_year BETWEEN 1850 AND 1910
AND passengers_per_day::text LIKE '____' OR passengers_per_day::text LIKE '_____'
GROUP BY railway_branch
ORDER BY railway_branch
LIMIT 2;

SELECT * FROM "public".busy_branches_report;