-- =========================================================
-- INSERCION DE DATOS
-- =========================================================
-- En esta seccion voy a realizar los INSERT de las tablas previamente creadas 
-- Estos datos sirven como base para posteriores operaciones DML y consultas de analisis.


-- =========================================================
-- DIM_FECHA
-- 100 filas. Fechas entre 2010 y 2025.
-- =========================================================

INSERT INTO dim_fecha (fecha, anio, mes, dia) VALUES
('2010-01-01',2010,1,1),
('2010-03-15',2010,3,15),
('2010-06-30',2010,6,30),
('2010-09-10',2010,9,10),
('2010-12-20',2010,12,20),
('2011-01-05',2011,1,5),
('2011-03-18',2011,3,18),
('2011-06-25',2011,6,25),
('2011-09-12',2011,9,12),
('2011-12-22',2011,12,22),
('2012-01-10',2012,1,10),
('2012-03-20',2012,3,20),
('2012-06-28',2012,6,28),
('2012-09-15',2012,9,15),
('2012-12-21',2012,12,21),
('2013-01-12',2013,1,12),
('2013-03-22',2013,3,22),
('2013-06-27',2013,6,27),
('2013-09-18',2013,9,18),
('2013-12-23',2013,12,23),
('2014-01-08',2014,1,8),
('2014-03-19',2014,3,19),
('2014-06-26',2014,6,26),
('2014-09-16',2014,9,16),
('2014-12-24',2014,12,24),
('2015-01-06',2015,1,6),
('2015-03-17',2015,3,17),
('2015-06-24',2015,6,24),
('2015-09-14',2015,9,14),
('2015-12-19',2015,12,19),
('2016-01-11',2016,1,11),
('2016-03-21',2016,3,21),
('2016-06-29',2016,6,29),
('2016-09-20',2016,9,20),
('2016-12-22',2016,12,22),
('2017-01-09',2017,1,9),
('2017-03-16',2017,3,16),
('2017-06-23',2017,6,23),
('2017-09-13',2017,9,13),
('2017-12-18',2017,12,18),
('2018-01-07',2018,1,7),
('2018-03-14',2018,3,14),
('2018-06-21',2018,6,21),
('2018-09-11',2018,9,11),
('2018-12-17',2018,12,17),
('2019-01-10',2019,1,10),
('2019-03-20',2019,3,20),
('2019-06-27',2019,6,27),
('2019-09-19',2019,9,19),
('2019-12-23',2019,12,23),
('2020-01-08',2020,1,8),
('2020-03-18',2020,3,18),
('2020-06-25',2020,6,25),
('2020-09-15',2020,9,15),
('2020-12-22',2020,12,22),
('2021-01-06',2021,1,6),
('2021-03-17',2021,3,17),
('2021-06-24',2021,6,24),
('2021-09-14',2021,9,14),
('2021-12-20',2021,12,20),
('2022-01-05',2022,1,5),
('2022-03-16',2022,3,16),
('2022-06-23',2022,6,23),
('2022-09-13',2022,9,13),
('2022-12-19',2022,12,19),
('2023-01-04',2023,1,4),
('2023-03-15',2023,3,15),
('2023-06-22',2023,6,22),
('2023-09-12',2023,9,12),
('2023-12-18',2023,12,18),
('2024-01-03',2024,1,3),
('2024-03-14',2024,3,14),
('2024-06-20',2024,6,20),
('2024-09-10',2024,9,10),
('2024-12-16',2024,12,16),
('2025-01-02',2025,1,2),
('2025-03-13',2025,3,13),
('2025-06-19',2025,6,19),
('2025-09-09',2025,9,9),
('2025-12-15',2025,12,15),
('2010-02-10',2010,2,10),
('2010-04-20',2010,4,20),
('2011-02-09',2011,2,9),
('2011-04-21',2011,4,21),
('2012-02-08',2012,2,8),
('2012-04-19',2012,4,19),
('2013-02-07',2013,2,7),
('2013-04-18',2013,4,18),
('2014-02-06',2014,2,6),
('2014-04-17',2014,4,17),
('2015-02-05',2015,2,5),
('2015-04-16',2015,4,16),
('2016-02-04',2016,2,4),
('2016-04-15',2016,4,15),
('2017-02-03',2017,2,3),
('2017-04-14',2017,4,14),
('2018-02-02',2018,2,2),
('2018-04-13',2018,4,13),
('2019-02-01',2019,2,1),
('2019-04-12',2019,4,12);


-- =========================================================
-- DIM_CIUDAD
-- 20 ciudades de España.
-- =========================================================

INSERT INTO dim_ciudad (nombre, provincia, pais) VALUES
('Madrid','Madrid','España'),
('Barcelona','Barcelona','España'),
('Valencia','Valencia','España'),
('Sevilla','Sevilla','España'),
('Granada','Granada','España'),
('Zaragoza','Zaragoza','España'),
('Málaga','Málaga','España'),
('Murcia','Murcia','España'),
('Palma','Islas Baleares','España'),
('Bilbao','Vizcaya','España'),
('Alicante','Alicante','España'),
('Córdoba','Córdoba','España'),
('Valladolid','Valladolid','España'),
('Vigo','Pontevedra','España'),
('Gijón','Asturias','España'),
('Oviedo','Asturias','España'),
('Santander','Cantabria','España'),
('Burgos','Burgos','España'),
('Salamanca','Salamanca','España'),
('Logroño','La Rioja','España');


-- =========================================================
-- DIM_SUCURSAL
-- 45 sucursales (entre 1 y 4 por ciudad).
-- ciudad_id es FK a dim_ciudad.
-- =========================================================

