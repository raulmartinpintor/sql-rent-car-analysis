-- =========================================================
-- ANALISIS EXPLORATORIO EN SQL
-- En este archivo voy a ejecutar consultas con joins, agregaciones, CTEs,
-- ventanas, CASE, subqueries, view y funcion para extraer
-- insights de negocio.
-- =========================================================

-- =========================================================
-- 1) CONSULTAS BASICAS / AGREGACION
-- Estas consultas sirven para entender la información que tengo en las tablas.
-- ========================================================= 

-- Numero total de alquileres registrados
SELECT COUNT(*) AS total_alquileres
FROM fact_alquileres;


-- Numero total de clientes
SELECT COUNT(*) AS total_clientes
FROM dim_cliente;


-- Numero de vehiculos por categoria
SELECT
  categoria,
  COUNT(*) AS num_vehiculos
FROM dim_vehiculo
GROUP BY categoria
ORDER BY num_vehiculos DESC;


-- Numero de alquileres por tipo de cliente
SELECT
  c.tipo_cliente,
  COUNT(*) AS num_alquileres
FROM fact_alquileres a
JOIN dim_cliente c ON a.cliente_id = c.cliente_id
GROUP BY c.tipo_cliente;


-- Ingresos totales del negocio
SELECT
  SUM(total) AS ingresos_totales
FROM fact_alquileres;

-- Ingreso medio por alquiler
SELECT
  ROUND(AVG(total), 2) AS media_por_alquiler
FROM fact_alquileres;


-- Resultados generales: numero alquileres, 
-- ingresos totales , precio medio por alquiler y dias medios de alquiler
SELECT
  COUNT(*) AS num_alquileres,
  SUM(total) AS ingresos_totales,
  AVG(total) AS precio_medio,
  AVG(dias_alquiler) AS dias_medios
FROM fact_alquileres;



-- =========================================================
-- 2) Comprobar cuantas filas hay en cada tabla
-- =========================================================
SELECT 'dim_fecha' AS tabla, COUNT(*) AS filas FROM dim_fecha
UNION ALL SELECT 'dim_ciudad', COUNT(*) FROM dim_ciudad
UNION ALL SELECT 'dim_sucursal', COUNT(*) FROM dim_sucursal
UNION ALL SELECT 'dim_cliente', COUNT(*) FROM dim_cliente
UNION ALL SELECT 'dim_vehiculo', COUNT(*) FROM dim_vehiculo
UNION ALL SELECT 'dim_tarifa', COUNT(*) FROM dim_tarifa
UNION ALL SELECT 'fact_alquileres', COUNT(*) FROM fact_alquileres;



-- =========================================================
-- 3) JOINS
-- =========================================================

-- 3.1) INNER JOIN 
-- Insight: ver en detalle toda la información de cada cliente.

SELECT
  a.alquiler_id,
  f.fecha,
  c.nombre AS cliente_nombre,
  c.apellidos AS cliente_apellidos,
  c.tipo_cliente,
  v.marca, v.modelo, v.categoria, v.combustible,
  t.nombre AS tarifa,
  s.nombre AS sucursal,
  ci.nombre AS ciudad,
  a.dias_alquiler,
  (a.km_final - a.km_inicial) AS km_recorridos,
  a.total
FROM fact_alquileres a
INNER JOIN dim_fecha f     ON a.fecha_id = f.fecha_id
INNER JOIN dim_cliente c   ON a.cliente_id = c.cliente_id
INNER JOIN dim_vehiculo v  ON a.vehiculo_id = v.vehiculo_id
INNER JOIN dim_tarifa t    ON a.tarifa_id = t.tarifa_id
INNER JOIN dim_sucursal s  ON a.sucursal_id = s.sucursal_id
INNER JOIN dim_ciudad ci   ON s.ciudad_id = ci.ciudad_id
ORDER BY a.alquiler_id
LIMIT 20;


-- 3.2) LEFT JOIN Detectar sucursales sin alquileres
-- Insight:
-- Gracias al LEFT JOIN se muestran todas las sucursales,
-- incluso aquellas que no tienen alquileres, de esta forma
-- podemos identificar sucursales con 0 ingresos.

-- Inserto una sucursal SIN alquileres asociados para probarlo
INSERT INTO dim_sucursal (nombre, direccion, ciudad_id)
VALUES ('Sucursal Prueba Sin Alquileres', 'Calle Prueba 123', 1);

-- Usando esta consulta le digo a SQL que me muestre todas las sucursales aunque no tengan filas relacionadas en fact_alquileres

SELECT
  s.sucursal_id,
  s.nombre AS sucursal,
  ci.nombre AS ciudad,
  COUNT(a.alquiler_id) AS num_alquileres,
  SUM(a.total) AS ingresos
