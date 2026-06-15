DECLARE
    -- Variables de uso de la Query --
    v_nombre                empleado.nombre_emp%Type;
    v_apellido_paterno      empleado.appaterno_emp%Type;
    v_apellido_materno      empleado.apmaterno_emp%Type;
    v_rut                   empleado.numrut_emp%Type;
    v_dv                    empleado.dvrut_emp%Type;
    v_sueldo                NUMERIC(12);
    
    -- Variables del Negocio --
    v_valor_bono            NUMERIC(10);
    
BEGIN
        -- Búsqueda de Información --
    SELECT 
        empleado.nombre_emp,
        empleado.appaterno_emp,
        empleado.apmaterno_emp,
        empleado.numrut_emp,
        empleado.dvrut_emp,
        empleado.sueldo_emp
        
    INTO
        v_nombre
        ,v_apellido_paterno
        ,v_apellido_materno
        ,v_rut
        ,v_dv
        ,v_sueldo
    
    FROM empleado
    WHERE
        empleado.numrut_emp = 11846972 -- 18560875
    ;
    
    -- Logica de Negocio --
    v_valor_bono := ROUND(v_sueldo * 0.4);
    
    -- Mensaje de salida --
        DBMS_OUTPUT.PUT_LINE('DATOS CALCULO BONIFICACION EXTRA DEL 40% DEL SUELDO');
        DBMS_OUTPUT.PUT_LINE('Nombre Empleado: ' || v_nombre || ' ' || v_apellido_paterno || ' ' || v_apellido_materno );
        DBMS_OUTPUT.PUT_LINE('RUN: ' || v_rut || '-' || v_dv );
        DBMS_OUTPUT.PUT_LINE('Sueldo: ' || v_sueldo);
        DBMS_OUTPUT.PUT_LINE('Bonificación Extra: ' || v_valor_bono);


END
;