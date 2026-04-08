# 🚗 SQL - Análisis de Base de Datos de Alquiler de Coches

## 📌 Descripción

Proyecto de diseño, implementación y análisis de una base de datos relacional para un negocio ficticio de alquiler de vehículos.

El objetivo es construir un modelo de datos completo y extraer información relevante mediante consultas SQL orientadas a negocio.

---

## 🛠️ Tecnologías utilizadas

- SQL (MySQL)
- MySQL Workbench

---

## 📂 Estructura del proyecto

- 01_schema.sql   (Diseño del esquema - DDL)
- 02_data.sql     (Carga y manipulación de datos - DML)
- 03_eda.sql      (Análisis exploratorio - EDA)
- modelo.png      (Diagrama entidad-relación)
- README.md

---

## 🗂️ Modelado de datos

Base de datos diseñada con un modelo en estrella:

- Tabla de hechos:
  - fact_alquileres

- Tablas de dimensiones:
  - dim_fecha
  - dim_ciudad
  - dim_sucursal
  - dim_cliente
  - dim_vehiculo
  - dim_tarifa

Incluye:
- Primary Keys y Foreign Keys
- Constraints (NOT NULL, UNIQUE)
- Modelo normalizado y orientado a análisis

---

## 📊 Modelo de datos

![modelo](modelo.png)

---

## 📊 Análisis realizado

Consultas SQL avanzadas utilizando:

- Agregaciones: COUNT, SUM, AVG  
- JOINs (INNER, LEFT)  
- Funciones de fecha (YEAR, MONTH, DATEDIFF)  
- CASE y CAST  
- Subconsultas y CTEs  
- Funciones ventana (RANK, DENSE_RANK)  
- Creación de vistas y funciones  

---

## 📈 Resultados

Creación de una vista final (`vw_resumen_final`) que permite:

- Analizar ingresos por ciudad  
- Identificar ubicaciones más rentables  
- Evaluar el rendimiento del negocio  
- Obtener métricas clave como:
  - Ingresos totales
  - Número de alquileres
  - Ranking de ciudades

---

## 🚀 Objetivo

Aplicar un flujo completo de trabajo en SQL:

- Diseño de base de datos (DDL)  
- Manipulación de datos (DML)  
- Análisis de datos (EDA)  