INSERT INTO dim_sucursal (nombre, direccion, ciudad_id) VALUES
('Sucursal Madrid Centro','Gran Via 25, 28013 Madrid',1),
('Sucursal Madrid Atocha','Paseo de la Infanta Isabel 15, 28014 Madrid',1),
('Sucursal Madrid Barajas','Av. de la Hispanidad 1, 28042 Madrid',1),
('Sucursal Madrid Chamartin','Calle Agustin de Foxa 32, 28036 Madrid',1),
('Sucursal Barcelona Eixample','Carrer d''Arago 250, 08007 Barcelona',2),
('Sucursal Barcelona Sants','Placa dels Paisos Catalans 1, 08014 Barcelona',2),
('Sucursal Barcelona Aeropuerto','Terminal 1, 08820 El Prat de Llobregat',2),
('Sucursal Barcelona Poblenou','Carrer de Pallars 180, 08005 Barcelona',2),
('Sucursal Valencia Centro','Carrer de Xativa 28, 46004 Valencia',3),
('Sucursal Valencia Joaquin Sorolla','C/ de Sant Vicent Martir 171, 46007 Valencia',3),
('Sucursal Valencia Puerto','Av. del Port 214, 46023 Valencia',3),
('Sucursal Sevilla Centro','Calle San Fernando 12, 41004 Sevilla',4),
('Sucursal Sevilla Santa Justa','Avenida de Kansas City s/n, 41007 Sevilla',4),
('Sucursal Sevilla Aeropuerto','Carretera A-4, Km 532, 41020 Sevilla',4),
('Sucursal Granada Centro','Gran Via de Colon 10, 18010 Granada',5),
('Sucursal Granada Estacion','Explanada de la Estacion s/n, 18014 Granada',5),
('Sucursal Granada Puerto de Motril','Av. Puerto de Motril 1, 18613 Motril',5),
('Sucursal Granada Zaidin','Av. de Dilar 22, 18007 Granada',5),
('Sucursal Zaragoza Centro','Paseo de la Independencia 24, 50004 Zaragoza',6),
('Sucursal Zaragoza Delicias','Calle de Rioja 33, 50017 Zaragoza',6),
('Sucursal Malaga Centro','Alameda Principal 18, 29005 Malaga',7),
('Sucursal Malaga Maria Zambrano','Calle Heroe de Sostoa 2, 29002 Malaga',7),
('Sucursal Malaga Aeropuerto','Avenida del Comandante Garcia Morato s/n, 29004 Malaga',7),
('Sucursal Malaga Puerto','Muelle Uno s/n, 29016 Malaga',7),
('Sucursal Murcia Centro','Gran Via Alfonso X el Sabio 12, 30008 Murcia',8),
('Sucursal Murcia Estacion','Plaza de la Industria 1, 30002 Murcia',8),
('Sucursal Palma Centro','Avinguda d''Alexandre Rossello 21, 07002 Palma',9),
('Sucursal Palma Aeropuerto','Cami de Son Fangos s/n, 07611 Palma',9),
('Sucursal Bilbao Abando','Plaza Circular 2, 48008 Bilbao',10),
('Sucursal Bilbao Aeropuerto','Bo. Gaztanaga 4, 48180 Loiu',10),
('Sucursal Alicante Centro','Avenida Alfonso El Sabio 16, 03004 Alicante',11),
('Sucursal Alicante Aeropuerto','Av. de l''Altet s/n, 03195 El Altet',11),
('Sucursal Cordoba Centro','Ronda de los Tejares 10, 14008 Cordoba',12),
('Sucursal Cordoba Estacion','Glorieta de las Tres Culturas s/n, 14011 Cordoba',12),
('Sucursal Valladolid Centro','Calle Santiago 12, 47001 Valladolid',13),
('Sucursal Valladolid Campo Grande','Calle Recondo s/n, 47007 Valladolid',13),
('Sucursal Vigo Centro','Rua Urzaiz 45, 36201 Vigo',14),
('Sucursal Vigo Puerto','Avenida de Beiramar 57, 36202 Vigo',14),
('Sucursal Gijon Centro','Calle Corrida 22, 33206 Gijon',15),
('Sucursal Oviedo Centro','Calle Uria 40, 33003 Oviedo',16),
('Sucursal Santander Centro','Paseo de Pereda 18, 39004 Santander',17),
('Sucursal Santander Puerto','Calle Marques de la Hermida 1, 39009 Santander',17),
('Sucursal Burgos Centro','Calle Vitoria 6, 09004 Burgos',18),
('Sucursal Salamanca Centro','Gran Via 55, 37001 Salamanca',19),
('Sucursal Logrono Centro','Avenida de la Paz 14, 26004 Logrono',20);


-- =========================================================
-- DIM_CLIENTE
-- 200 clientes.
-- Puede ser el tipo de cliente particular o empresa.
-- =========================================================

