-- Restaurant sample database (DuckDB)

DROP TABLE IF EXISTS CustomersEvents;
DROP TABLE IF EXISTS CustomersDishes;
DROP TABLE IF EXISTS Reservations;
DROP TABLE IF EXISTS OrdersDishes;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS EventsLocations;
DROP TABLE IF EXISTS Events;
DROP TABLE IF EXISTS Dishes;
DROP TABLE IF EXISTS Customers;
DROP SEQUENCE IF EXISTS CustomersEvents_seq;
DROP SEQUENCE IF EXISTS CustomersDishes_seq;
DROP SEQUENCE IF EXISTS Reservations_seq;
DROP SEQUENCE IF EXISTS OrdersDishes_seq;
DROP SEQUENCE IF EXISTS Orders_seq;
DROP SEQUENCE IF EXISTS EventsLocations_seq;
DROP SEQUENCE IF EXISTS Events_seq;
DROP SEQUENCE IF EXISTS Dishes_seq;
DROP SEQUENCE IF EXISTS Customers_seq;

CREATE SEQUENCE Customers_seq START 101;
CREATE TABLE Customers (
    CustomerID INTEGER PRIMARY KEY DEFAULT nextval('Customers_seq'),
    FirstName VARCHAR(200) NOT NULL DEFAULT '',
    LastName VARCHAR(200) NOT NULL DEFAULT '',
    Email VARCHAR(200) NULL,
    Address VARCHAR(200) NULL,
    City VARCHAR(200) NULL,
    State CHAR(2) NULL,
    Phone VARCHAR(20) NOT NULL DEFAULT '',
    Birthday DATE NULL,
    FavoriteDish INT NULL
);

CREATE SEQUENCE Dishes_seq START 23;
CREATE TABLE Dishes (
    DishID INTEGER PRIMARY KEY DEFAULT nextval('Dishes_seq'),
    Name VARCHAR(200) NULL,
    Description VARCHAR(500) NULL,
    Price DECIMAL(5,2) NULL
);

CREATE SEQUENCE Events_seq START 16;
CREATE TABLE Events (
    EventID INTEGER PRIMARY KEY DEFAULT nextval('Events_seq'),
    Name VARCHAR(200) NULL,
    Description VARCHAR(500) NULL,
    Date TIMESTAMP NULL,
    Location VARCHAR(200) DEFAULT ''
);

CREATE SEQUENCE EventsLocations_seq START 6;
CREATE TABLE EventsLocations (
    id INTEGER PRIMARY KEY DEFAULT nextval('EventsLocations_seq'),
    EventName VARCHAR(200) NULL,
    Location VARCHAR(200) NULL
);

CREATE SEQUENCE Orders_seq START 11;
CREATE TABLE Orders (
    OrderID INTEGER PRIMARY KEY DEFAULT nextval('Orders_seq'),
    CustomerID INT NULL,
    OrderDate TIMESTAMP NULL
);

CREATE SEQUENCE OrdersDishes_seq START 21;
CREATE TABLE OrdersDishes (
    OrdersDishesID INTEGER PRIMARY KEY DEFAULT nextval('OrdersDishes_seq'),
    OrderID INT NULL,
    DishID INT NULL
);

CREATE SEQUENCE Reservations_seq START 14;
CREATE TABLE Reservations (
    ReservationID INTEGER PRIMARY KEY DEFAULT nextval('Reservations_seq'),
    CustomerID INT NULL,
    Date TIMESTAMP NULL,
    PartySize INT NULL
);

CREATE SEQUENCE CustomersDishes_seq START 9;
CREATE TABLE CustomersDishes (
    CustomersDishesID INTEGER PRIMARY KEY DEFAULT nextval('CustomersDishes_seq'),
    CustomerID INT NULL,
    DishID INT NULL
);

CREATE SEQUENCE CustomersEvents_seq START 11;
CREATE TABLE CustomersEvents (
    CustomersEventsID INTEGER PRIMARY KEY DEFAULT nextval('CustomersEvents_seq'),
    CustomerID INT NULL,
    EventID INT NULL
);

