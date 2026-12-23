DROP TABLE IF EXISTS public.river_ports CASCADE;

CREATE TABLE public.river_ports (
    port_id SERIAL PRIMARY KEY,
    port_name VARCHAR(100) NOT NULL,
    river_basin VARCHAR(100) NOT NULL,
    cargo_tons_year INT NOT NULL,
    berths_count INT NOT NULL,
    founded_year INT NOT NULL
);

INSERT INTO public.river_ports (port_name, river_basin, cargo_tons_year, berths_count, founded_year) VALUES
('Рыбинский порт', 'Волжский бассейн', 42000, 14, 1845),
('Ярославский речной порт', 'Волжский бассейн', 85000, 18, 1862),
('Костромской порт', 'Волжский бассейн', 31000, 10, 1890),
('Кинешемский порт', 'Волжский бассейн', 27000, 8, 1912)б
('Череповецкий порт', 'Волго-Балтийский бассейн', 120000, 22, 1938),
('Вытегорский порт', 'Волго-Балтийский бассейн', 19000, 11, 1810),
('Печорский порт', 'Северный бассейн', 48000, 15, 1941),
('Котласский порт', 'Северный бассейн', 63000, 19, 1918),
('Архангельский речной порт', 'Северный бассейн', 94000, 25, 1785),
('Тобольский порт', 'Обь-Иртышский Сибирский бассейн', 71000, 16, 1888),
('Омский речной порт', 'Обь-Иртышский Сибирский бассейн', 110000, 21, 1904),
('Пермский порт', 'Камский бассейн', 89000, 17, 1875);

CREATE OR REPLACE VIEW "public".top_river_basins AS
SELECT river_basin,
STRING_AGG(port_name, ' - '), COUNT(*)
FROM "public".river_ports
WHERE founded_year  BETWEEN 1800 AND 1950
AND river_basin NOT LIKE '%Сибирский%'
AND berths_count::text LIKE '__'
GROUP BY river_basin
ORDER BY river_basin
LIMIT 7;

SELECT * FROM "public".top_river_basins;

CREATE TABLE "public".flight_routes (
route_id SERIAL NOT NULL,
airline VARCHAR(100) NOT NULL,
departure_city VARCHAR(100) NOT NULL,
arrival_city VARCHAR(100) NOT NULL,
ticket_price INT NOT NULL,
flight_number VARCHAR(20) NOT NULL,
PRIMARY KEY(route_id)
);

INSERT INTO "public".flight_routes(airline, departure_city, arrival_city, ticket_price, flight_number) values
('S7 Airlines', 'Москва', 'Сочи', 12000, 'SU105'),
('S7 Airlines', 'Владивосток', 'Самара', 25000, 'SU233'),
('S7 Airlines', 'Минеральные Воды', 'Минск', 30000, 'SU345'),
('Аэрофлот', 'Казань', 'Шарм-эль-Шейх', 40000, 'S7204'),
('Аэрофлот', 'Санкт-Петербург', 'Анталья', 35000, 'S2545'),
('Аэрофлот', 'Пхукет', 'Новосибирск', 40000, 'S8734'),
('Победа', 'Шарм-Эль-Шейх', 'Ярославль', 45000, 'DP412'),
('Победа', 'Белград', 'Сочи', 35000, 'DP121'),
('Победа', 'Сочи', 'Москва', 7000, 'DP972');

CREATE OR REPLACE VIEW "public".airline_routes_summary AS
SELECT airline, STRING_AGG(arrival_city, ' / ')
FROM "public".flight_routes
WHERE ticket_price::text NOT LIKE '%000'
AND flight_number ~ '^(S7|SU')
AND ticket_price BETWEEN 15000 AND 25000
GROUP BY airline
ORDER BY airline;


SELECT * FROM "public".airline_routes_summary;