INSERT INTO dim_cliente (nombre, apellidos, email, fecha_alta, tipo_cliente) VALUES
('Juan','Perez Garcia','cliente001@email.com','2015-01-10','Particular'),
('Maria','Lopez Sanchez','cliente002@email.com','2015-01-15','Particular'),
('Carlos','Gomez Ruiz','cliente003@email.com','2015-01-20','Empresa'),
('Ana','Martin Diaz','cliente004@email.com','2015-01-25','Particular'),
('Luis','Fernandez Torres','cliente005@email.com','2015-02-01','Particular'),
('Carmen','Jimenez Morales','cliente006@email.com','2015-02-05','Empresa'),
('Pedro','Hernandez Ortiz','cliente007@email.com','2015-02-10','Particular'),
('Lucia','Navarro Romero','cliente008@email.com','2015-02-15','Particular'),
('Javier','Ruiz Castro','cliente009@email.com','2015-02-20','Empresa'),
('Laura','Molina Vega','cliente010@email.com','2015-02-25','Particular'),
('Miguel','Ortega Ramos','cliente011@email.com','2015-03-01','Particular'),
('Sara','Delgado Flores','cliente012@email.com','2015-03-05','Empresa'),
('David','Serrano Gil','cliente013@email.com','2015-03-10','Particular'),
('Paula','Ramirez Cruz','cliente014@email.com','2015-03-15','Particular'),
('Alberto','Suarez Leon','cliente015@email.com','2015-03-20','Empresa'),
('Elena','Vazquez Cano','cliente016@email.com','2015-03-25','Particular'),
('Raul','Iglesias Pardo','cliente017@email.com','2015-04-01','Particular'),
('Marta','Cortes Rios','cliente018@email.com','2015-04-05','Empresa'),
('Sergio','Reyes Medina','cliente019@email.com','2015-04-10','Particular'),
('Natalia','Guerrero Soto','cliente020@email.com','2015-04-15','Particular'),
('Jose','Pena Cabrera','cliente021@email.com','2015-04-20','Empresa'),
('Patricia','Fuentes Lozano','cliente022@email.com','2015-04-25','Particular'),
('Antonio','Campos Nieto','cliente023@email.com','2015-05-01','Particular'),
('Isabel','Carrasco Vidal','cliente024@email.com','2015-05-05','Empresa'),
('Francisco','Prieto Montes','cliente025@email.com','2015-05-10','Particular'),
('Rocio','Mendez Soler','cliente026@email.com','2015-05-15','Particular'),
('Diego','Calvo Benitez','cliente027@email.com','2015-05-20','Empresa'),
('Silvia','Blanco Nunez','cliente028@email.com','2015-05-25','Particular'),
('Ivan','Arias Molina','cliente029@email.com','2015-06-01','Particular'),
('Beatriz','Esteban Campos','cliente030@email.com','2015-06-05','Empresa'),
('Oscar','Pascual Herrero','cliente031@email.com','2015-06-10','Particular'),
('Clara','Redondo Pastor','cliente032@email.com','2015-06-15','Empresa'),
('Hugo','Marcos Luna','cliente033@email.com','2015-06-20','Particular'),
('Noelia','Rivas Acosta','cliente034@email.com','2015-06-25','Particular'),
('Adrian','Benito Galan','cliente035@email.com','2015-07-01','Empresa'),
('Eva','Crespo Soto','cliente036@email.com','2015-07-05','Particular'),
('Ruben','Santos Mora','cliente037@email.com','2015-07-10','Particular'),
('Lorena','Polo Ibanez','cliente038@email.com','2015-07-15','Empresa'),
('Marcos','Lara Quintana','cliente039@email.com','2015-07-20','Particular'),
('Ainhoa','Ferrer Coll','cliente040@email.com','2015-07-25','Particular'),
('Daniel','Moreno Alba','cliente041@email.com','2016-01-05','Particular'),
('Cristina','Pacheco Leon','cliente042@email.com','2016-01-10','Empresa'),
('Alvaro','Saez Molina','cliente043@email.com','2016-01-15','Particular'),
('Raquel','Navas Ortega','cliente044@email.com','2016-01-20','Particular'),
('Joaquin','Roldan Rubio','cliente045@email.com','2016-01-25','Empresa'),
('Teresa','Hidalgo Pena','cliente046@email.com','2016-02-01','Particular'),
('Victor','Campos Ruiz','cliente047@email.com','2016-02-05','Particular'),
('Ines','Aguilar Soto','cliente048@email.com','2016-02-10','Empresa'),
('Samuel','Cano Velasco','cliente049@email.com','2016-02-15','Particular'),
('Julia','Montoya Flores','cliente050@email.com','2016-02-20','Particular'),
('Andres','Lozano Marin','cliente051@email.com','2016-03-01','Empresa'),
('Monica','Requena Pastor','cliente052@email.com','2016-03-05','Particular'),
('Pablo','Dominguez Vera','cliente053@email.com','2016-03-10','Particular'),
('Irene','Solano Cruz','cliente054@email.com','2016-03-15','Empresa'),
('Gonzalo','Carrion Nieto','cliente055@email.com','2016-03-20','Particular'),
('Yolanda','Cuesta Pardo','cliente056@email.com','2016-03-25','Particular'),
('Rafael','Medina Cano','cliente057@email.com','2016-04-01','Empresa'),
('Nerea','Lago Rivas','cliente058@email.com','2016-04-05','Particular'),
('Mario','Paredes Gil','cliente059@email.com','2016-04-10','Particular'),
('Esther','Beltran Moya','cliente060@email.com','2016-04-15','Empresa'),
('Julio','Sanchez Robles','cliente061@email.com','2016-05-01','Particular'),
('Vanesa','Bravo Hidalgo','cliente062@email.com','2016-05-05','Empresa'),
('Ramon','Aguirre Calvo','cliente063@email.com','2016-05-10','Particular'),
('Sonia','Nieto Pascual','cliente064@email.com','2016-05-15','Particular'),
('Ignacio','Bernal Solis','cliente065@email.com','2016-05-20','Empresa'),
('Lidia','Cobo Navarro','cliente066@email.com','2016-05-25','Particular'),
('Tomas','Roldan Crespo','cliente067@email.com','2016-06-01','Particular'),
('Belen','Mateo Pastor','cliente068@email.com','2016-06-05','Empresa'),
('Federico','Vidal Roman','cliente069@email.com','2016-06-10','Particular'),
('Claudia','Arenas Gil','cliente070@email.com','2016-06-15','Particular'),
('Ismael','Montes Serrano','cliente071@email.com','2016-07-01','Empresa'),
('Miriam','Pinto Acosta','cliente072@email.com','2016-07-05','Particular'),
('Ruben','Valero Iglesias','cliente073@email.com','2016-07-10','Particular'),
('Angela','Rosales Mora','cliente074@email.com','2016-07-15','Empresa'),
('Victor','Salas Nieto','cliente075@email.com','2016-07-20','Particular'),
('Cristina','Haro Luna','cliente076@email.com','2016-07-25','Particular'),
('Alejandro','Soto Gallardo','cliente077@email.com','2016-08-01','Empresa'),
('Noemi','Cuevas Ferrer','cliente078@email.com','2016-08-05','Particular'),
('Lucas','Franco Ruiz','cliente079@email.com','2016-08-10','Particular'),
('Rosa','Padilla Cano','cliente080@email.com','2016-08-15','Empresa'),
('Fernando','Moran Arias','cliente081@email.com','2016-09-01','Particular'),
('Elisa','Pastor Vega','cliente082@email.com','2016-09-05','Empresa'),
('Alfonso','Hidalgo Ortiz','cliente083@email.com','2016-09-10','Particular'),
('Paula','Leon Robledo','cliente084@email.com','2016-09-15','Particular'),
('Jorge','Barrio Mendez','cliente085@email.com','2016-09-20','Empresa'),
('Silvia','Quintero Gil','cliente086@email.com','2016-09-25','Particular'),
('Ricardo','Montoya Perez','cliente087@email.com','2016-10-01','Particular'),
('Nuria','Santos Campos','cliente088@email.com','2016-10-05','Empresa'),
('Hector','Linares Vega','cliente089@email.com','2016-10-10','Particular'),
('Alicia','Ramos Fuentes','cliente090@email.com','2016-10-15','Particular'),
('Manuel','Delgado Soto','cliente091@email.com','2016-11-01','Empresa'),
('Eva','Herrera Cruz','cliente092@email.com','2016-11-05','Particular'),
('Julian','Moya Nieto','cliente093@email.com','2016-11-10','Particular'),
('Carolina','Prieto Rios','cliente094@email.com','2016-11-15','Empresa'),
('Adolfo','Cruz Marin','cliente095@email.com','2016-11-20','Particular'),
('Veronica','Saavedra Cano','cliente096@email.com','2016-11-25','Particular'),
('Emilio','Casas Romero','cliente097@email.com','2016-12-01','Empresa'),
('Iria','Gallego Varela','cliente098@email.com','2016-12-05','Particular'),
('Oscar','Montero Ruiz','cliente099@email.com','2016-12-10','Particular'),
('Leticia','Vega Salinas','cliente100@email.com','2016-12-15','Empresa'),
('Rafael','Cuenca Pardo','cliente101@email.com','2017-01-05','Particular'),
('Beatriz','Morales Nieto','cliente102@email.com','2017-01-10','Empresa'),
('Sergio','Lozano Gil','cliente103@email.com','2017-01-15','Particular'),
('Nerea','Campos Rivas','cliente104@email.com','2017-01-20','Particular'),
('Alberto','Requena Soto','cliente105@email.com','2017-01-25','Empresa'),
('Patricia','Belmonte Ruiz','cliente106@email.com','2017-02-01','Particular'),
('Hector','Valverde Moya','cliente107@email.com','2017-02-05','Particular'),
('Cristina','Aguado Serrano','cliente108@email.com','2017-02-10','Empresa'),
('Javier','Roman Iglesias','cliente109@email.com','2017-02-15','Particular'),
('Lorena','Nieto Calderon','cliente110@email.com','2017-02-20','Particular'),
('Marcos','Haro Fuentes','cliente111@email.com','2017-03-01','Empresa'),
('Silvia','Bernal Prieto','cliente112@email.com','2017-03-05','Particular'),
('Daniel','Moran Castillo','cliente113@email.com','2017-03-10','Particular'),
('Paola','Cuevas Vera','cliente114@email.com','2017-03-15','Empresa'),
('Ruben','Herrero Pascual','cliente115@email.com','2017-03-20','Particular'),
('Alicia','Montes Roldan','cliente116@email.com','2017-03-25','Particular'),
('Guillermo','Saez Navarro','cliente117@email.com','2017-04-01','Empresa'),
('Natalia','Blasco Medina','cliente118@email.com','2017-04-05','Particular'),
('Ivan','Quintana Mendez','cliente119@email.com','2017-04-10','Particular'),
('Veronica','Santos Vega','cliente120@email.com','2017-04-15','Empresa'),
('Oscar','Barragan Ruiz','cliente121@email.com','2017-05-01','Particular'),
('Miriam','Calderon Iglesias','cliente122@email.com','2017-05-05','Empresa'),
('Andres','Valero Pineda','cliente123@email.com','2017-05-10','Particular'),
('Claudia','Marin Solis','cliente124@email.com','2017-05-15','Particular'),
('Fernando','Peinado Rojas','cliente125@email.com','2017-05-20','Empresa'),
('Raquel','Esteban Molina','cliente126@email.com','2017-05-25','Particular'),
('Jorge','Pastor Lomas','cliente127@email.com','2017-06-01','Particular'),
('Elisa','Herrera Luna','cliente128@email.com','2017-06-05','Empresa'),
('Adrian','Bermudez Rios','cliente129@email.com','2017-06-10','Particular'),
('Celia','Martos Cano','cliente130@email.com','2017-06-15','Particular'),
('Ignacio','Padron Suarez','cliente131@email.com','2017-07-01','Empresa'),
('Sonia','Rivas Gomez','cliente132@email.com','2017-07-05','Particular'),
('Victor','Gallego Montes','cliente133@email.com','2017-07-10','Particular'),
('Noemi','Salazar Robles','cliente134@email.com','2017-07-15','Empresa'),
('Julian','Crespo Moya','cliente135@email.com','2017-07-20','Particular'),
('Eva','Hernando Calvo','cliente136@email.com','2017-07-25','Particular'),
('Ramon','Soler Pastor','cliente137@email.com','2017-08-01','Empresa'),
('Paula','Benavente Gil','cliente138@email.com','2017-08-05','Particular'),
('Tomas','Carrasco Vega','cliente139@email.com','2017-08-10','Particular'),
('Ariadna','Montoya Sierra','cliente140@email.com','2017-08-15','Empresa'),
('Mario','Zafra Nieto','cliente141@email.com','2017-09-01','Particular'),
('Lucia','Fajardo Pardo','cliente142@email.com','2017-09-05','Empresa'),
('Alejandro','Carmona Ruiz','cliente143@email.com','2017-09-10','Particular'),
('Irene','Velasco Soto','cliente144@email.com','2017-09-15','Particular'),
('German','Lorenzo Rueda','cliente145@email.com','2017-09-20','Empresa'),
('Rocio','Roldan Morales','cliente146@email.com','2017-09-25','Particular'),
('Samuel','Cabrera Rivas','cliente147@email.com','2017-10-01','Particular'),
('Monica','Villar Perez','cliente148@email.com','2017-10-05','Empresa'),
('Hugo','Salinas Torres','cliente149@email.com','2017-10-10','Particular'),
('Carla','Domenech Moya','cliente150@email.com','2017-10-15','Particular'),
('Isabel','Segura Campos','cliente151@email.com','2017-11-01','Empresa'),
('Pablo','Mendez Ordonez','cliente152@email.com','2017-11-05','Particular'),
('Natalia','Rojas Blanco','cliente153@email.com','2017-11-10','Particular'),
('Victor','Palacios Soto','cliente154@email.com','2017-11-15','Empresa'),
('Cristina','Marquez Gil','cliente155@email.com','2017-11-20','Particular'),
('Ruben','Aguilera Cano','cliente156@email.com','2017-11-25','Particular'),
('Santiago','Cortes Vidal','cliente157@email.com','2017-12-01','Empresa'),
('Almudena','Pinto Rios','cliente158@email.com','2017-12-05','Particular'),
('Jordi','Serra Montoya','cliente159@email.com','2017-12-10','Particular'),
('Nuria','Reyes Molina','cliente160@email.com','2017-12-15','Empresa'),
('Diego','Alonso Prieto','cliente161@email.com','2018-01-05','Particular'),
('Helena','Carrillo Soto','cliente162@email.com','2018-01-10','Empresa'),
('Manuel','Guillen Vera','cliente163@email.com','2018-01-15','Particular'),
('Sara','Plaza Roldan','cliente164@email.com','2018-01-20','Particular'),
('Oscar','Pineda Soler','cliente165@email.com','2018-01-25','Empresa'),
('Laura','Roman Campos','cliente166@email.com','2018-02-01','Particular'),
('Julio','Ramos Benitez','cliente167@email.com','2018-02-05','Particular'),
('Cecilia','Lozano Fuentes','cliente168@email.com','2018-02-10','Empresa'),
('Angel','Llorente Vega','cliente169@email.com','2018-02-15','Particular'),
('Paula','Herrera Pastor','cliente170@email.com','2018-02-20','Particular'),
('Alfonso','Miranda Calvo','cliente171@email.com','2018-03-01','Empresa'),
('Marta','Soldevilla Ruiz','cliente172@email.com','2018-03-05','Particular'),
('Ricardo','Santana Nieto','cliente173@email.com','2018-03-10','Particular'),
('Noelia','Cano Morales','cliente174@email.com','2018-03-15','Empresa'),
('Adrian','Bustamante Gil','cliente175@email.com','2018-03-20','Particular'),
('Yolanda','Cifuentes Soto','cliente176@email.com','2018-03-25','Particular'),
('Felipe','Garrido Moya','cliente177@email.com','2018-04-01','Empresa'),
('Inmaculada','Barrios Vega','cliente178@email.com','2018-04-05','Particular'),
('Lucas','Polo Romero','cliente179@email.com','2018-04-10','Particular'),
('Andrea','Nieto Salas','cliente180@email.com','2018-04-15','Empresa'),
('Bruno','Cano Ortega','cliente181@email.com','2018-05-01','Particular'),
('Rebeca','Linares Rios','cliente182@email.com','2018-05-05','Empresa'),
('Jorge','Fuster Mendez','cliente183@email.com','2018-05-10','Particular'),
('Aitana','Campos Robles','cliente184@email.com','2018-05-15','Particular'),
('Sergi','Balcells Serra','cliente185@email.com','2018-05-20','Empresa'),
('Clara','Navarro Soler','cliente186@email.com','2018-05-25','Particular'),
('Mateo','Ortega Vidal','cliente187@email.com','2018-06-01','Particular'),
('Lourdes','Parra Cano','cliente188@email.com','2018-06-05','Empresa'),
('Alex','Serrat Roca','cliente189@email.com','2018-06-10','Particular'),
('Marina','Casado Gil','cliente190@email.com','2018-06-15','Particular'),
('Roberto','Ferrer Molina','cliente191@email.com','2018-07-01','Empresa'),
('Paula','Lozano Nieto','cliente192@email.com','2018-07-05','Particular'),
('Victor','Cuadrado Pardo','cliente193@email.com','2018-07-10','Particular'),
('Elena','Solares Ruiz','cliente194@email.com','2018-07-15','Empresa'),
('Gonzalo','Arenas Vega','cliente195@email.com','2018-07-20','Particular'),
('Silvia','Cruz Romero','cliente196@email.com','2018-07-25','Particular'),
('Dario','Calero Moya','cliente197@email.com','2018-08-01','Empresa'),
('Alba','Pardo Quintana','cliente198@email.com','2018-08-05','Particular'),
('Sergio','Monreal Campos','cliente199@email.com','2018-08-10','Particular'),
('Irene','Benitez Rios','cliente200@email.com','2018-08-15','Empresa');