FROM dim_sucursal s
INNER JOIN dim_ciudad ci ON s.ciudad_id = ci.ciudad_id
LEFT JOIN fact_alquileres a ON a.sucursal_id = s.sucursal_id
GROUP BY s.sucursal_id, s.nombre, ci.nombre
ORDER BY ingresos DESC;

-- Borro la sucursal de prueba creada para el LEFT JOIN
DELETE FROM dim_sucursal
WHERE sucursal_id = 46; -- EL id lo miramos antes a traves de un SELECT

-- ---------------------------------------------------------
-- 3.3) INNER JOIN
-- ---------------------------------------------------------
-- Podemos ver depende del año y tipo de cliente cuantos alquileres se realizan y los ingresos generados.
-- Insight:
-- Permite ver que tipo de cliente (particular o empresa)
-- realiza mas alquileres y genera mas ingresos con el tiempo.

SELECT
  YEAR(f.fecha) AS año,
  c.tipo_cliente,
  COUNT(a.alquiler_id) AS num_alquileres,
  ROUND(SUM(a.total), 2) AS ingresos
FROM fact_alquileres a
INNER JOIN dim_fecha f   ON a.fecha_id = f.fecha_id
INNER JOIN dim_cliente c ON a.cliente_id = c.cliente_id
GROUP BY YEAR(f.fecha), c.tipo_cliente
ORDER BY año, ingresos DESC;


-- =========================================================
-- 4) FUNCIONES DE FECHA 
-- =========================================================

-- Ver los ingresos y alquileres por mes/año
-- Insight: 
-- Podemos ver los meses y en que años se alquilas mas vehiculos.
SELECT
  f.anio,
  f.mes,
  COUNT(*) AS alquileres,
  SUM(a.total) AS ingresos,
  AVG(a.total) AS ticket_medio
FROM fact_alquileres a
JOIN dim_fecha f ON a.fecha_id = f.fecha_id
GROUP BY f.anio, f.mes
ORDER BY f.anio, f.mes;


-- Comparar fecha actual con fechas de alquiler
-- Insight:
-- Permite saber cuantos dias han pasado desde cada alquiler respecto a la fecha actual.
SELECT
  a.alquiler_id,
  f.fecha,
  DATEDIFF(CURDATE(), f.fecha) AS dias_desde_alquiler
FROM fact_alquileres a
JOIN dim_fecha f ON a.fecha_id = f.fecha_id;


-- =========================================================
-- 5) CASE
-- =========================================================

-- Análisis del nivel de gasto de los clientes
-- Insight:
-- Permite clasificar los alquileres segun su importe para
-- identificar operaciones de bajo, medio y alto valor.
-- ---------------------------------------------------------
SELECT
  a.alquiler_id,
  a.total,
  CASE
    WHEN a.total < 100 THEN 'Bajo'
    WHEN a.total BETWEEN 100 AND 300 THEN 'Medio'
    ELSE 'Alto'
  END AS nivel_importe,
  a.dias_alquiler
FROM fact_alquileres a
ORDER BY a.total DESC;


-- clasificacion del alquiler segun duracion (PARTE 1)
-- Insight:
-- Permite identificar si el negocio se apoya mas en alquileres
-- puntuales o en alquileres de varios dias.

SELECT
  alquiler_id,
  dias_alquiler,
  CASE
    WHEN dias_alquiler = 1 THEN 'Un dia'
    WHEN dias_alquiler BETWEEN 2 AND 5 THEN 'Corto plazo'
    ELSE 'Largo plazo'
  END AS tipo_alquiler
FROM fact_alquileres
ORDER BY dias_alquiler DESC
LIMIT 30;

-- Tras realizar dicho análisis, me gustaria agrupar los resultados para ello: (PARTE 2)
-- Insight:
-- Permite ver cuantos alquileres son cortos, medios o largos,
-- y ver en qué hay mas demanda.
SELECT
  CASE
    WHEN dias_alquiler = 1 THEN 'Corto'
    WHEN dias_alquiler BETWEEN 2 AND 5 THEN 'Medio'
    ELSE 'Largo'
  END AS tipo_alquiler,
  COUNT(*) AS num_alquileres
FROM fact_alquileres
GROUP BY
  CASE
    WHEN dias_alquiler = 1 THEN 'Corto'
    WHEN dias_alquiler BETWEEN 2 AND 5 THEN 'Medio'
    ELSE 'Largo'
  END
ORDER BY num_alquileres DESC;


-- =========================================================
-- 6) CAST
-- =========================================================

-- convierto el total a entero.
-- Permite ver los importes sin decimales, algo util para informes y cifras rápidamente.
SELECT
  alquiler_id,
  total,
  CAST(total AS SIGNED) AS total_entero
FROM fact_alquileres
ORDER BY alquiler_id
LIMIT 15;



