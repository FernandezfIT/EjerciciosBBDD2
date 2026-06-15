-- Requerimiento 1
 SELECT
    tmp.nombre_tipo_moto AS "Tipo Moto",
    mt.placa AS "Placa",
    mt.color AS "Color",
    mt.modelo AS "Modelo",
    mt.cilindrada  || ' cc' AS "Cilindrada",
    mt.anio_fab AS "Anio Fab.",
    TO_CHAR(mt.valor_arriendo_dia, '$999g999g999') AS "Valor/Dia",
    TO_CHAR(mt.valor_garantia_dia, '$999g999g999') AS "Garantia/Dia",
    TO_CHAR(mt.valor_arriendo_dia +mt.valor_garantia_dia , '$999g999g999') AS "Total/Dia",
    SUBSTR(emp.numrun_emp, 3,1)
    || 
    CASE
        WHEN tmp.nombre_tipo_moto = 'Deportiva' THEN(SUBSTR(emp.apmaterno_emp, 1,1) || SUBSTR(emp.apmaterno_emp, 3,1))
        WHEN tmp.nombre_tipo_moto = 'Naked' THEN(SUBSTR(emp.apmaterno_emp, 2,1) || SUBSTR(emp.apmaterno_emp, -1,1))
        WHEN tmp.nombre_tipo_moto = 'Scooter' THEN(SUBSTR(emp.apmaterno_emp, 1,2))
        WHEN tmp.nombre_tipo_moto = 'Touring'  THEN(SUBSTR(emp.apmaterno_emp, 2,1) || SUBSTR(emp.apmaterno_emp, 3,1))
        WHEN tmp.nombre_tipo_moto = 'Trail Off-Road'  THEN(SUBSTR(emp.apmaterno_emp, 2,1) || SUBSTR(emp.apmaterno_emp, 3,1))
    END
    
    || '@motorent.cl' AS "Correo Encargado"
    
    
FROM motocicleta mt
    JOIN tipo_moto tmp ON tmp.id_tipo_moto = mt.id_tipo_moto
    JOIN empleado emp ON emp.numrun_emp = mt.numrun_emp
ORDER BY
    tmp.nombre_tipo_moto ASC,
    mt.valor_arriendo_dia DESC,
    mt.valor_garantia_dia ASC,
    mt.placa
;


-- Requerimiento 2
Select 
    emp.numrun_emp || '-' || emp.dvrun_emp as RUN,
    emp.appaterno_emp || ' ' || emp.apmaterno_emp || ' ' || emp.pnombre_emp AS "Nombre Completo",
    fecha_contrato AS "Fecha Contrato",
    ec.nombre_estado_civil AS "Estado Civil",
    TO_CHAR(emp.sueldo_base, '$999g999g999') AS "Sueldo Base",
    TO_CHAR((emp.sueldo_base * (porc.porcentaje/100)),'$999g999g999') AS "MONTO BONO 30 ANNOS",
    porc.porcentaje || '%' AS "% SUELDO BASE"


FROM empleado emp
      JOIN estado_civil ec ON ec.id_Estado_civil = emp.id_Estado_civil
      JOIN porc_bonif_annos porc
        ON emp.sueldo_base BETWEEN porc.sueldo_desde AND porc.sueldo_hasta
WHERE
 EXTRACT(YEAR FROM SYSDATE) - EXTRACT(YEAR FROM emp.fecha_contrato)  < 25
ORDER BY
    emp.fecha_contrato,
    emp.appaterno_emp
;

-- Requerimiento 3

-- Se crea la tabla con las columnas que piden los ejercicios
CREATE TABLE hist_arriendo_anual_moto (
    placa           VARCHAR2(20),
    modelo          VARCHAR2(100),
    anno_proceso    NUMBER(4),
    cant_arriendos  NUMBER,
    total_dias      NUMBER,
    CONSTRAINT pk_hist_arriendo_anual_moto PRIMARY KEY (placa, anno_proceso)
);

-- Se insertan en la tabla los datos seleccionados
-- se usan los alias de las columnas, no los de las tablas
INSERT INTO hist_arriendo_anual_moto(
    placa, 
    modelo, 
    anno_proceso, 
    cant_arriendos, 
    total_dias
)

-- Se arma select con los datos solicitados
SELECT 
    ar.placa as PLACA,
    mt.modelo as MODELO,
    Extract(YEAR FROM ar.fecha_ini_arriendo) AS ANNO_PROCESO,
    COUNT(*) AS CANT_ARRIENDOS,
    SUM(ar.dias_solicitados) as TOTAL_DIAS
FROM 
    arriendo_moto ar
    JOIN motocicleta mt ON mt.placa = ar.placa
WHERE
    Extract(YEAR FROM ar.fecha_ini_arriendo) = 2026
GROUP BY
    ar.placa,
    mt.modelo,
    Extract(YEAR FROM ar.fecha_ini_arriendo)
    
;

COMMIT;

-- Requerimiento 4
SELECT
    e.numrun_emp || '-' || e.dvrun_emp AS run,
    e.pnombre_emp
        || CASE WHEN e.snombre_emp IS NOT NULL THEN ' ' || e.snombre_emp ELSE '' END
        || ' ' || e.appaterno_emp
        || ' ' || e.apmaterno_emp AS "Nombre Empleado",
    x.total_arriendos AS "Total Arriendos Mes",
    x.total_arriendos || '%' AS "%Bonif.",
    ROUND(e.sueldo_base * x.total_arriendos / 100) AS "Monto Bonificacion"
FROM empleado e
JOIN (
    SELECT
        mt.numrun_emp,
        COUNT(*) AS total_arriendos
    FROM arriendo_moto ar
    JOIN motocicleta mt
        ON mt.placa = ar.placa
    WHERE EXTRACT(YEAR FROM ar.fecha_ini_arriendo) = EXTRACT(YEAR FROM SYSDATE)
    GROUP BY mt.numrun_emp
    HAVING COUNT(*) > 1
) x
    ON e.numrun_emp = x.numrun_emp
ORDER BY e.appaterno_emp DESC
;
    