-- =========================================================
-- DIM_VEHICULO
-- 70 vehiculos.
-- =========================================================

INSERT INTO dim_vehiculo (matricula, marca, modelo, categoria, combustible, transmision, plazas, anio) VALUES
('0001ABC','Seat','Ibiza','Economico','Gasolina','Manual',5,2018),
('0002ABC','Seat','Leon','Compacto','Diesel','Manual',5,2019),
('0003ABC','Volkswagen','Polo','Economico','Gasolina','Manual',5,2017),
('0004ABC','Volkswagen','Golf','Compacto','Diesel','Manual',5,2020),
('0005ABC','Renault','Clio','Economico','Gasolina','Manual',5,2016),
('0006ABC','Renault','Megane','Compacto','Diesel','Manual',5,2019),
('0007ABC','Peugeot','208','Economico','Gasolina','Manual',5,2018),
('0008ABC','Peugeot','308','Compacto','Diesel','Manual',5,2021),
('0009ABC','Citroen','C3','Economico','Gasolina','Manual',5,2017),
('0010ABC','Citroen','C4','Compacto','Diesel','Manual',5,2020),
('0011ABC','Toyota','Yaris','Economico','Hibrido','Manual',5,2019),
('0012ABC','Toyota','Corolla','Compacto','Hibrido','Manual',5,2021),
('0013ABC','Hyundai','i10','Economico','Gasolina','Manual',5,2018),
('0014ABC','Hyundai','i30','Compacto','Diesel','Manual',5,2020),
('0015ABC','Kia','Picanto','Economico','Gasolina','Manual',4,2017),
('0016ABC','Kia','Ceed','Compacto','Diesel','Manual',5,2019),
('0017ABC','Dacia','Sandero','Economico','Gasolina','Manual',5,2018),
('0018ABC','Dacia','Duster','SUV','Diesel','Manual',5,2020),
('0019ABC','Nissan','Juke','SUV','Gasolina','Manual',5,2019),
('0020ABC','Nissan','Qashqai','SUV','Diesel','Manual',5,2021),
('0021ABC','Ford','Fiesta','Economico','Gasolina','Manual',5,2017),
('0022ABC','Ford','Focus','Compacto','Diesel','Manual',5,2019),
('0023ABC','Opel','Corsa','Economico','Gasolina','Manual',5,2018),
('0024ABC','Opel','Astra','Compacto','Diesel','Manual',5,2020),
('0025ABC','Skoda','Fabia','Economico','Gasolina','Manual',5,2017),
('0026ABC','Skoda','Octavia','Familiar','Diesel','Manual',5,2021),
('0027ABC','Seat','Arona','SUV','Gasolina','Manual',5,2020),
('0028ABC','Seat','Ateca','SUV','Diesel','Manual',5,2021),
('0029ABC','Volkswagen','T-Roc','SUV','Gasolina','Manual',5,2022),
('0030ABC','Volkswagen','Passat','Familiar','Diesel','Manual',5,2019),
('0031ABC','Renault','Kadjar','SUV','Diesel','Manual',5,2020),
('0032ABC','Renault','Talisman','Familiar','Diesel','Manual',5,2018),
('0033ABC','Peugeot','3008','SUV','Diesel','Manual',5,2021),
('0034ABC','Peugeot','5008','Familiar','Diesel','Manual',7,2022),
('0035ABC','Citroen','C5 Aircross','SUV','Diesel','Manual',5,2021),
('0036ABC','Toyota','RAV4','SUV','Hibrido','Manual',5,2022),
('0037ABC','Hyundai','Tucson','SUV','Diesel','Manual',5,2021),
('0038ABC','Kia','Sportage','SUV','Gasolina','Manual',5,2020),
('0039ABC','Ford','Kuga','SUV','Diesel','Manual',5,2021),
('0040ABC','Nissan','X-Trail','SUV','Diesel','Manual',7,2019),
('0041ABC','Mercedes','Clase A','Premium','Gasolina','Manual',5,2019),
('0042ABC','BMW','Serie 1','Premium','Gasolina','Manual',5,2020),
('0043ABC','Audi','A3','Premium','Gasolina','Manual',5,2021),
('0044ABC','Mercedes','Clase C','Premium','Diesel','Manual',5,2018),
('0045ABC','BMW','Serie 3','Premium','Diesel','Manual',5,2019),
('0046ABC','Audi','A4','Premium','Diesel','Manual',5,2020),
('0047ABC','Seat','Alhambra','Familiar','Diesel','Manual',7,2018),
('0048ABC','Volkswagen','Touran','Familiar','Diesel','Manual',7,2019),
('0049ABC','Ford','Galaxy','Familiar','Diesel','Manual',7,2017),
('0050ABC','Renault','Grand Scenic','Familiar','Diesel','Manual',7,2018),
('0051ABC','Citroen','Berlingo','Furgoneta','Diesel','Manual',5,2019),
('0052ABC','Peugeot','Partner','Furgoneta','Diesel','Manual',5,2020),
('0053ABC','Renault','Kangoo','Furgoneta','Diesel','Manual',5,2018),
('0054ABC','Ford','Transit','Furgoneta','Diesel','Manual',9,2019),
('0055ABC','Mercedes','Vito','Furgoneta','Diesel','Manual',9,2021),
('0056ABC','Volkswagen','Transporter','Furgoneta','Diesel','Manual',9,2020),
('0057ABC','Toyota','Proace','Furgoneta','Diesel','Manual',9,2021),
('0058ABC','Opel','Vivaro','Furgoneta','Diesel','Manual',9,2020),
('0059ABC','Fiat','Ducato','Furgoneta','Diesel','Manual',9,2019),
('0060ABC','Iveco','Daily','Furgoneta','Diesel','Manual',9,2018),
('0061ABC','Dacia','Lodgy','Familiar','Gasolina','Manual',7,2017),
('0062ABC','Skoda','Kodiaq','SUV','Diesel','Manual',7,2022),
('0063ABC','Hyundai','Santa Fe','SUV','Diesel','Manual',7,2021),
('0064ABC','Kia','Sorento','SUV','Diesel','Manual',7,2020),
('0065ABC','Mazda','CX-5','SUV','Gasolina','Manual',5,2019),
('0066ABC','Honda','CR-V','SUV','Gasolina','Manual',5,2020),
('0067ABC','Subaru','Forester','SUV','Gasolina','Manual',5,2018),
('0068ABC','Suzuki','Vitara','SUV','Gasolina','Manual',5,2019),
('0069ABC','Mini','Cooper','Premium','Gasolina','Manual',4,2021),
('0070ABC','Tesla','Model 3','Premium','Electrico','Manual',5,2022);