-- =========================================================
-- 7) SUBCONSULTA
-- =========================================================

-- clientes por encima del gasto medio (la media es 304.19)
-- Insight: identificar clientes VIP para mejorar el precio de futuros alquileres.

SELECT
  a.alquiler_id,
  CONCAT(c.nombre, ' ', c.apellidos) AS cliente,
  a.total
FROM fact_alquileres a
JOIN dim_cliente c ON a.cliente_id = c.cliente_id
WHERE a.total > (
  SELECT AVG(total)
  FROM fact_alquileres
)
ORDER BY a.total DESC;


-- Vehiculos mas alquilados que la media
-- Insight:
-- Muestra los vehiculos más alquilados por la gente, de esta forma podemos comprar 
-- nuevos vehículos similares o aumentar la flota de estos modelos.

SELECT
  v.marca,
  v.modelo,
  COUNT(*) AS num_alquileres
FROM dim_vehiculo v
JOIN fact_alquileres a ON a.vehiculo_id = v.vehiculo_id
GROUP BY v.vehiculo_id, v.marca, v.modelo
HAVING COUNT(*) > (
  SELECT COUNT(*) / COUNT(DISTINCT vehiculo_id)
  FROM fact_alquileres
)
ORDER BY num_alquileres DESC;



-- =========================================================
-- 8) CTE (WITH)
-- =========================================================

-- ingresos por ciudad y ranking
-- Insight: Saber en que ciudades se generan más ingresos.

WITH ingresos_ciudad AS (
  SELECT
    ci.ciudad_id,
    ci.nombre AS ciudad,
    SUM(a.total) AS ingresos,
    COUNT(*) AS alquileres
  FROM fact_alquileres a
  JOIN dim_sucursal s ON a.sucursal_id = s.sucursal_id
  JOIN dim_ciudad ci ON s.ciudad_id = ci.ciudad_id
  GROUP BY ci.ciudad_id, ci.nombre
)
SELECT
  ciudad,
  ingresos,
  alquileres,
  ROUND((ingresos / alquileres), 2) AS alquiler_medio_ciudad
FROM ingresos_ciudad
ORDER BY ingresos DESC;


-- =========================================================
-- 9) CTEs ENCADENADAS (WITH ... , ...)
-- =========================================================

-- Insight: Permite ver que combinaciones de categoria y tarifa generan mas ingresos
-- y tienen mas demanda, para ajustar precios o promocionar tarifas.


-- en la primera CTE (base) se unen las tablas necesarias para obtener los datos,
-- en la segunda CTE (agg) se agrupan los datos por categoria y tarifa.
WITH base AS (
  SELECT
    a.total,
    a.dias_alquiler,
    v.categoria,
    t.nombre AS tarifa
  FROM fact_alquileres a
  JOIN dim_vehiculo v ON a.vehiculo_id = v.vehiculo_id
  JOIN dim_tarifa t   ON a.tarifa_id = t.tarifa_id
),
agg AS (
  SELECT
    categoria,
    tarifa,
    COUNT(*) AS alquileres,
    SUM(total) AS ingresos,
    AVG(dias_alquiler) AS dias_medios
  FROM base
  GROUP BY categoria, tarifa
)
SELECT * FROM agg
ORDER BY ingresos DESC, alquileres DESC;

-- =========================================================
-- 10) FUNCIONES VENTANA (OVER PARTITION BY)
-- =========================================================

-- ranking de ingresos
-- Insight: podemos ver un ranking de las sucursales que generan mas ingresos.

SELECT
  s.sucursal_id,
  s.nombre AS sucursal,
  SUM(a.total) AS ingresos,
  RANK() OVER (ORDER BY SUM(a.total) DESC) AS ranking_ingresos
FROM fact_alquileres a
JOIN dim_sucursal s ON a.sucursal_id = s.sucursal_id
GROUP BY s.sucursal_id, s.nombre
ORDER BY ranking_ingresos;


-- clientes que alquilan los vehículos más caros
-- Insight: podemos saber que clientes son los que alquilan los vehículos más caros o más 
-- seguidamente.

SELECT
  a.alquiler_id,
  CONCAT(c.nombre, ' ', c.apellidos) AS cliente,
  a.total,
  DENSE_RANK() OVER (ORDER BY a.total DESC) AS ranking_importe
FROM fact_alquileres a
JOIN dim_cliente c ON a.cliente_id = c.cliente_id
ORDER BY ranking_importe
LIMIT 20;


-- =========================================================
-- 11) VIEW
-- =========================================================

-- ver que ciudades generan mas ingresos
-- Insight: Permite comparar el rendimiento de cada ciudad en numero de alquileres,
-- ingresos y uso medio de los vehiculos para poder tomar decisiones de expansión o ajustar
-- la cantidad de vehículos.