INSERT INTO Customers (CustomerID, FirstName, LastName, Email, Address, City, State, Phone, Birthday, FavoriteDish) VALUES
    (1,'Maggi','Domney','mdomney0@wisdompets.com','53177 Fieldstone Pass','San Bernardino','CA','760-702-5469','1945-10-11',15),
    (2,'Javier','Dawks','jdawks1@red30design.com','25629 Brown Trail','Hartford','CT','860-906-1459','1960-11-21',13),
    (3,'Aleen','Fasey','afasey2@kinetecoinc.com','41967 Mockingbird Court','Boca Raton','FL','561-410-2222','1907-08-10',3),
    (4,'Taylor','Jenkins','tjenkins@rouxacademy.org','968 Bartillon Park','Fort Lauderdale','FL','954-294-7424','1968-05-02',8),
    (5,'Imogen','Kabsch','ikabsch@landonhotel.com','222 Hudson Point','Anderson','SC','864-326-7456','1926-08-27',17),
    (6,'Dunc','Winny','dwinny5@kinetecoinc.com','6 Derek Avenue','Columbus','GA','706-389-4923','1926-07-19',11),
    (7,'Cammi','Kynett','ckynett6@orangevalleycaa.org','237 Homewood Hill','Washington','DC','202-798-6252','1934-03-06',5),
    (8,'Steffie','Kleis','skleis7@wisdompets.com','360 Little Fleur Park','Evansville','IN','812-301-6915','1964-12-27',8),
    (9,'Carilyn','Calver','ccalver8@samoca.org','3664 Emmet Circle','Dulles','VA','571-718-5931','1967-12-17',12),
    (10,'Barbara-anne','Sweet','bsweet9@samoca.org','257 Mallory Drive','San Antonio','TX','210-776-2859','1918-04-01',5),
    (11,'Faina','Nelles','fnellesa@red30design.com','1143 Nevada Plaza','Reading','PA','484-145-8882','1974-03-06',10),
    (12,'Orton','Stavers','ostaversb@orangevalleycaa.org','5 Pankratz Junction','Vienna','VA','571-414-2322','1917-07-20',22),
    (13,'Jobina','McKern','jmckernc@rouxacademy.org','28 Dovetail Circle','San Mateo','CA','805-540-9168','1930-01-19',9),
    (14,'Paco','Yarranton','pyarrantond@rouxacademy.org','1 Lighthouse Bay Hill','Columbus','OH','614-173-1770','1984-05-08',2),
    (15,'Chance','Todeo','ctodeoe@wisdompets.com','2 Debra Trail','Dallas','TX','214-351-1058','1931-08-13',16),
    (16,'Carla','Swinfen','cswinfenf@kinetecoinc.com','949 Northview Junction','South Bend','IN','574-883-7972','1996-05-24',10),
    (17,'Lani','Over','loverg@wisdompets.com','8 Roxbury Point','Colorado Springs','CO','719-792-4724','1945-08-02',20),
    (18,'Anthe','Dinjes','adinjesh@samoca.org','4 American Road','Washington','DC','202-164-5786','1910-12-29',3),
    (19,'Amby','Harber','aharberi@hplussport.com','2985 Pearson Circle','Durham','NC','919-557-3321','1932-06-21',9),
    (20,'Jacinta','Vallis','jvallisj@kinetecoinc.com','9 Anzinger Lane','Bakersfield','CA','661-103-5365','2001-12-10',10),
    (21,'Henri','Pughe','hpughek@orangevalleycaa.org','53 Blue Bill Park Point','Manassas','VA','434-339-5926','1962-01-12',22),
    (22,'Cassandre','Wragg','cwraggl@landonhotel.com','92285 Cascade Center','Washington','DC','703-646-1738','1967-05-01',20),
    (23,'Amory','Bunyard','abunyardm@samoca.org','9951 Buena Vista Point','Topeka','KS','785-691-3913','1926-01-15',14),
    (24,'Charles','Scranton','cscranton@wisdompets.com','9 Valley Edge Road','New York City','NY','212-198-3815','1918-02-01',14),
    (25,'Paulie','Kinvig','pkinvigo@hplussport.com','564 Ryan Park','Philadelphia','PA','215-647-3796','1965-08-12',10),
    (26,'Taylor','Jenkins','tjenkins@redt30design.com','27170 6th Center','Washington','DC','202-765-8011','1929-05-05',12),
    (27,'Yves','Dell''Abbate','ydellabbateq@rouxacademy.org','68966 High Crossing Junction','Richmond','VA','804-689-9010','1909-12-23',8),
    (28,'Culley','Cawood','ccawoodr@samoca.org','536 Darwin Trail','Washington','DC','202-959-7069','1940-03-05',12),
    (29,'Herby','Aspinal','haspinals@red30design.com','7 Maple Center','Sacramento','CA','916-942-8188','1941-03-28',2),
    (30,'Emlyn','Attwool','eattwoolt@hplussport.com','289 Westridge Pass','Des Moines','IA','515-478-3690','1983-08-12',4),
    (31,'Osgood','Saunter','osaunteru@red30design.com','9686 Havey Crossing','Oklahoma City','OK','405-620-8345','1961-12-18',14),
    (32,'Demetri','Iacobacci','diacobacciv@landonhotel.com','1727 Vermont Point','Newark','DE','302-843-4915','1955-05-05',5),
    (33,'Eloisa','Forster','eforsterw@wisdompets.com','45084 Butterfield Point','Kalamazoo','MI','269-400-8205','1935-06-22',10),
    (34,'Carlin','Casterou','ccasteroux@landonhotel.com','17 Cordelia Trail','El Paso','TX','915-815-0411','1947-06-10',4),
    (35,'Luciano','Winton','lwintony@hplussport.com','386 Fairview Lane','Greensboro','NC','336-968-8032','1958-04-16',4),
    (36,'Allyson','Jira','ajiraz@wisdompets.com','51474 Northridge Pass','Syracuse','NY','315-720-5302','2003-01-23',20),
    (37,'Jillane','Livingstone','jlivingstone10@wisdompets.com','4 Arizona Hill','Fairfax','VA','571-135-9052','1935-09-30',1),
    (38,'Christyna','McGilroy','cmcgilroy11@landonhotel.com','47989 East Court','Washington','DC','202-132-1057','1981-08-01',18),
    (39,'Oralla','Dayer','odayer12@samoca.org','478 Sommers Pass','Sacramento','CA','916-274-8584','1984-05-27',2),
    (40,'Angelique','Farnham','afarnham13@wisdompets.com','564 Ohio Crossing','Fort Smith','AR','479-118-1613','1936-06-02',20),
    (41,'Lowrance','Gratton','lgratton14@hplussport.com','675 Warner Street','New York City','NY','212-562-3242','1953-10-13',15),
    (42,'Cleo','Goldwater','cgoldwater15@landonhotel.com','9831 Evergreen Way','Tyler','TX','903-791-7266','1966-09-14',14),
    (43,'Menard','Pitone','mpitone16@red30design.com','8 Petterle Road','Boston','MA','318-237-8464','1955-01-06',3),
    (44,'Davy','Neely','dneely17@hplussport.com','1 Shelley Road','Orlando','FL','407-752-8159','1949-10-31',1),
    (45,'Zechariah','Deniske','zdeniske18@kinetecoinc.com','78 Hayes Lane','Gadsden','AL','256-909-6656','1985-07-17',21),
    (46,'Serge','Pethrick','spethrick19@rouxacademy.org','65 Sunbrook Crossing','New Castle','PA','724-424-9472','1972-12-31',1),
    (47,'Lydie','Awmack','lawmack1a@samoca.org','454 Prairie Rose Street','Springfield','VA','571-709-9837','1971-03-31',8),
    (48,'Clementia','Furminger','cfurminger1b@kinetecoinc.com','78 Longview Avenue','El Paso','TX','915-622-4479','1973-03-17',4),
    (49,'Cathryn','Beau','cbeau1c@wisdompets.com','8860 Lien Road','Reno','NV','775-437-9114','1993-09-02',8),
    (50,'Jack','Vaan','jvaan1d@wisdompets.com','75 Gateway Circle','Boise','ID','208-648-3163','1956-07-25',15),
    (51,'Romeo','Annett','rannett1e@samoca.org','9229 Harbort Point','New York City','NY','212-548-7727','1944-11-20',8),
    (52,'Arlen','O''Fihillie','aofihillie1f@wisdompets.com','20 Bartelt Circle','El Paso','TX','915-295-2257','1913-08-30',12),
    (53,'Perceval','Redpath','predpath1g@rouxacademy.org','98 Messerschmidt Court','Hyattsville','MD','301-713-2688','1962-12-03',1),
    (54,'Ive','Iles','iiles1h@samoca.org','75922 Fieldstone Terrace','San Francisco','CA','415-544-7619','1979-10-13',22),
    (55,'Robbert','Walkowski','rwalkowski1i@kinetecoinc.com','43 Fair Oaks Crossing','Los Angeles','CA','626-967-1974','2003-03-19',8),
    (56,'Hagen','Itzhayek','hitzhayek1j@landonhotel.com','32205 Drewry Plaza','San Francisco','CA','415-340-3585','1939-10-10',6),
    (57,'Kahaleel','Keaton','kkeaton1k@kinetecoinc.com','88256 Roxbury Pass','Long Beach','CA','562-637-8856','1996-08-25',2),
    (58,'Purcell','Llop','pllop1l@hplussport.com','8630 Loeprich Plaza','Clearwater','FL','727-959-7623','1957-05-15',3),
    (59,'Cornelia','Koppe','ckoppe1m@landonhotel.com','30278 Little Fleur Terrace','Vero Beach','FL','772-132-3079','1979-09-30',8),
    (60,'Olympia','Sansun','osansun1n@wisdompets.com','76 Ruskin Street','Brooklyn','NY','212-188-0416','2002-01-16',14),
    (61,'Rubia','Fitzsymon','rfitzsymon1o@red30design.com','79 Rieder Avenue','Tampa','FL','813-121-0276','1989-08-30',8),
    (62,'Tybie','Balme','tbalme1p@orangevalleycaa.org','17 Pine View Court','Johnson City','TN','423-364-2730','1914-01-21',5),
    (63,'Forest','Dubock','fdubock1q@red30design.com','3418 Maryland Circle','Tulsa','OK','918-881-4322','1998-10-05',4),
    (64,'Norby','Sleight','nsleight1r@kinetecoinc.com','16198 Welch Place','Oklahoma City','OK','405-786-8722','1962-11-13',7),
    (65,'Hayyim','Rossander','hrossander1s@wisdompets.com','5 American Ash Court','Long Beach','CA','323-318-8768','1921-11-08',22),
    (66,'Gilbert','Dupoy','gdupoy1t@rouxacademy.org','90863 Hermina Center','Toledo','OH','419-487-3597','2004-09-27',21),
    (67,'Whitney','Lamberts','wlamberts1u@red30design.com','23 Fairview Lane','San Diego','CA','858-417-9425','2003-06-15',14),
    (68,'Anastasie','Ferguson','aferguson1v@landonhotel.com','28138 Kenwood Park','Salt Lake City','UT','801-920-5569','1937-10-12',1),
    (69,'Alaster','Ruggles','aruggles1w@red30design.com','661 Grover Center','Saint Paul','MN','651-761-7780','1997-06-25',15),
    (70,'Loretta','Hundey','lhundey1x@kinetecoinc.com','6939 Elka Place','Los Angeles','CA','310-730-8619','1952-08-14',18),
    (71,'Winnah','D''Elia','wdelia1y@red30design.com','489 Almo Drive','Whittier','CA','626-579-3814','1972-06-07',10),
    (72,'Trip','Pond','tpond1z@wisdompets.com','653 Manley Alley','San Jose','CA','408-716-4969','1961-08-15',19),
    (73,'Merle','Sukbhans','msukbhans20@orangevalleycaa.org','574 Cherokee Terrace','Grand Rapids','MI','616-189-2213','1945-10-16',13),
    (74,'Giraldo','Algar','galgar21@kinetecoinc.com','17 Knutson Drive','Rochester','NY','585-956-6225','1908-09-14',1),
    (75,'Bevvy','Harrowsmith','bharrowsmith22@red30design.com','33 Crescent Oaks Lane','San Antonio','TX','210-572-0107','1961-09-24',6),
    (76,'Dyanna','Fulger','dfulger23@red30design.com','15859 Kings Pass','Roanoke','VA','540-320-0153','1933-12-06',16),
    (77,'Viola','McLarnon','vmclarnon24@orangevalleycaa.org','16 Hanover Street','Charlotte','NC','704-789-2133','1940-04-20',13),
    (78,'Dorella','Linbohm','dlinbohm25@rouxacademy.org','531 Mccormick Street','Stamford','CT','203-835-7673','1942-05-29',4),
    (79,'Winslow','Klass','wklass26@kinetecoinc.com','7 Green Road','Shreveport','LA','318-130-3322','1979-04-12',21),
    (80,'Francisca','Cranmor','fcranmor27@wisdompets.com','2161 Holy Cross Terrace','Norfolk','VA','757-141-3735','1965-02-24',5),
    (81,'Gustave','Alphonso','galphonso28@wisdompets.com','4855 Messerschmidt Crossing','Las Vegas','NV','702-709-0059','1944-03-24',8),
    (82,'Jacquette','Spillard','jspillard29@red30design.com','168 Clemons Avenue','Tacoma','WA','253-406-0669','1996-03-04',7),
    (83,'Caril','Matejic','cmatejic2a@orangevalleycaa.org','7 Texas Hill','Grand Rapids','MI','616-748-1299','1925-06-17',15),
    (84,'Sianna','Drewell','sdrewell2b@kinetecoinc.com','62198 Bultman Park','Milwaukee','WI','414-182-9923','1924-10-19',21),
    (85,'Sonnie','Matticci','smatticci2c@rouxacademy.org','2 Roxbury Avenue','Simi Valley','CA','805-544-5902','2003-05-09',5),
    (86,'Brandais','Jeannaud','bjeannaud2d@hplussport.com','19539 Melvin Place','Oklahoma City','OK','405-272-0078','1994-04-18',8),
    (87,'Junie','MacRury','jmacrury2e@wisdompets.com','2958 Maple Wood Road','Lake Charles','LA','337-515-7385','1970-12-25',11),
    (88,'Gus','Holyland','gholyland2f@red30design.com','62 8th Pass','Seattle','WA','425-916-5021','1973-08-02',8),
    (89,'Ab','Jurn','ajurn2g@samoca.org','11398 Norway Maple Place','Oakland','CA','415-269-1567','2004-01-18',11),
    (90,'Elmo','Ockland','eockland2h@landonhotel.com','38494 Mitchell Park','Washington','DC','202-866-5269','1950-09-08',15),
    (91,'Iver','Palke','ipalke2i@rouxacademy.org','25182 Roxbury Avenue','Philadelphia','PA','215-247-9059','1989-08-04',15),
    (92,'Asher','Tapley','atapley2j@kinetecoinc.com','720 Saint Paul Plaza','Hialeah','FL','786-938-4977','1966-08-05',7),
    (93,'Joel','Baignard','jbaignard2k@orangevalleycaa.org','8 High Crossing Court','Amarillo','TX','806-995-6798','1944-01-26',13),
    (94,'Curr','Fittall','cfittall2l@orangevalleycaa.org','530 Mallory Pass','Green Bay','WI','920-248-2709','1917-08-20',18),
    (95,'Lelah','Seathwright','lseathwright2m@samoca.org','2649 Bellgrove Way','Houston','TX','713-248-4719','2006-07-07',8),
    (96,'Melantha','Scowcroft','mscowcroft2n@kinetecoinc.com','23879 Reindahl Center','New York City','NY','212-694-0087','1907-04-12',18),
    (97,'Herb','McParland','hmcparland2o@rouxacademy.org','39 Algoma Park','Chicago','IL','630-950-3309','1923-12-25',14),
    (98,'Clem','Durdy','cdurdy2p@hplussport.com','594 Bonner Point','Des Moines','IA','515-680-5018','1995-03-10',16),
    (99,'Kala','Simonian','ksimonian2q@landonhotel.com','95 Waywood Street','Huntington','WV','304-681-5208','1954-11-30',5),
    (100,'Blythe','Leggan','bleggan2r@rouxacademy.org','1622 Golf Course Hill','Montgomery','AL','334-770-7364','2003-06-11',5);