-- =========================================================
-- DIM_TARIFA
-- 12 tarifas diferentes.
-- =========================================================

INSERT INTO dim_tarifa
(nombre, incluye_seguro, incluye_km_ilimitado, precio_dia_base) VALUES
('Basica', FALSE, FALSE, 29.90),
('Basica Seguro', TRUE, FALSE, 39.90),
('Basica Km Ilimitado', FALSE, TRUE, 44.90),
('Basica Completa', TRUE, TRUE, 49.90),
('Economica Fin de Semana', TRUE, TRUE, 34.90),
('Economica Semanal', TRUE, TRUE, 31.90),
('Familiar', TRUE, TRUE, 59.90),
('SUV', TRUE, TRUE, 64.90),
('Premium', TRUE, TRUE, 89.90),
('Premium Plus', TRUE, TRUE, 109.90),
('Empresa', TRUE, TRUE, 54.90),
('Empresa Larga Duracion', TRUE, TRUE, 39.90);


-- =========================================================
-- FACT_ALQUILERES
-- 150 alquileres.
-- Cada fila referencia:
--  - dim_fecha (fecha_id)
--  - dim_cliente (cliente_id)
--  - dim_vehiculo (vehiculo_id)
--  - dim_tarifa (tarifa_id)
--  - dim_sucursal (sucursal_id)
-- total dias de alquiler
-- kilometros iniciales y finales
-- total importe que debe pagar el cliente
-- =========================================================