DROP VIEW IF EXISTS vw_resumen_ciudad;
CREATE VIEW vw_resumen_ciudad AS
SELECT
  ci.nombre AS ciudad,
  COUNT(a.alquiler_id) AS alquileres,
  SUM(a.total) AS ingresos,
  ROUND(AVG(a.total), 2) AS ticket_medio,
  ROUND(AVG(a.km_final - a.km_inicial), 0) AS km_medios
FROM fact_alquileres a
JOIN dim_sucursal s ON a.sucursal_id = s.sucursal_id
JOIN dim_ciudad ci ON s.ciudad_id = ci.ciudad_id
GROUP BY ci.nombre;

-- Para poder usar la vista se hace un select como a cualquier otra tabla.

SELECT * FROM vw_resumen_ciudad
ORDER BY ingresos DESC;


-- =========================================================
-- 12) FUNCTION
-- =========================================================


-- Esta funcion sirve para calcular el precio estimado de un
-- alquiler en funcion de la tarifa seleccionada y el numero
-- de dias de alquiler.

-- Insight:
-- Permite calcular de forma rapida el precio estimado de un alquiler
-- segun tarifa y duracion.

DROP FUNCTION IF EXISTS fn_total_estimado;
DELIMITER $$

CREATE FUNCTION fn_total_estimado(p_tarifa_id INT, p_dias INT)
RETURNS DECIMAL(10,2)
READS SQL DATA
BEGIN
  RETURN (
    SELECT precio_dia_base * p_dias
    FROM dim_tarifa
    WHERE tarifa_id = p_tarifa_id
  );
END$$

DELIMITER ;

-- ejemplo suponiendo que el cliente elige la tarifa 1 durante 5 dias
SELECT fn_total_estimado(1, 5) AS total_estimado;


-- =========================================================
-- 13) RESULTADO FINAL - Tabla resumen con metricas importantes
-- =========================================================


-- Crear una vista con metricas por ciudad (alquileres, ingresos, media),
-- y calcular el porcentaje sobre el total usando una subconsulta.

-- borra la vista si ya existe
DROP VIEW IF EXISTS vw_resumen_final;

-- creamos la vista para guardar en ella el resultado final
CREATE VIEW vw_resumen_final AS
WITH ciudad_datos AS (
  -- creo una cte para agrupar por metricas por ciudad y luego ya si hago la vista final.
  SELECT
    ci.nombre AS ciudad,
    COUNT(a.alquiler_id) AS alquileres,
    SUM(a.total) AS ingresos,
    ROUND(AVG(a.total), 2) AS alquiler_medio
  FROM fact_alquileres a
  JOIN dim_sucursal s ON a.sucursal_id = s.sucursal_id
  JOIN dim_ciudad ci ON s.ciudad_id = ci.ciudad_id
  GROUP BY ci.nombre
)

SELECT
  c.ciudad,
  c.alquileres,
  c.ingresos,
  c.alquiler_medio,
  -- Porcentaje del total de ingresos que aporta cada ciudad (subconsulta)
  ROUND(
    100 * c.ingresos / (SELECT SUM(ingresos) FROM ciudad_datos),
    2
  ) AS pct_ingresos_total,
  -- Ranking por ingresos (sin saltos en empates)
  DENSE_RANK() OVER (ORDER BY c.ingresos DESC) AS ranking_ciudad
FROM ciudad_datos c;


SELECT *
FROM vw_resumen_final
ORDER BY ranking_ciudad, ingresos DESC;



-- ---------------------------------------------------------
-- CONCLUSIONES DE NEGOCIO
-- ---------------------------------------------------------
-- 1) Barcelona, Valencia y Madrid son las ciudades que mas ingresos generan,
--    por lo que son las mas importantes para el negocio.

-- 2) Algunas ciudades tienen pocos alquileres pero un alquiler medio alto,
--    lo que indica que los clientes alquilan durante mas dias
--    o utilizan vehiculos de gama media-alta.

-- 3) Otras ciudades aportan muy poco al total de ingresos, como Salamanca,
--    Logrono y Burgos, por lo que se puede estudiar si conviene mantenerlas
--    o realizar cambios en precios o estrategia.

-- 4) Este resumen permite ver rapidamente donde se gana mas dinero
--    y donde existe margen de mejora.
-- ---------------------------------------------------------



-- =========================================================
-- CONCLUSIÓN
-- =========================================================

-- En este fichero se ha realizado el analisis exploratorio de la base de datos
-- mediante consultas SQL, joins, agregaciones, CTEs, funciones ventana, vistas
-- y funciones.
--
-- El objetivo ha sido entender los datos y obtener informacion util para el
-- negocio, como ingresos, comportamiento de clientes y rendimiento por ciudad.
