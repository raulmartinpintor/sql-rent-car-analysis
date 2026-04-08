-- =========================================================
-- CREACION BD en MySQL
-- =========================================================
-- Lo primero que hago es crear la base de datos si no existe y se selecciona
-- para trabajar dentro de ella.

CREATE DATABASE IF NOT EXISTS rentcar_db;
USE rentcar_db;

-- =========================================================
-- LIMPIEZA DE TABLAS
-- =========================================================
-- Estas sentencias eliminan las tablas si ya existen,
-- permitiendo ejecutar el script varias veces sin errores.
-- Se utiliza DROP TABLE IF EXISTS en lugar de
-- CREATE TABLE IF NOT EXISTS porque este último
-- no actualiza la estructura de una tabla existente.
-- De esta forma se garantiza que las tablas se creen
-- siempre con la estructura actualizada.

DROP TABLE IF EXISTS fact_alquileres;
DROP TABLE IF EXISTS dim_tarifa;
DROP TABLE IF EXISTS dim_vehiculo;
DROP TABLE IF EXISTS dim_cliente;
DROP TABLE IF EXISTS dim_sucursal;
DROP TABLE IF EXISTS dim_ciudad;
DROP TABLE IF EXISTS dim_fecha;

-- =========================================================
-- CREACIÓN DE TABLAS
-- =========================================================
-- Primero se crean las tablas de dimensiones.
-- Estas tablas almacenan información descriptiva
-- que se utilizará más adelante en la tabla de hechos.

-- En total se han creado 6 tablas de dimensiones.

-- =========================================================
-- DIM FECHA
-- =========================================================
-- Esta tabla guarda las fechas del calendario.
-- La columna fecha es única para no repetir el mismo día.
-- Las restricciones CHECK aseguran que los valores sean correctos.
-- El formato que he seguido es YYYY-MM-DD.

CREATE TABLE dim_fecha (
  fecha_id INT AUTO_INCREMENT PRIMARY KEY,
  fecha    DATE NOT NULL UNIQUE,
  anio     INT NOT NULL,
  mes      INT NOT NULL,
  dia      INT NOT NULL,
  CHECK (mes BETWEEN 1 AND 12),
  CHECK (anio > 2005),
  CHECK (dia BETWEEN 1 AND 31)
);


-- =========================================================
-- DIM CIUDAD
-- =========================================================
-- Esta tabla almacena las ciudades donde hay sucursales.
-- Al igual que la anterior tabla todas van a tener su propio id.
-- Por defecto el país va a ser España

CREATE TABLE dim_ciudad (
  ciudad_id INT AUTO_INCREMENT PRIMARY KEY,
  nombre    VARCHAR(120) NOT NULL,
  provincia VARCHAR(120) NOT NULL,
  pais      VARCHAR(80) NOT NULL DEFAULT 'España'
);


-- =========================================================
-- DIM SUCURSAL
-- =========================================================
-- Esta tabla guarda las oficinas de alquiler.
-- Cada sucursal pertenece a una ciudad concreta.
-- La FK permite saber en qué ciudad se encuentra cada sucursal.

CREATE TABLE dim_sucursal (
  sucursal_id INT AUTO_INCREMENT PRIMARY KEY,
  nombre      VARCHAR(150) NOT NULL,
  direccion   VARCHAR(200) NOT NULL,
  ciudad_id   INT NOT NULL,
  FOREIGN KEY (ciudad_id) REFERENCES dim_ciudad(ciudad_id)
);


-- =========================================================
-- DIM CLIENTE
-- =========================================================
-- Esta tabla almacena la información de los clientes.

CREATE TABLE dim_cliente (
  cliente_id INT AUTO_INCREMENT PRIMARY KEY,
  nombre       VARCHAR(80) NOT NULL,
  apellidos    VARCHAR(120) NOT NULL,
  email        VARCHAR(150) UNIQUE,
  fecha_alta   DATE NOT NULL,
  tipo_cliente VARCHAR(20) NOT NULL,
  CHECK (tipo_cliente IN ('Particular','Empresa'))
);


-- =========================================================
-- DIM VEHICULO
-- =========================================================
-- Esta tabla almacena los datos de los vehículos disponibles.
-- Cada vehículo se identifica de forma única mediante la matrícula.