INSERT INTO fact_alquileres (fecha_id, cliente_id, vehiculo_id, tarifa_id, sucursal_id, dias_alquiler, km_inicial, km_final, total) VALUES
(1,1,1,1,1,1,10000,10077,29.90),
(2,3,2,2,2,2,10300,10468,79.80),
(3,5,3,3,3,3,10650,10908,134.70),
(4,7,4,4,4,4,11050,11402,199.60),
(5,9,5,5,5,5,11500,12000,174.50),
(6,11,6,6,6,6,11800,12458,191.40),
(7,13,7,7,7,7,12150,13101,419.30),
(8,15,8,8,8,8,12550,13758,519.20),
(9,17,9,9,9,9,13000,14522,809.10),
(10,19,10,10,10,10,13250,14050,1099.00),
(11,21,11,11,11,1,13650,13737,54.90),
(12,23,12,12,12,2,14100,14296,79.80),
(13,25,13,1,13,3,14400,14703,89.70),
(14,27,14,2,14,4,14750,15206,159.60),
(15,29,15,3,15,5,15150,15800,224.50),
(16,31,16,4,16,6,15600,16518,299.40),
(17,33,17,5,17,7,15900,16691,244.30),
(18,35,18,6,18,8,16250,17210,255.20),
(19,37,19,7,19,9,16700,17951,539.10),
(20,39,20,8,20,10,17150,18350,649.00),
(21,41,21,9,21,1,17450,17567,89.90),
(22,43,22,10,22,2,17800,18036,219.80),
(23,45,23,11,23,3,18100,18453,164.70),
(24,47,24,12,24,4,18450,19010,159.60),
(25,49,25,1,25,5,18850,19650,149.50),
(26,51,26,2,26,6,19300,20208,239.40),
(27,53,27,3,27,7,19750,21060,314.30),
(28,55,28,4,28,8,20000,21608,399.20),
(29,57,29,5,29,9,20400,22329,314.10),
(30,59,30,6,30,10,20850,21950,319.00),
(31,61,31,7,31,1,21100,21227,59.90),
(32,63,32,8,32,2,21450,21706,129.80),
(33,65,33,9,33,3,21850,22246,269.70),
(34,67,34,10,34,4,22300,22844,439.60),
(35,69,35,11,35,5,22750,23455,274.50),
(36,71,36,12,36,6,23000,23882,239.40),
(37,73,37,1,37,7,23400,24541,209.30),
(38,75,38,2,38,8,23850,25418,319.20),
(39,77,39,3,39,9,24150,26133,404.10),
(40,79,40,4,40,10,24500,25600,499.00),
(41,81,41,5,41,1,24900,25047,34.90),
(42,83,42,6,42,2,25350,25626,63.80),
(43,85,43,7,43,3,25650,26118,179.70),
(44,87,44,8,44,4,26000,26608,259.60),
(45,89,45,9,45,5,26400,27225,449.50),
(46,91,46,10,1,6,26750,27806,659.40),
(47,93,47,11,2,7,27150,28451,384.30),
(48,95,48,12,3,8,27600,29248,319.20),
(49,97,49,1,4,9,28050,30164,269.10),
(50,99,50,2,5,10,28450,29550,399.00),
(51,101,51,3,6,1,28750,28887,44.90),
(52,103,52,4,7,2,29100,29356,99.80),
(53,105,53,5,8,3,29550,29922,104.70),
(54,107,54,6,9,4,29900,30504,127.60),
(55,109,55,7,10,5,30200,31025,299.50),
(56,111,56,8,11,6,30650,31772,389.40),
(57,113,57,9,12,7,31100,32561,629.30),
(58,115,58,10,13,8,31450,33298,879.20),
(59,117,59,11,14,9,31850,34069,494.10),
(60,119,60,12,15,10,32300,33400,399.00),
(61,121,61,1,16,1,32650,32817,29.90),
(62,123,62,2,17,2,33050,33386,79.80),
(63,125,63,3,18,3,33500,34008,134.70),
(64,127,64,4,19,4,33950,34630,199.60),
(65,129,65,5,20,5,34350,35225,174.50),
(66,131,66,6,21,6,34600,35762,191.40),
(67,133,67,7,22,7,35050,36501,419.30),
(68,135,68,8,23,8,35500,37284,519.20),
(69,137,69,9,24,9,35950,38171,809.10),
(70,139,70,10,25,10,36350,37450,1099.00),
(71,141,1,11,26,1,36650,36827,54.90),
(72,143,2,12,27,2,37000,37316,79.80),
(73,145,3,1,28,3,37450,37908,89.70),
(74,147,4,2,29,4,37900,38506,159.60),
(75,149,5,3,30,5,38350,39100,224.50),
(76,151,6,4,31,6,38600,39518,299.40),
(77,153,7,5,32,7,39050,40191,244.30),
(78,155,8,6,33,8,39500,40810,255.20),
(79,157,9,7,34,9,39950,41551,539.10),
(80,159,10,8,35,10,40350,41550,649.00),
(81,161,11,9,36,1,40650,40827,89.90),
(82,163,12,10,37,2,41000,41356,219.80),
(83,165,13,11,38,3,41450,42018,164.70),
(84,167,14,12,39,4,41900,42708,159.60),
(85,169,15,1,40,5,42350,43425,149.50),
(86,171,16,2,41,6,42600,43862,239.40),
(87,173,17,3,42,7,43050,44501,314.30),
(88,175,18,4,43,8,43500,45284,399.20),
(89,177,19,5,44,9,43950,46071,314.10),
(90,179,20,6,45,10,44350,45450,319.00),
(91,181,21,7,1,1,44650,44827,59.90),
(92,183,22,8,2,2,45000,45356,129.80),
(93,185,23,9,3,3,45450,46018,269.70),
(94,187,24,10,4,4,45900,46708,439.60),
(95,189,25,11,5,5,46350,47425,274.50),
(96,191,26,12,6,6,46600,47862,239.40),
(97,193,27,1,7,7,47050,48501,209.30),
(98,195,28,2,8,8,47500,49284,319.20),
(99,197,29,3,9,9,47950,50071,404.10),
(100,199,30,4,10,10,44750,45850,499.00),
(1,2,31,5,11,3,51000,51420,104.70),
(2,4,32,6,12,4,51500,52040,127.60),
(3,6,33,7,13,5,52000,52825,299.50),
(4,8,34,8,14,6,52550,53650,389.40),
(5,10,35,9,15,7,53100,54610,629.30),
(6,12,36,10,16,8,53600,55480,879.20),
(7,14,37,11,17,2,54050,54320,109.80),
(8,16,38,12,18,3,54500,54980,119.70),
(9,18,39,1,19,1,54950,55030,29.90),
(10,20,40,2,20,2,55300,55680,79.80),
(11,22,41,3,21,3,55750,56300,134.70),
(12,24,42,4,22,4,56200,56920,199.60),
(13,26,43,5,23,5,56650,57500,174.50),
(14,28,44,6,24,6,57100,58260,191.40),
(15,30,45,7,25,7,57650,59080,419.30),
(16,32,46,8,26,8,58100,59740,519.20),
(17,34,47,9,27,9,58650,60650,809.10),
(18,36,48,10,28,10,59200,60400,1099.00),
(19,38,49,11,29,1,59650,59800,54.90),
(20,40,50,12,30,2,60100,60440,79.80),
(21,42,51,1,31,3,60550,61100,89.70),
(22,44,52,2,32,4,61000,61720,159.60),
(23,46,53,3,33,5,61550,62500,224.50),
(24,48,54,4,34,6,62000,63100,299.40),
(25,50,55,5,35,7,62550,64050,244.30),
(26,52,56,6,36,8,63000,64720,255.20),
(27,54,57,7,37,9,63550,65650,539.10),
(28,56,58,8,38,10,64000,66400,649.00),
(29,58,59,9,39,5,64550,65680,449.50),
(30,60,60,10,40,6,65000,66400,659.40),
(31,62,61,11,41,7,65450,66950,384.30),
(32,64,62,12,42,8,65900,67600,319.20),
(33,66,63,1,43,9,66350,68100,269.10),
(34,68,64,2,44,10,66800,68900,399.00),
(35,70,65,3,45,4,67250,67950,179.60),
(36,72,66,4,1,5,67700,68600,249.50),
(37,74,67,5,2,6,68150,69350,209.40),
(38,76,68,6,3,7,68600,70000,223.30),
(39,78,69,7,4,8,69050,70850,479.20),
(40,80,70,8,5,9,69500,71600,584.10),
(41,82,1,9,6,10,69950,72200,899.00),
(42,84,2,10,7,4,70400,71200,439.60),
(43,86,3,11,8,5,70850,71850,274.50),
(44,88,4,12,9,6,71300,72500,239.40),
(45,90,5,1,10,2,71750,72050,59.80),
(46,92,6,2,11,3,72200,72850,119.70),
(47,94,7,3,12,4,72650,73450,179.60),
(48,96,8,4,13,5,73100,74000,249.50),
(49,98,9,5,14,6,73550,74800,209.40),
(50,100,10,6,15,7,74000,75650,223.30);



