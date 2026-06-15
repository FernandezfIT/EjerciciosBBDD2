DECLARE
    -- Variables de uso de la Query --
    v_nombre                cliente.nombre_cli%Type;
    v_apellido_paterno      cliente.appaterno_cli%Type;
    v_apellido_materno      cliente.apmaterno_cli%Type;
    v_rut                   cliente.numrut_cli%Type;
    v_dv                    cliente.dvrut_cli%Type;
    v_renta                 NUMERIC(12);
    v_id_estado_civil       cliente.id_estcivil%Type;
    
    v_est_civil             estado_civil.desc_estcivil%Type;
    
    -- Variables del Negocio --

BEGIN
        -- Búsqueda de Información --
        SELECT
            cliente.nombre_cli,
            cliente.appaterno_cli,
            cliente.apmaterno_cli,
            cliente.numrut_cli,
            cliente.dvrut_cli,
            cliente.renta_cli,
            cliente.id_estcivil
        INTO
            v_nombre
            ,v_apellido_paterno
            ,v_apellido_materno
            ,v_rut
            ,v_dv
            ,v_renta
            ,v_id_estado_civil   
        FROM cliente       
        WHERE
             --cliente.numrut_cli = 12487147
             cliente.numrut_cli = 12861354
             -- cliente.numrut_cli = 13050258
        ;
        SELECT
            estado_civil.desc_estcivil
        INTO
            v_est_civil
        FROM estado_civil
        WHERE
            estado_civil.id_estcivil = v_id_estado_civil
        
        ;
    -- Logica de Negocio --

    
    -- Mensaje de salida --
        DBMS_OUTPUT.PUT_LINE('DATOS DEL CLIENTE');
        DBMS_OUTPUT.PUT_LINE('-----------------');
        DBMS_OUTPUT.PUT_LINE('Nombre: '||v_nombre||' '||v_apellido_paterno||' '||v_apellido_materno );
        DBMS_OUTPUT.PUT_LINE('RUN: '||v_rut||'-'||v_dv);
        DBMS_OUTPUT.PUT_LINE('Estado Civil: '||v_est_civil);
        DBMS_OUTPUT.PUT_LINE('Renta: '|| TO_CHAR(v_renta, '$999g999g999'));        

END
;