INSERT INTO Dishes (DishID, Name, Description, Price) VALUES
    (1,'Parmesan Deviled Eggs','These delectable little bites are made with organic eggs, fresh Parmesan, and chopped pine nuts.',8.00),
    (2,'Artichokes with Garlic Aioli','Our artichokes are brushed with an olive oil and rosemary blend and then broiled to perfection. Served with a side of creamy garlic aioli.',9.00),
    (3,'French Onion Soup','Caramelized onions slow cooked in a savory broth, topped with sourdough and a provolone cheese blend. Served with sourdough bread.',7.00),
    (4,'Mini Cheeseburgers','These mini cheeseburgers are served on a fresh baked pretzel bun with lettuce, tomato, avocado, and your choice of cheese.',8.00),
    (5,'Panko Stuffed Mushrooms','Large mushroom caps are filled a savory cream cheese, bacon and panko breadcrumb stuffing, topped with cheddar cheese.',7.00),
    (6,'Garden Buffet','Choose from our fresh local, organically grown ingredients to make a custom salad.',9.99),
    (7,'House Salad','Our house salad is made with romaine lettuce and spinach, topped with tomatoes, cucumbers, red onions and carrots. Served with a dressing of your choice.',7.00),
    (8,'Chef''s Salad','The chef''s salad has cucumber, tomatoes, red onions, mushrooms, hard-boiled eggs, cheese, and hot grilled chicken on a bed of romaine lettuce. Served with croutons and your choice of dressing.',9.00),
    (9,'Quinoa Salmon Salad','Our quinoa salad is served with quinoa, tomatoes, cucumber, scallions, and smoked salmon. Served with your choice of dressing.',9.99),
    (10,'Classic Burger','Our classic burger is made with 100% pure angus beef, served with lettuce, tomatoes, onions, pickles, and cheese of your choice. Veggie burger available upon request. Served with French fries, fresh fruit, or a side salad.',9.99),
    (11,'Tomato Bruschetta Tortellini','This classic cheese tortellini is cooked in a sundried tomato sauce. Served with bruschetta topped with a tomato and basil marinara.',9.99),
    (12,'Handcrafted Pizza','Our thin crust pizzas are made fresh daily and topped with your choices of fresh meats, veggies, cheese, and sauce.  Price includes two toppings. Add $1 for each additional topping.',9.99),
    (13,'Barbecued Tofu Skewers','Our barbecued skewers include tofu, cherry tomatoes, bell peppers, and zucchini marinated in a ginger sesame sauce and charbroiled. Served with steamed rice.',9.99),
    (14,'Fiesta Family Platter','This platter is perfect for sharing! Enjoy our spicy buffalo wings, traditional nachos, and cheese quesadillas served with freshly made guacamole dip.',9.99),
    (15,'Creme Brulee','Elegantly crafted creamy vanilla custard with a caramelized crunchy layer on top. Served with seasonal fruit.',9.00),
    (16,'Cheesecake','Our New York Style Cheesecake is rich, smooth, and creamy. Available in various flavors, and with seasonal fruit toppings.',9.00),
    (17,'Chocolate Chip Brownie','A warm chocolate chip brownie served with chocolate or vanilla ice cream and rich chocolate sauce.',6.00),
    (18,'Apple Pie','Made with local granny smith apples to bring you the freshest classic apple pie available.',5.00),
    (19,'Mixed Berry Tart','Raspberries, blueberries, and strawberries on top of a creamy filling served in a crispy tart.',7.00),
    (20,'Tropical Blue Smoothie','This blueberry mint-based smoothie is refreshing and perfect for any celebration.',6.00),
    (21,'Pomegranate Iced Tea','Our unique blend of pomegranate juice, black Rooibos, and mint tea creates this light fusion of flavors.',4.00),
    (22,'Cafe Latte','Our house blend of espresso and foamed milk. Can be served with flavored syrups and over ice.  Non-dairy substitutions available upon request.',6.00);