-- =========================================================
-- DML REQUERIDO: UPDATE / DELETE + TRANSACCION
-- ========================================================= 

-- ---------------------------------------------------------
-- UPDATE de una tarifa
-- Actualizar el precio de una tarifa (subida de 2 euros en Basica)
-- ---------------------------------------------------------
UPDATE dim_tarifa
SET precio_dia_base = precio_dia_base + 2.00
WHERE nombre = 'Basica';

-- ---------------------------------------------------------
-- DELETE de un vehículo
-- Se elimina el vehiculo con matricula '0070ABC' solo si no ha sido utilizado en ningun alquiler.
-- ---------------------------------------------------------
DELETE FROM dim_vehiculo
WHERE matricula = '0070ABC'
AND vehiculo_id 
NOT IN (SELECT vehiculo_id FROM fact_alquileres);

-- ---------------------------------------------------------
-- TRANSACCION (BEGIN/COMMIT/ROLLBACK)
-- Caso: Voy a subir un total y luego lo valido, en caso de que se quede como quiero, hago COMMIT.
-- Si algo va mal, se revierte con ROLLBACK.
-- ---------------------------------------------------------
START TRANSACTION;

-- Correccion: sumamos 10 euros al alquiler 1 (ejemplo)
UPDATE fact_alquileres
SET total = total + 10.00
WHERE alquiler_id = 1;

