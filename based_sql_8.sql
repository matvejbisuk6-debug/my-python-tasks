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

CREATE TABLE "public".