INSERT INTO Events (EventID, Name, Description, Date, Location) VALUES
    (1,'Winter Wonderland','Join us to celebrate 2021 in a garden of organic splendor! This event will focus on seasonal treats made with health in mind!','2021-01-01 18:00:00','Landon Hotel'),
    (2,'Winter Wonderland','Join us to celebrate 2022 in a garden of organic splendor! This event will focus on seasonal treats made with health in mind!','2022-01-01 18:00:00','Landon Hotel'),
    (3,'Winter Wonderland','Join us to celebrate 2023 in a garden of organic splendor! This event will focus on seasonal treats made with health in mind!','2023-01-01 18:00:00','Landon Hotel'),
    (4,'Winter Wonderland','Join us to celebrate 2024 in a garden of organic splendor! This event will focus on seasonal treats made with health in mind!','2024-01-01 18:00:00','Landon Hotel'),
    (5,'Winter Wonderland','Join us to celebrate 2025 in a garden of organic splendor! This event will focus on seasonal treats made with health in mind!','2025-01-01 18:00:00','Landon Hotel'),
    (6,'Winter Wonderland','Join us to celebrate 2026 in a garden of organic splendor! This event will focus on seasonal treats made with health in mind!','2026-01-01 18:00:00','Landon Hotel'),
    (7,'Swing into Spring','Swing into Spring with your favorite springtime dishes! Fresh produce and delectable deserts will be featured during this vegan-friendly soiree!','2026-04-01 12:00:00','The Kale Grotto'),
    (8,'Summer''s Here','Join us by the pool at the Landon Hotel San Francisco to celebrate the arrival of the warm(er) season! You bring the sunscreen, we''ll bring the barbecued tofu!','2026-06-25 11:00:00','Rooftop Pool'),
    (9,'Eating Healthy at School','Apples and Peanut butter? Yes! Get the school year started off right with our healthy cooking class for kids. Schoolgoers will learn how to pack a balanced and healthy lunch that''s ...','2026-09-01 09:00:00','Teaching Kitchen'),
    (10,'Eating Healthy at School','Celery can be a great snack! Get the school year started off right with our healthy cooking class for kids. Schoolgoers will learn how to pack a balanced and healthy lunch that''s ...','2026-09-08 09:00:00','Teaching Kitchen'),
    (11,'Eating Healthy at School','Cheese and whole wheat crackers are an easy snack! Get the school year started off right with our healthy cooking class for kids. Schoolgoers will learn how to pack a balanced and healthy lunch that''s ...','2026-09-15 09:00:00','Teaching Kitchen'),
    (12,'Eating Healthy at School','Make your own guacamole with just a few ingredients! Get the school year started off right with our healthy cooking class for kids. Schoolgoers will learn how to pack a balanced and healthy lunch that''s ...','2026-09-22 09:00:00','Teaching Kitchen'),
    (13,'Eating Healthy at School','Raisins and nuts are an easy and healthy snack. Get the school year started off right with our healthy cooking class for kids. Schoolgoers will learn how to pack a balanced and healthy lunch that''s ...','2026-09-29 09:00:00','Teaching Kitchen'),
    (14,'Eating Healthy at School','Did someone say Durian? Get the school year started off right with our healthy cooking class for kids. Schoolgoers will learn how to pack a balanced and healthy lunch that''s ...','2026-10-06 09:00:00','Teaching Kitchen'),
    (15,'Fall Ball','Why should winter get all the fancy ballroom dancing? Join us this autumn for a black-tie affair amongst the (organic) pumpkins!','2026-10-31 17:00:00','Rick''s Organic Pumpkin Farm');