-- Validacion rapida dentro de la transaccion
-- (si no te gusta el resultado, ejecutas ROLLBACK)
SELECT alquiler_id, total
FROM fact_alquileres
WHERE alquiler_id = 1;

-- Si todo OK:
COMMIT;

-- Si NO OK:
-- ROLLBACK;

-- Las transacciones permiten ejecutar varias operaciones SQL de forma segura, 
-- asegurando que los cambios se apliquen completamente o se deshagan en caso de error.



-- =========================================================
-- CONCLUSIÓN
-- =========================================================
-- En este fichero se han realizado los INSERT necesarios para
-- llenar todas las tablas previamente creadas.
--
-- Los datos insertados respetan la integridad referencial,
-- utilizando correctamente claves primarias, claves foráneas
-- y las restricciones definidas en el diseño del modelo.
--
-- Posteriormente, se han ejecutado sentencias DML como UPDATE
-- y DELETE para demostrar la modificación y eliminación
-- controlada de datos.
--
-- Por último, se ha implementado una transaccion utilizando
-- START TRANSACTION, COMMIT y ROLLBACK, mostrando como realizar
-- cambios de forma segura y reversible en caso de error.
--
-- A continuacion, voy a realizar consultas
-- sobre estas tablas para analizar los datos y aplicar
-- distintas operaciones SQL como filtros, agregaciones,
-- joins y analisis exploratorio. 
