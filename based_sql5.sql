DROP TABLE IF EXISTS "public".old_regions_far_east CASCADE;
DROP TABLE IF EXISTS "public".old_districs_far_east CASCADE;

CREATE TABLE "public".old_regions_far_east (
old_regions_id INT NOT NULL,
old_regions TEXT UNIQUE,
administrative_center TEXT NOT NULL,
auto_code INT NOT NULL,
PRIMARY KEY(old_regions_id),
CHECK(auto_code > 0)
);

INSERT INTO "public".old_regions_far_east (old_regions_id, old_regions, administrative_center, auto_code) values
(1, 'Чукотская Автономный Округ', 'Анадырь', 87),
(2, 'Камчатский край', 'Петропавловск-Камчатский', 41),
(3, 'Магаданская область', 'Магадан', 49),
(4, 'Охотский и Аянский район', 'Охотск и аян', 27),
(5, 'Хабаровский край', 'Хабаровск', 27),
(6, 'Приморский край', 'Владивосток', 25),
(7, 'Сахалинская область', 'Южно-Сахалинск', 65),
(8, 'Еврейская Автономная область', 'Биробиджан', 79),
(9, 'Амурская область', 'Благовещенск', 28),
(10, 'Республика Якутия', 'Якутск', 14),
(11, 'Республика Бурятия', 'Улан Удэ', 03);

CREATE TABLE "public".old_districs_far_east (
old_districs_id INT NOT NULL,
old_region_id INT NOT NULL,
old_districs TEXT UNIQUE,
districs_administrative_center TEXT NOT NULL,
PRIMARY KEY(old_districs_id),
FOREIGN KEY (old_region_id) REFERENCES "public".old_regions_far_east(old_regions_id)
);

INSERT INTO "public".old_districs_far_east (old_districs_id, old_region_id, old_districs, districs_administrative_center) values
(1, 1, 'Певекский район', 'город Певек'),
(2, 1, 'Чукотский район', 'село Лаврентия'),
(3, 1, 'Анадырский район', 'город Анадарь'),
(4, 2, 'Городской округ Петропавловск-Камчатский', 'город Петропавловск-Камчатский'),
(5, 2, 'Тигильский район', 'село Тигиль'),
(6, 2, 'Усть-Камчатский район', 'поселок Усть-Камчатск'),
(7, 2, 'Пенжинский район', 'село Каменское'),
(8, 3, 'Северо-эвенкский городской округ', 'ПГТ Эвенск'),
(9, 3, 'Сусуманский район', 'город Сусуман'),
(10, 3, 'Городской округ Магадан', 'город Магадан'),
(11, 4, 'Охотский район', 'ПГТ Охотск'),
(12, 10, 'Верхнеколымский улус', 'город Верхнеколымск'),
(13, 10, 'Олекминский район', 'город Олекминск'),
(14, 10, 'Верхоянский улус', 'город Верхоянск'),
(15, 10, 'Алданский район', 'город Алдан'),
(16, 10, 'городской округ Якутск', 'город Якутск'),
(17, 10, 'Булунский улус', 'ПГТ Тикси'),
(18, 10, 'Вилюйский улус', 'город Вилюйск'),
(19, 11, 'городской округ Улан Удэ', 'город Улан Удэ'),
(20, 11, 'городской округ Северобайкальск', 'город Северобайкальск'),
(21, 11, 'Кяхтский район', 'город Кяхта'),
(22, 11, 'Кабанский район', 'город Кабанск'),
(23, 11, 'Баргузинский район', 'село Баргузинск'),
(24, 11, 'Селенгинский район', 'город Гусиноозерск');

SELECT * FROM "public".old_regions_far_east;

SELECT * FROM "public".old_regions_far_east
ORDER BY auto_code;

SELECT * FROM "public".old_regions_far_east
WHERE auto_code >= 27 AND auto_code <= 60;

UPDATE "public".old_regions_far_east
SET auto_code = 41
WHERE old_regions = 'Камчатский край';

SELECT * FROM "public".old_regions_far_east
WHERE old_regions = 'Камчатский край';

SELECT auto_code, count(*)
FROM "public".old_regions_far_east
GROUP BY auto_code;

ALTER TABLE "public".old_regions_far_east
ADD COLUMN population INT;

UPDATE "public".old_regions_far_east SET population = 288200 WHERE old_regions = 'Камчатский край';
UPDATE "public".old_regions_far_east SET population = 47700 WHERE old_regions = 'Чукотский Автономный Округ';
UPDATE "public".old_regions_far_east SET population = 134500 WHERE old_regions = 'Магаданская область';

SELECT * FROM "public".old_regions_far_east;

ALTER TABLE "public".old_regions_far_east
RENAME old_regions TO regions;

SELECT * FROM "public".old_regions_far_east;

ALTER TABLE "public".old_regions_far_east
ADD UNIQUE (regions);

SELECT * FROM "public".old_regions_far_east
