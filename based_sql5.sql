CREATE TABLE "public".old_regions_far_east (
old_regions_id INT NOT NULL,
old_regions TEXT UNIQUE,
administrative_center TEXT NOT NULL,
auto_code INT UNIQUE,
PRIMARY KEY(old_regions),
CHECK(auto_code > 0)
);

INSERT INTO "public".old_regions_far_east (old_regions_id, old_regions, administrative_center, auto_code) values
(1, 'Чукотская Автономная Область', 'Анадырь', 87),
(2, 'Камчатский край', 'Петропавловск-Камчатский', 41),
(3, 'Магаданская область', 'Магадан', 49),
(4, 'Охотский и Аянский район', 'Охотск и аян', 27),
(5, 'Хабаровский край', 'Хабаровск', 27),
(6, 'Приморский край', 'Владивосток', 25),
(7, 'Сахалинская область', 'Южно-Сахалинск', 65),
(8, 'Еврейская Автономная область', 'Биробиджан', 79),
(8, 'Амурская область', 'Благовещенск', 28)

CREATE TABLE "public".old_districs_far_east (
old_districs_id INT NOT NULL,
old_districs TEXT NOT NULL,
districs_administrative_center TEXT NOT NULL,
PRIMARY KEY(old_districs),
FOREIGN KEY (old_region_id) REFERENCES "public".old_region_far_east(old_regions_id)
);

INSERT INTO "public".old_districs_far_east (old_districs_id, old_districs, districs_administrative_center) values
(1, 'Певексий район', 'город Певек'),
(2, 'Чукотский район', 'село Лаврентия'),
(3, 'Анадырский район', 'город Анадарь'),
(4, 'Городской округ Петропавловск-Камчатский', 'город Петропавловск-Камчатский'),
(5, 'Тигильский район', 'село Тигиль'),
(6, 'Усть-Камчатский район', 'поселок Усть-Камчатск')