INSERT INTO EventsLocations (id, EventName, Location) VALUES
    (1,'Winter Wonderland','Landon Hotel'),
    (2,'Eating Healthy at School','Teaching Kitchen'),
    (3,'Swing into Spring','The Kale Grotto'),
    (4,'Summer''s Here','Rooftop Pool'),
    (5,'Fall Ball','Rick''s Organic Pumpkin Farm');

INSERT INTO Orders (OrderID, CustomerID, OrderDate) VALUES
    (1,17,'2026-02-01 17:32:00'),
    (2,17,'2026-02-02 16:52:00'),
    (3,2,'2026-02-02 16:53:00'),
    (4,45,'2026-02-02 16:58:00'),
    (5,86,'2026-02-03 12:04:00'),
    (6,39,'2026-02-04 14:31:00'),
    (7,71,'2026-03-15 11:31:00'),
    (8,17,'2026-03-15 16:22:00'),
    (9,51,'2026-03-15 18:29:00'),
    (10,66,'2026-03-15 19:25:00');

INSERT INTO OrdersDishes (OrdersDishesID, OrderID, DishID) VALUES
    (1,1,12),
    (2,2,5),
    (3,2,9),
    (4,3,7),
    (5,3,10),
    (6,3,16),
    (7,4,14),
    (8,5,9),
    (9,5,19),
    (10,6,20),
    (11,6,8),
    (12,7,11),
    (13,7,11),
    (14,7,3),
    (15,8,16),
    (16,9,18),
    (17,9,22),
    (18,10,21),
    (19,10,13),
    (20,10,13);