CREATE TABLE dim_vehiculo (
  vehiculo_id INT AUTO_INCREMENT PRIMARY KEY,
  matricula   VARCHAR(12) NOT NULL UNIQUE,
  marca       VARCHAR(60) NOT NULL,
  modelo      VARCHAR(60) NOT NULL,
  categoria   VARCHAR(30) NOT NULL,
  combustible VARCHAR(20) NOT NULL,
  transmision VARCHAR(20) NOT NULL,
  plazas      INT NOT NULL,
  anio        INT NOT NULL,

  CHECK (categoria IN ('Economico','Compacto','SUV','Familiar','Premium','Furgoneta')),
  CHECK (combustible IN ('Gasolina','Diesel','Hibrido','Electrico')),
  CHECK (transmision IN ('Manual','Automatico')),
  CHECK (plazas BETWEEN 2 AND 9),
  CHECK (anio BETWEEN 2000 AND 2030)
);


-- =========================================================
-- DIM TARIFA
-- =========================================================
-- Esta tabla almacena los distintos tipos de tarifas de alquiler.

CREATE TABLE dim_tarifa (
  tarifa_id INT AUTO_INCREMENT PRIMARY KEY,
  nombre    VARCHAR(80) NOT NULL UNIQUE,
  incluye_seguro BOOLEAN NOT NULL,
  incluye_km_ilimitado BOOLEAN NOT NULL,
  precio_dia_base DECIMAL(10,2) NOT NULL,
  CHECK (precio_dia_base >= 0)
);


-- =========================================================
-- TABLA DE HECHOS: FACT_ALQUILERES
-- =========================================================
-- Esta tabla almacena los alquileres realizados
-- Cada fila corresponde a un contrato de alquiler distinto.
-- Se relaciona con todas las tablas de dimensiones mediante
-- claves foráneas, siguiendo un modelo en estrella.

CREATE TABLE fact_alquileres (
  alquiler_id INT AUTO_INCREMENT PRIMARY KEY,
  fecha_id    INT NOT NULL,
  cliente_id  INT NOT NULL,
  vehiculo_id INT NOT NULL,
  tarifa_id   INT NOT NULL,
  sucursal_id INT NOT NULL,

  dias_alquiler INT NOT NULL,
  km_inicial    INT NOT NULL,
  km_final      INT NOT NULL,
  total         DECIMAL(10,2) NOT NULL,

  CONSTRAINT fk_fact_fecha
    FOREIGN KEY (fecha_id) REFERENCES dim_fecha(fecha_id),

  CONSTRAINT fk_fact_cliente
    FOREIGN KEY (cliente_id) REFERENCES dim_cliente(cliente_id),

  CONSTRAINT fk_fact_vehiculo
    FOREIGN KEY (vehiculo_id) REFERENCES dim_vehiculo(vehiculo_id),

  CONSTRAINT fk_fact_tarifa
    FOREIGN KEY (tarifa_id) REFERENCES dim_tarifa(tarifa_id),

  CONSTRAINT fk_fact_sucursal
    FOREIGN KEY (sucursal_id) REFERENCES dim_sucursal(sucursal_id),

  CHECK (dias_alquiler > 0),
  CHECK (km_inicial >= 0),
  CHECK (km_final >= km_inicial),
  CHECK (total >= 0)
);


-- =========================================================
-- CONCLUSIÓN
-- =========================================================
-- En esta primera parte se ha diseñado e implementado una base de
-- datos relacional para una empresa de alquiler de coches
-- utilizando MySQL.
-- El modelo sigue un esquema en estrella, formado por una
-- tabla de hechos (fact_alquileres) y seis tablas de dimensiones.
--
-- Todas las tablas han sido creadas desde cero con el objetivo
-- de practicar y afianzar los conocimientos adquiridos en clase.
-- El diseño se ha realizado de forma manual, sin apoyarse en
-- bases de datos previas, lo que me ha permitido comprender mejor
-- el funcionamiento de las relaciones entre tablas.
--
-- Las tablas de dimensiones almacenan información descriptiva
-- como fechas, clientes, vehículos, tarifas, sucursales y
-- ciudades, mientras que la tabla de hechos recoge los datos
-- numéricos de cada contrato de alquiler.
--
-- Las relaciones entre tablas se han definido mediante claves
-- primarias y foráneas.
--
-- El uso de identificadores autoincrementales y restricciones
-- como UNIQUE y CHECK facilita la inserción de datos y evita
-- errores de consistencia.
--
-- A continuación, se procederá a la inserción de datos en las tablas creadas.
