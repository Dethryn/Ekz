BEGIN TRANSACTION;
CREATE TABLE IF NOT EXISTS "Categorys" (
	"ID"	INTEGER NOT NULL UNIQUE,
	"CategoryName"	TEXT,
	PRIMARY KEY("ID" AUTOINCREMENT)
);
CREATE TABLE IF NOT EXISTS "Factorys" (
	"ID"	INTEGER NOT NULL UNIQUE,
	"FactoryName"	TEXT,
	PRIMARY KEY("ID" AUTOINCREMENT)
);
CREATE TABLE IF NOT EXISTS "Orders" (
	"ID"	INTEGER NOT NULL UNIQUE,
	"OrderNum"	INTEGER,
	"OrderDate"	TEXT,
	"FullName"	TEXT,
	"CategoryID"	INTEGER,
	"ProductName"	TEXT,
	"FactoryID"	INTEGER,
	"SizeID"	INTEGER,
	"Amount"	INTEGER,
	"PriceForUnit"	REAL,
	PRIMARY KEY("ID" AUTOINCREMENT),
	FOREIGN KEY("CategoryID") REFERENCES "Categorys"("ID"),
	FOREIGN KEY("FactoryID") REFERENCES "Factorys"("ID"),
	FOREIGN KEY("SizeID") REFERENCES "Sizes"("ID")
);
CREATE TABLE IF NOT EXISTS "Products" (
	"id"	INTEGER NOT NULL UNIQUE,
	"CategoryID"	INTEGER,
	"UndCategoryID"	INTEGER,
	"Image"	TEXT,
	"ProductName"	TEXT,
	"FactoryID"	INTEGER,
	"Description"	TEXT,
	"Compound"	TEXT,
	"Price"	INTEGER,
	PRIMARY KEY("id" AUTOINCREMENT),
	FOREIGN KEY("CategoryID") REFERENCES "Categorys"("ID"),
	FOREIGN KEY("FactoryID") REFERENCES "Factorys"("ID"),
	FOREIGN KEY("UndCategoryID") REFERENCES "UndCategorys"("ID")
);
CREATE TABLE IF NOT EXISTS "Sizes" (
	"ID"	INTEGER NOT NULL UNIQUE,
	"Size"	INTEGER,
	PRIMARY KEY("ID" AUTOINCREMENT)
);
CREATE TABLE IF NOT EXISTS "StockItems" (
	"ID"	INTEGER NOT NULL UNIQUE,
	"ProductName"	TEXT,
	"FactoryID"	INTEGER,
	"SizeID"	INTEGER,
	"AmountInStock"	INTEGER,
	PRIMARY KEY("ID" AUTOINCREMENT),
	FOREIGN KEY("FactoryID") REFERENCES "Factorys"("ID"),
	FOREIGN KEY("SizeID") REFERENCES "Sizes"("ID")
);
CREATE TABLE IF NOT EXISTS "UndCategorys" (
	"ID"	INTEGER NOT NULL UNIQUE,
	"UndCategoryName"	TEXT,
	PRIMARY KEY("ID" AUTOINCREMENT)
);
INSERT INTO "Categorys" ("ID","CategoryName") VALUES (1,'Женская верхняя одежда');
INSERT INTO "Categorys" ("ID","CategoryName") VALUES (2,'Мужская верхняя одежда');
INSERT INTO "Categorys" ("ID","CategoryName") VALUES (3,'Детская верхняя одежда');
INSERT INTO "Factorys" ("ID","FactoryName") VALUES (1,'Северная нить');
INSERT INTO "Factorys" ("ID","FactoryName") VALUES (2,'Верхний ветер');
INSERT INTO "Factorys" ("ID","FactoryName") VALUES (3,'Рябиновый цех');
INSERT INTO "Factorys" ("ID","FactoryName") VALUES (4,'Тканый берег');
INSERT INTO "Factorys" ("ID","FactoryName") VALUES (5,'Линия облаков');
INSERT INTO "Factorys" ("ID","FactoryName") VALUES (6,'Яркий карман');
INSERT INTO "Orders" ("ID","OrderNum","OrderDate","FullName","CategoryID","ProductName","FactoryID","SizeID","Amount","PriceForUnit") VALUES (1,1001,'05.03.2027','Елизарова Софья Матвеевна',1,'Пуховик «Зимний сад»',1,3,1,12742.5);
INSERT INTO "Orders" ("ID","OrderNum","OrderDate","FullName","CategoryID","ProductName","FactoryID","SizeID","Amount","PriceForUnit") VALUES (2,1001,'05.03.2027','Елизарова Софья Матвеевна',1,'Тренч «Апрельский ветер»',4,4,1,8242.5);
INSERT INTO "Orders" ("ID","OrderNum","OrderDate","FullName","CategoryID","ProductName","FactoryID","SizeID","Amount","PriceForUnit") VALUES (3,1001,'05.03.2027','Елизарова Софья Матвеевна',3,'Пуховик «Снежный фонарь»',6,14,2,6367.5);
INSERT INTO "Orders" ("ID","OrderNum","OrderDate","FullName","CategoryID","ProductName","FactoryID","SizeID","Amount","PriceForUnit") VALUES (4,1002,'18.03.2027','Власов Кирилл Валерьевич',2,'Пуховик «Полярная станция»',1,7,1,14242.5);
INSERT INTO "Orders" ("ID","OrderNum","OrderDate","FullName","CategoryID","ProductName","FactoryID","SizeID","Amount","PriceForUnit") VALUES (5,1002,'18.03.2027','Власов Кирилл Валерьевич',3,'Дождевик «Лужи»',6,13,1,2992.5);
INSERT INTO "Orders" ("ID","OrderNum","OrderDate","FullName","CategoryID","ProductName","FactoryID","SizeID","Amount","PriceForUnit") VALUES (6,1002,'18.03.2027','Власов Кирилл Валерьевич',1,'Куртка «Переулок»',4,4,1,5617.5);
INSERT INTO "Orders" ("ID","OrderNum","OrderDate","FullName","CategoryID","ProductName","FactoryID","SizeID","Amount","PriceForUnit") VALUES (7,1003,'31.03.2027','Мельникова Полина Степановна',1,'Пальто «Старая набережная»',4,3,1,13492.5);
INSERT INTO "Orders" ("ID","OrderNum","OrderDate","FullName","CategoryID","ProductName","FactoryID","SizeID","Amount","PriceForUnit") VALUES (8,1003,'31.03.2027','Мельникова Полина Степановна',1,'Пуховик «Тихий снег»',2,5,1,11617.5);
INSERT INTO "Orders" ("ID","OrderNum","OrderDate","FullName","CategoryID","ProductName","FactoryID","SizeID","Amount","PriceForUnit") VALUES (9,1003,'31.03.2027','Мельникова Полина Степановна',3,'Парка «Лесная тропа»',6,15,1,5467.5);
INSERT INTO "Orders" ("ID","OrderNum","OrderDate","FullName","CategoryID","ProductName","FactoryID","SizeID","Amount","PriceForUnit") VALUES (10,1004,'01.04.2027','Лебедев Роман Григорьевич',2,'Пуховик «Полярная станция»',1,8,1,18990.0);
INSERT INTO "Orders" ("ID","OrderNum","OrderDate","FullName","CategoryID","ProductName","FactoryID","SizeID","Amount","PriceForUnit") VALUES (11,1004,'01.04.2027','Лебедев Роман Григорьевич',2,'Пальто «Старый мост»',4,6,1,12742.5);
INSERT INTO "Orders" ("ID","OrderNum","OrderDate","FullName","CategoryID","ProductName","FactoryID","SizeID","Amount","PriceForUnit") VALUES (12,1004,'01.04.2027','Лебедев Роман Григорьевич',3,'Пуховик «Черничный лёд»',1,17,1,6742.5);
INSERT INTO "Orders" ("ID","OrderNum","OrderDate","FullName","CategoryID","ProductName","FactoryID","SizeID","Amount","PriceForUnit") VALUES (13,1005,'07.04.2027','Белова Алиса Ильинична',1,'Пальто «Синий туман»',5,4,1,11242.5);
INSERT INTO "Orders" ("ID","OrderNum","OrderDate","FullName","CategoryID","ProductName","FactoryID","SizeID","Amount","PriceForUnit") VALUES (14,1005,'07.04.2027','Белова Алиса Ильинична',1,'Куртка «Первый иней»',3,3,2,5992.5);
INSERT INTO "Orders" ("ID","OrderNum","OrderDate","FullName","CategoryID","ProductName","FactoryID","SizeID","Amount","PriceForUnit") VALUES (15,1005,'07.04.2027','Белова Алиса Ильинична',3,'Дождевик «Капля»',5,18,1,3217.5);
INSERT INTO "Orders" ("ID","OrderNum","OrderDate","FullName","CategoryID","ProductName","FactoryID","SizeID","Amount","PriceForUnit") VALUES (16,1005,'07.04.2027','Белова Алиса Ильинична',1,'Пальто «Синий туман»',5,8,1,11242.5);
INSERT INTO "Orders" ("ID","OrderNum","OrderDate","FullName","CategoryID","ProductName","FactoryID","SizeID","Amount","PriceForUnit") VALUES (17,1006,'14.04.2027','Юдина  Вероника Максимовна',1,'Плащ «Мелкий дождь»',5,4,1,6742.5);
INSERT INTO "Orders" ("ID","OrderNum","OrderDate","FullName","CategoryID","ProductName","FactoryID","SizeID","Amount","PriceForUnit") VALUES (18,1006,'14.04.2027','Юдина Вероника Максимовна',3,'Дождевик «Лужи»',6,14,1,3990.0);
INSERT INTO "Orders" ("ID","OrderNum","OrderDate","FullName","CategoryID","ProductName","FactoryID","SizeID","Amount","PriceForUnit") VALUES (19,1006,'14.04.2027','Юдина Вероника Максимовна',1,'Пуховик «Зимний сад»',1,5,1,16990.0);
INSERT INTO "Orders" ("ID","OrderNum","OrderDate","FullName","CategoryID","ProductName","FactoryID","SizeID","Amount","PriceForUnit") VALUES (20,1007,'23.04.2027','Власов Константин Павлович',2,'Парка «Дальний рейс»',2,10,1,10867.5);
INSERT INTO "Orders" ("ID","OrderNum","OrderDate","FullName","CategoryID","ProductName","FactoryID","SizeID","Amount","PriceForUnit") VALUES (21,1007,'23.04.2027','Власов Константин Павлович',2,'Пальто "Охра"',3,7,1,11617.5);
INSERT INTO "Orders" ("ID","OrderNum","OrderDate","FullName","CategoryID","ProductName","FactoryID","SizeID","Amount","PriceForUnit") VALUES (22,1007,'23.04.2027','Власов Константин Павлович',3,'Пуховик «Снежный фонарь»',6,15,2,8490.0);
INSERT INTO "Orders" ("ID","OrderNum","OrderDate","FullName","CategoryID","ProductName","FactoryID","SizeID","Amount","PriceForUnit") VALUES (23,1008,'30.04.2027','Селиванов Михаил Дмитриевич',2,'Куртка «Встречный ветер»',2,6,1,5242.5);
INSERT INTO "Orders" ("ID","OrderNum","OrderDate","FullName","CategoryID","ProductName","FactoryID","SizeID","Amount","PriceForUnit") VALUES (24,1007,'23.04.2027','Власов Константин Павлович',3,'Пуховик «Снежный фонарь»',6,15,2,8490.0);
INSERT INTO "Orders" ("ID","OrderNum","OrderDate","FullName","CategoryID","ProductName","FactoryID","SizeID","Amount","PriceForUnit") VALUES (25,1008,'30.04.2027','Селиванов Михаил Дмитриевич',2,'Куртка «Гавань»',4,4,1,6217.5);
INSERT INTO "Orders" ("ID","OrderNum","OrderDate","FullName","CategoryID","ProductName","FactoryID","SizeID","Amount","PriceForUnit") VALUES (26,1008,'30.04.2027','Селиванов Михаил Дмитриевич',3,'Куртка «Рыжий ёж»',3,21,1,4192.5);
INSERT INTO "Orders" ("ID","OrderNum","OrderDate","FullName","CategoryID","ProductName","FactoryID","SizeID","Amount","PriceForUnit") VALUES (27,1009,'01.05.2027','Барсукова Инга Романовна',1,'Пальто «Синий туман»',5,5,1,14990.0);
INSERT INTO "Orders" ("ID","OrderNum","OrderDate","FullName","CategoryID","ProductName","FactoryID","SizeID","Amount","PriceForUnit") VALUES (28,1009,'01.05.2027','Барсукова Инга Романовна',3,'Куртка «Синяя птица»',5,22,1,3667.5);
INSERT INTO "Orders" ("ID","OrderNum","OrderDate","FullName","CategoryID","ProductName","FactoryID","SizeID","Amount","PriceForUnit") VALUES (29,1009,'01.05.2027','Барсукова Инга Романовна',1,'Пуховик «Морошка»',3,2,1,10117.5);
INSERT INTO "Orders" ("ID","OrderNum","OrderDate","FullName","CategoryID","ProductName","FactoryID","SizeID","Amount","PriceForUnit") VALUES (30,1009,'01.05.2027','Барсукова Инга Романовна',2,'Парка «Старый кордон»',1,7,1,9742.5);
INSERT INTO "Orders" ("ID","OrderNum","OrderDate","FullName","CategoryID","ProductName","FactoryID","SizeID","Amount","PriceForUnit") VALUES (31,1010,'08.05.2027','Мельникова Полина Степановна',1,'Пальто «Старая набережная»',4,2,2,13492.5);
INSERT INTO "Orders" ("ID","OrderNum","OrderDate","FullName","CategoryID","ProductName","FactoryID","SizeID","Amount","PriceForUnit") VALUES (32,1010,'08.05.2027','Мельникова Полина Степановна',1,'Куртка «Белая чайка»',5,3,1,4867.5);
INSERT INTO "Orders" ("ID","OrderNum","OrderDate","FullName","CategoryID","ProductName","FactoryID","SizeID","Amount","PriceForUnit") VALUES (33,1010,'08.05.2027','Мельникова Полина Степановна',3,'Парка «Лесная тропа»',6,14,1,5467.5);
INSERT INTO "Orders" ("ID","OrderNum","OrderDate","FullName","CategoryID","ProductName","FactoryID","SizeID","Amount","PriceForUnit") VALUES (34,1011,'12.05.2027','Орехова Алёна Игоревна',3,'Куртка «Бумажный змей»',6,16,1,3442.5);
INSERT INTO "Products" ("id","CategoryID","UndCategoryID","Image","ProductName","FactoryID","Description","Compound","Price") VALUES (1,1,1,'IMG_W01.png','Пуховик «Зимний сад»',1,'Молочный удлинённый пуховик с высоким воротником и съёмным капюшоном.','Верх и подкладка: полиэстер 100%. Наполнитель: пух 80%, перо 20%.',16990);
INSERT INTO "Products" ("id","CategoryID","UndCategoryID","Image","ProductName","FactoryID","Description","Compound","Price") VALUES (2,1,1,'IMG_W02.png','Пуховик «Тихий снег»',2,'Графитовый стёганый пуховик до колена со скрытой двусторонней молнией.','Верх и подкладка: полиэстер 100%. Наполнитель: пух 80%, перо 20%.',15490);
INSERT INTO "Products" ("id","CategoryID","UndCategoryID","Image","ProductName","FactoryID","Description","Compound","Price") VALUES (3,1,1,'IMG_W03.png','Пуховик «Морошка»',3,'Терракотовый укороченный пуховик с объёмным воротником и боковыми карманами.','Верх и подкладка: полиэстер 100%. Наполнитель: пух 80%, перо 20%.',13490);
INSERT INTO "Products" ("id","CategoryID","UndCategoryID","Image","ProductName","FactoryID","Description","Compound","Price") VALUES (4,1,2,'IMG_W04.png','Пальто «Старая набережная»',4,'Песочное двубортное пальто длины миди с лацканами и поясом.','Верх: шерсть 70%, полиэстер 30%. Подкладка: вискоза 55%, полиэстер 45%.',17990);
INSERT INTO "Products" ("id","CategoryID","UndCategoryID","Image","ProductName","FactoryID","Description","Compound","Price") VALUES (5,1,2,'IMG_W05.png','Пальто «Синий туман»',5,'Пальто василькового цвета прямого кроя с потайной застёжкой.','Верх: шерсть 70%, полиэстер 30%. Подкладка: вискоза 55%, полиэстер 45%.',14990);
INSERT INTO "Products" ("id","CategoryID","UndCategoryID","Image","ProductName","FactoryID","Description","Compound","Price") VALUES (6,1,2,'IMG_W06.png','Пальто «Каштан»',3,'Шоколадное пальто-халат со спущенным плечом и широким поясом.','Верх: шерсть 70%, полиэстер 30%. Подкладка: вискоза 55%, полиэстер 45%.',15990);
INSERT INTO "Products" ("id","CategoryID","UndCategoryID","Image","ProductName","FactoryID","Description","Compound","Price") VALUES (7,1,3,'IMG_W07.png','Тренч «Апрельский ветер»',4,'Бежевый тренч с двойным рядом пуговиц, поясом и отлетной кокеткой.','Верх: хлопок 65%, полиэстер 35%. Подкладка: полиэстер 100%.',10990);
INSERT INTO "Products" ("id","CategoryID","UndCategoryID","Image","ProductName","FactoryID","Description","Compound","Price") VALUES (8,1,3,'IMG_W08.png','Плащ «Мелкий дождь»',5,'Серо-голубой плащ с капюшоном и проклеенными швами на плечах.','Верх: нейлон 100% с полиуретановым покрытием. Подкладка: полиэстер 100%.',8990);
INSERT INTO "Products" ("id","CategoryID","UndCategoryID","Image","ProductName","FactoryID","Description","Compound","Price") VALUES (9,1,4,'IMG_W09.png','Парка «Сосновый бор»',1,'Тёмно-зелёная утеплённая парка с кулиской на талии и клапанами карманов.','Верх: хлопок 65%, полиэстер 35%. Подкладка и утеплитель: полиэстер 100%.',12990);
INSERT INTO "Products" ("id","CategoryID","UndCategoryID","Image","ProductName","FactoryID","Description","Compound","Price") VALUES (10,1,4,'IMG_W10.png','Парка «Дальний склон»',2,'Удлинённая парка лилового цвета с ветрозащитной планкой и трикотажными манжетами.','Верх: хлопок 65%, полиэстер 35%. Подкладка и утеплитель: полиэстер 100%.',13990);
INSERT INTO "Products" ("id","CategoryID","UndCategoryID","Image","ProductName","FactoryID","Description","Compound","Price") VALUES (11,1,5,'IMG_W11.png','Куртка «Первый иней»',3,'Светло-серая стёганая куртка с воротником-стойкой и тонким утеплителем.','Верх: полиэстер 100%. Подкладка: нейлон 100%. Утеплитель: полиэстер 100%.',7990);
INSERT INTO "Products" ("id","CategoryID","UndCategoryID","Image","ProductName","FactoryID","Description","Compound","Price") VALUES (12,1,5,'IMG_W12.png','Куртка «Переулок»',4,'Индиговая куртка из плотного хлопка с накладными нагрудными карманами.','Верх: хлопок 98%, эластан 2%. Подкладка: полиэстер 100%.',7490);
INSERT INTO "Products" ("id","CategoryID","UndCategoryID","Image","ProductName","FactoryID","Description","Compound","Price") VALUES (13,1,5,NULL,'Куртка «Белая чайка»',5,'Молочная лёгкая куртка с резинкой по низу и карманами на молнии.','Верх: полиэстер 100%. Подкладка: полиэстер 100%.',6490);
INSERT INTO "Products" ("id","CategoryID","UndCategoryID","Image","ProductName","FactoryID","Description","Compound","Price") VALUES (14,2,1,'IMG_M01.png','Пуховик «Полярная станция»',1,'Чёрный удлинённый пуховик с регулируемым капюшоном и крупными карманами.','Верх и подкладка: полиэстер 100%. Наполнитель: пух 80%, перо 20%.',18990);
INSERT INTO "Products" ("id","CategoryID","UndCategoryID","Image","ProductName","FactoryID","Description","Compound","Price") VALUES (15,2,1,'IMG_M02.png','Пуховик «Тёмный лёд»',2,'Тёмно-синий пуховик прямого кроя с высоким воротником и эластичными манжетами.','Верх и подкладка: полиэстер 100%. Наполнитель: пух 80%, перо 20%.',16490);
INSERT INTO "Products" ("id","CategoryID","UndCategoryID","Image","ProductName","FactoryID","Description","Compound","Price") VALUES (16,2,2,'IMG_M03.png','Пальто «Старый мост»',4,'Графитовое однобортное пальто с отложным воротником и шлицей сзади.','Верх: шерсть 70%, полиэстер 30%. Подкладка: вискоза 55%, полиэстер 45%.',16990);
INSERT INTO "Products" ("id","CategoryID","UndCategoryID","Image","ProductName","FactoryID","Description","Compound","Price") VALUES (17,2,2,'IMG_M04.png','Пальто «Охра»',3,'Короткое двубортное пальто тёплого коричневого цвета с широкими лацканами.','Верх: шерсть 70%, полиэстер 30%. Подкладка: вискоза 55%, полиэстер 45%.',15490);
INSERT INTO "Products" ("id","CategoryID","UndCategoryID","Image","ProductName","FactoryID","Description","Compound","Price") VALUES (18,1,2,'IMG_W05.png','Пальто «Синий туман»',5,'Пальто василькового цвета прямого кроя с потайной застёжкой.','Верх: шерсть 70%, полиэстер 30%. Подкладка: вискоза 55%, полиэстер 45%.',14990);
INSERT INTO "Products" ("id","CategoryID","UndCategoryID","Image","ProductName","FactoryID","Description","Compound","Price") VALUES (19,2,4,'IMG_M05.png','Парка «Таёжный тракт»',1,'Оливковая зимняя парка с регулируемой талией и четырьмя карманами.','Верх: хлопок 65%, полиэстер 35%. Подкладка и утеплитель: полиэстер 100%.',14990);
INSERT INTO "Products" ("id","CategoryID","UndCategoryID","Image","ProductName","FactoryID","Description","Compound","Price") VALUES (20,2,4,'IMG_M06.png','Парка «Дальний рейс»',2,'Тёмно-серая утеплённая парка с удлинённой спинкой и съёмным капюшоном.','Верх: хлопок 65%, полиэстер 35%. Подкладка и утеплитель: полиэстер 100%.',14490);
INSERT INTO "Products" ("id","CategoryID","UndCategoryID","Image","ProductName","FactoryID","Description","Compound","Price") VALUES (21,2,3,'IMG_M07.png','Плащ «Городской дождь»',5,'Тёмно-синий плащ до колена с закрытой молнией и глубоким капюшоном.','Верх: нейлон 100% с полиуретановым покрытием. Подкладка: полиэстер 100%.',9990);
INSERT INTO "Products" ("id","CategoryID","UndCategoryID","Image","ProductName","FactoryID","Description","Compound","Price") VALUES (22,2,5,'IMG_M08.png','Куртка «Гавань»',4,'Коричневая хлопковая куртка с отложным воротником и внутренним карманом.','Верх: хлопок 98%, эластан 2%. Подкладка: полиэстер 100%.',8290);
INSERT INTO "Products" ("id","CategoryID","UndCategoryID","Image","ProductName","FactoryID","Description","Compound","Price") VALUES (23,2,5,'IMG_M09.png','Куртка «Встречный ветер»',2,'Графитовая лёгкая куртка на молнии со стойкой и регулировкой низа.','Верх: полиэстер 100%. Подкладка: полиэстер 100%.',6990);
INSERT INTO "Products" ("id","CategoryID","UndCategoryID","Image","ProductName","FactoryID","Description","Compound","Price") VALUES (24,3,1,'IMG_K01.png','Пуховик «Снежный фонарь»',6,'Жёлтый пуховик со съёмным капюшоном и светоотражателями на рукавах.','Верх и подкладка: полиэстер 100%. Наполнитель: пух 80%, перо 20%.',8490);
INSERT INTO "Products" ("id","CategoryID","UndCategoryID","Image","ProductName","FactoryID","Description","Compound","Price") VALUES (25,3,1,'IMG_K02.png','Пуховик «Черничный лёд»',1,'Фиолетовый удлинённый пуховик с трикотажными манжетами и высоким воротником.','Верх и подкладка: полиэстер 100%. Наполнитель: пух 80%, перо 20%.',8990);
INSERT INTO "Products" ("id","CategoryID","UndCategoryID","Image","ProductName","FactoryID","Description","Compound","Price") VALUES (26,3,4,'IMG_K03.png','Парка «Лесная тропа»',6,'Зелёная утеплённая парка с кулиской и карманами на кнопках.','Верх: хлопок 65%, полиэстер 35%. Подкладка и утеплитель: полиэстер 100%.',7290);
INSERT INTO "Products" ("id","CategoryID","UndCategoryID","Image","ProductName","FactoryID","Description","Compound","Price") VALUES (27,3,4,'IMG_K04.png','Парка «Красный клён»',3,'Бордовая парка с капюшоном и светоотражающей полосой на спинке.','Верх: хлопок 65%, полиэстер 35%. Подкладка и утеплитель: полиэстер 100%.',7690);
INSERT INTO "Products" ("id","CategoryID","UndCategoryID","Image","ProductName","FactoryID","Description","Compound","Price") VALUES (28,3,3,'IMG_K05.png','Дождевик «Лужи»',6,'Ярко-синий непромокаемый плащ с капюшоном, кнопками и клапаном на спинке.','Верх: нейлон 100% с полиуретановым покрытием. Подкладка: полиэстер 100%.',3990);
INSERT INTO "Products" ("id","CategoryID","UndCategoryID","Image","ProductName","FactoryID","Description","Compound","Price") VALUES (29,3,3,'IMG_K06.png','Дождевик «Капля»',5,'Мятный непромокаемый плащ с удлинённой спинкой и карманами под клапанами.','Верх: нейлон 100% с полиуретановым покрытием. Подкладка: полиэстер 100%.',4290);
INSERT INTO "Products" ("id","CategoryID","UndCategoryID","Image","ProductName","FactoryID","Description","Compound","Price") VALUES (30,3,5,'IMG_K07.png','Куртка «Бумажный змей»',6,'Лёгкая двухцветная куртка с бирюзовым верхом, серым низом и капюшоном.','Верх: полиэстер 100%. Подкладка: полиэстер 100%.',4590);
INSERT INTO "Products" ("id","CategoryID","UndCategoryID","Image","ProductName","FactoryID","Description","Compound","Price") VALUES (31,3,5,'IMG_K08.png','Куртка «Рыжий ёж»',3,'Оранжевая стёганая куртка с тонким утеплителем и молнией до подбородка.','Верх: полиэстер 100%. Подкладка: нейлон 100%. Утеплитель: полиэстер 100%.',5590);
INSERT INTO "Products" ("id","CategoryID","UndCategoryID","Image","ProductName","FactoryID","Description","Compound","Price") VALUES (32,3,5,NULL,'Куртка «Синяя птица»',5,'Лёгкая куртка небесно-голубого цвета с эластичными манжетами.','Верх: полиэстер 100%. Подкладка: полиэстер 100%.',4890);
INSERT INTO "Sizes" ("ID","Size") VALUES (1,40);
INSERT INTO "Sizes" ("ID","Size") VALUES (2,42);
INSERT INTO "Sizes" ("ID","Size") VALUES (3,44);
INSERT INTO "Sizes" ("ID","Size") VALUES (4,46);
INSERT INTO "Sizes" ("ID","Size") VALUES (5,48);
INSERT INTO "Sizes" ("ID","Size") VALUES (6,50);
INSERT INTO "Sizes" ("ID","Size") VALUES (7,52);
INSERT INTO "Sizes" ("ID","Size") VALUES (8,54);
INSERT INTO "Sizes" ("ID","Size") VALUES (9,56);
INSERT INTO "Sizes" ("ID","Size") VALUES (10,58);
INSERT INTO "Sizes" ("ID","Size") VALUES (11,60);
INSERT INTO "Sizes" ("ID","Size") VALUES (12,98);
INSERT INTO "Sizes" ("ID","Size") VALUES (13,104);
INSERT INTO "Sizes" ("ID","Size") VALUES (14,110);
INSERT INTO "Sizes" ("ID","Size") VALUES (15,116);
INSERT INTO "Sizes" ("ID","Size") VALUES (16,122);
INSERT INTO "Sizes" ("ID","Size") VALUES (17,128);
INSERT INTO "Sizes" ("ID","Size") VALUES (18,134);
INSERT INTO "Sizes" ("ID","Size") VALUES (19,140);
INSERT INTO "Sizes" ("ID","Size") VALUES (20,146);
INSERT INTO "Sizes" ("ID","Size") VALUES (21,152);
INSERT INTO "Sizes" ("ID","Size") VALUES (22,158);
INSERT INTO "Sizes" ("ID","Size") VALUES (23,164);
INSERT INTO "Sizes" ("ID","Size") VALUES (24,52);
INSERT INTO "Sizes" ("ID","Size") VALUES (25,46);
INSERT INTO "Sizes" ("ID","Size") VALUES (26,62);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (1,'Пуховик «Зимний сад»',1,2,5);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (2,'Пуховик «Зимний сад»',1,3,8);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (3,'Пуховик «Зимний сад»',1,4,7);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (4,'Пуховик «Зимний сад»',1,5,3);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (5,'Пуховик «Тихий снег»',2,3,0);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (6,'Пуховик "Тихий снег"',2,4,1);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (7,'Пуховик «Тихий снег»',2,5,2);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (8,'Пуховик «Морошка»',3,1,1);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (9,'Пуховик «Морошка»',3,2,2);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (10,'Пуховик «Морошка»',3,3,1);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (11,'Пальто «Старая набережная»',4,2,2);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (12,'Пальто «Старая набережная»',4,3,3);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (13,'Пальто «Старая набережная»',4,4,0);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (14,'Пальто «Синий туман»',5,3,1);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (15,'Пальто «Синий туман»',5,4,2);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (16,'Пальто «Синий туман»',5,5,3);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (17,'Пальто «Каштан»',3,4,0);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (18,'Пальто «Каштан»',3,5,0);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (19,'Тренч «Апрельский ветер»',4,3,0);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (20,'Тренч «Апрельский ветер»',4,4,1);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (21,'Плащ «Мелкий дождь»',5,4,2);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (22,'Плащ «Мелкий дождь»',5,5,0);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (23,'Парка «Сосновый бор»',1,3,6);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (24,'Парка «Сосновый бор»',1,4,9);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (25,'Парка «Сосновый бор»',1,5,4);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (26,'Парка «Сосновый бор»',1,6,3);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (27,'Парка «Дальний склон»',2,4,3);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (28,'Парка «Дальний склон»',2,5,6);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (29,'Парка «Дальний склон»',2,6,4);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (30,'Куртка «Первый иней»',3,2,6);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (31,'Куртка «Первый иней»',3,3,12);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (32,'Куртка «Первый иней»',3,4,8);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (33,'Куртка «Переулок»',4,3,7);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (34,'Куртка «Переулок»',4,4,8);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (35,'Куртка «Переулок»',4,5,5);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (36,'Куртка «Белая чайка»',5,2,4);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (37,'Куртка «Белая чайка»',5,3,6);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (38,'Куртка «Белая чайка»',5,4,3);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (39,'Пуховик «Полярная станция»',1,6,4);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (40,'Пуховик «Полярная станция»',1,7,7);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (41,'Пуховик «Полярная станция»',1,8,6);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (42,'Пуховик «Полярная станция»',1,9,2);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (43,'Пуховик «Тёмный лёд»',2,5,0);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (44,'Пуховик «Тёмный лёд»',2,6,2);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (45,'Пуховик «Тёмный лёд»',2,7,1);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (46,'Пальто «Старый мост»',4,5,3);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (47,'Пальто «Старый мост»',4,6,4);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (48,'Парка «Старый кордон»',1,7,1);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (49,'Пальто «Старый мост»',4,7,2);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (50,'Пальто «Охра»',3,6,2);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (51,'Пальто «Охра»',3,7,1);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (52,'Пальто «Охра»',3,8,2);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (53,'Парка «Таёжный тракт»',1,6,7);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (54,'Парка «Таёжный тракт»',1,7,9);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (55,'Парка «Таёжный тракт»',1,8,6);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (56,'Парка «Дальний рейс»',2,9,5);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (57,'Парка «Дальний рейс»',2,10,8);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (58,'Парка «Дальний рейс»',2,11,4);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (59,'Плащ «Городской дождь»',5,5,0);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (60,'Плащ «Городской дождь»',5,6,4);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (61,'Куртка «Гавань»',4,4,2);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (62,'Куртка «Гавань»',4,5,4);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (63,'Куртка «Гавань»',4,6,7);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (64,'Куртка «Встречный ветер»',2,5,6);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (65,'Парка «Дальний рейс»',2,26,2);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (66,'Куртка «Встречный ветер»',2,6,10);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (67,'Куртка «Встречный ветер»',2,7,4);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (68,'Пуховик «Снежный фонарь»',6,13,4);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (69,'Пуховик «Снежный фонарь»',6,14,7);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (70,'Пуховик «Снежный фонарь»',6,15,9);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (71,'Пуховик «Снежный фонарь»',6,16,6);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (72,'Пуховик «Черничный лёд»',1,16,1);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (73,'Пуховик «Черничный лёд»',1,17,1);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (74,'Пуховик «Черничный лёд»',1,18,0);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (75,'Парка «Лесная тропа»',6,14,5);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (76,'Парка «Лесная тропа»',6,15,7);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (77,'Парка «Лесная тропа»',6,16,3);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (78,'Парка «Красный клён»',3,18,1);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (79,'Парка «Красный клён»',3,19,2);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (80,'Дождевик «Лужи»',6,12,4);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (81,'Дождевик «Лужи»',6,13,6);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (82,'Дождевик «Лужи»',6,14,8);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (83,'Дождевик «Капля»',5,17,5);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (84,'Дождевик «Капля»',5,18,9);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (85,'Дождевик «Капля»',5,19,6);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (86,'Куртка «Бумажный змей»',6,15,5);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (87,'Куртка «Бумажный змей»',6,16,9);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (88,'Куртка «Бумажный змей»',6,17,7);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (89,'Куртка «Рыжий ёж»',3,20,3);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (90,'Куртка «Рыжий ёж»',3,21,8);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (91,'Куртка «Рыжий ёж»',3,22,5);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (92,'Куртка «Синяя птица»',5,21,0);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (93,'Куртка «Синяя птица»',5,22,1);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (94,'Куртка «Синяя птица»',5,23,2);
INSERT INTO "StockItems" ("ID","ProductName","FactoryID","SizeID","AmountInStock") VALUES (95,'Парка «Лесная тропа»',6,15,7);
INSERT INTO "UndCategorys" ("ID","UndCategoryName") VALUES (1,'Пуховики');
INSERT INTO "UndCategorys" ("ID","UndCategoryName") VALUES (2,'Пальто');
INSERT INTO "UndCategorys" ("ID","UndCategoryName") VALUES (3,'Плащи');
INSERT INTO "UndCategorys" ("ID","UndCategoryName") VALUES (4,'Парки');
INSERT INTO "UndCategorys" ("ID","UndCategoryName") VALUES (5,'Куртки');
COMMIT;