INSERT INTO Reservations (ReservationID, CustomerID, Date, PartySize) VALUES
    (1,17,'2026-02-05 14:00:00',3),
    (2,45,'2026-02-05 14:30:00',4),
    (3,51,'2026-02-06 20:00:00',2),
    (4,89,'2026-02-06 11:00:00',1),
    (5,44,'2026-02-07 13:30:00',5),
    (6,39,'2026-02-08 10:00:00',4),
    (7,86,'2026-02-08 15:15:00',3),
    (8,17,'2026-02-09 13:00:00',3),
    (9,39,'2026-02-09 10:00:00',5),
    (10,33,'2026-02-09 10:00:00',4),
    (11,78,'2026-02-06 14:30:00',3),
    (12,84,'2026-02-06 18:00:00',5),
    (13,9,'2026-02-06 15:00:00',4);

INSERT INTO CustomersDishes (CustomersDishesID, CustomerID, DishID) VALUES
    (1,7,3),
    (2,7,4),
    (3,7,21),
    (4,41,3),
    (5,41,8),
    (6,41,2),
    (7,35,8),
    (8,35,9);

INSERT INTO CustomersEvents (CustomersEventsID, CustomerID, EventID) VALUES
    (1,7,1),
    (2,7,2),
    (3,42,1),
    (4,89,1),
    (5,95,1),
    (6,4,1),
    (7,95,2),
    (8,42,5),
    (9,42,4),
    (10,71,1);
