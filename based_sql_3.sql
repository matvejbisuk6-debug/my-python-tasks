CREATE TABLE "public".cities (
town_city_id INT NOT NULL,
town_city TEXT UNIQUE,
population INT NOT NULL,
region TEXT UNIQUE,
CHECK(population > 500),
PRIMARY KEY(id)
);

INSERT INTO "public".cities(town_city_id, town_city, population, region) values
(1, 'Пошехонье', '5031', 'Ярославская область'),
(2, 'Любим', '5060', 'Ярославская область'),
(3, 'Белозерск', '8183', 'Вологодская область'),
(4, 'Солигалич', '5534', 'Костромская область'),
(5, 'Кадников', '4022', 'Вологодская область'),
(6, 'Чухлома', '4252', 'Костромская область'),
(7, 'Каргополь', '8648', 'Архангельская область'),
(8, 'Шенкурск', '4365', 'Архангельская область'),
(9, 'Горбатов', '1925', 'Нижегородская область'),
(10, 'Сольвычегодск', '1768', 'Архангельская область')

CREATE TABLE "public".actual_streets(
street_id INT NOT NULL,
town_city_id INT NOT NULL,
street_name TEXT UNIQUE,
type_of_street TEXT UNIQUE,
PRIMARY KEY(town_city_id, street_id),
FOREIGN KEY(town_city_id)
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
(12, 6, 'Калинина', 'улица'),

CREATE TABLE "public".new_history_street(
new_street_id INT NOT NULL,
street_id INT NOT NULL,
new_old_street TEXT UNIQUE,
type_of_street TEXT UNIQUE,
PRIMARY KEY(new_street_id, street_id),
FOREIGN KEY(street_id)
);

INSERT INTO "public".new_history_streer (new_street_id, street_id, new_old_street, type_of_street) values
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
