-- Drop the procedure if it already exists
IF OBJECT_ID('SOAT.PoblarHechos', 'P') IS NOT NULL
    DROP PROCEDURE SOAT.PoblarHechos;
GO

CREATE PROCEDURE SOAT.PoblarHechos
    @Resultado INT OUTPUT
AS
BEGIN
    DECLARE @Inicio DATETIME = GETDATE();
    DECLARE @Fin DATETIME;
    DECLARE @Logs VARCHAR(MAX);
    DECLARE @CantRegistros INT;
    DECLARE @Usuario VARCHAR(50) = SYSTEM_USER;

    BEGIN TRY
        INSERT INTO SOAT.FACT_HECHO_SOAT (
            nombre_victima, id_victima, direccion_victima, fecha_registro, fecha_siniestro,
            valor_reclamado, valor_aprobado, valor_glosado, fecha_liquidacion, estado_reclamacion,
            observacion_reclamacion, id_geografia, id_reclamante, id_agente
        )
        SELECT
            V.nombre_victima,
            V.id_victima,
            V.direccion_victima,
            V.fecha_registro,
            V.fecha_siniestro,
            CONVERT(DECIMAL(10, 2), REPLACE(V.valor_reclamado, ',', '.')),
            CONVERT(DECIMAL(10, 2), REPLACE(V.valor_aprobado, ',', '.')),
            CONVERT(DECIMAL(10, 2), REPLACE(V.valor_glosado, ',', '.')),
            V.fecha_liquidacion,
            V.estado_reclamacion,
            V.observacion_reclamacion,
            G.id_geografia,
            R.id_reclamante,
            A.id_agente
        FROM AseguradorSOAT.SOAT.VictimasSOAT V
        INNER JOIN SOAT.DIM_GEOGRAFIA G ON V.departamento_ocurrencia = G.departamento_ocurrencia AND V.municipio_ocurrencia = G.municipio_ocurrencia
        INNER JOIN SOAT.DIM_RECLAMANTE R ON V.ips_reclamante = R.ips_reclamante AND V.nit_ips_reclamante = R.nit_ips_reclamante
        INNER JOIN SOAT.DIM_AGENTE A ON V.agente_recibe_reclamacion = A.agente_recibe_reclamacion;

        SET @Resultado = 1; -- Indica éxito
        SET @Logs = 'Ejecución exitosa';
    END TRY
    BEGIN CATCH
        SET @Resultado = 0; -- Indica error
        SET @Logs = ERROR_MESSAGE();
    END CATCH

    SET @Fin = GETDATE();

    SET @CantRegistros = (SELECT COUNT(*) FROM SOAT.FACT_HECHO_SOAT);

    -- Registrar el log
    EXEC SOAT.RegistrarLogProceso 
        @Paquete = 'PoblarHechos', 
        @Vertical = 'FACT', 
        @Logs = @Logs, 
        @CantRegistros = @CantRegistros, 
        @Inicio = @Inicio, 
        @Fin = @Fin, 
        @Usuario = @Usuario;
END;
GO
