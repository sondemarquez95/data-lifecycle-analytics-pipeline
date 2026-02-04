-- Drop the procedure if it already exists
IF OBJECT_ID('SOAT.PoblarDimensiones', 'P') IS NOT NULL
    DROP PROCEDURE SOAT.PoblarDimensiones;
GO

CREATE PROCEDURE SOAT.PoblarDimensiones
    @Resultado INT OUTPUT
AS
BEGIN
    DECLARE @Inicio DATETIME = GETDATE();
    DECLARE @Fin DATETIME;
    DECLARE @Logs VARCHAR(MAX);
    DECLARE @CantRegistros INT;
    DECLARE @Usuario VARCHAR(50) = SYSTEM_USER;

    BEGIN TRY
        -- Verificar y eliminar índice único temporal en SOAT.DIM_GEOGRAFIA si existe
        IF EXISTS (SELECT name FROM sys.indexes WHERE name = 'idx_temp_geografia' AND object_id = OBJECT_ID('SOAT.DIM_GEOGRAFIA'))
        BEGIN
            DROP INDEX idx_temp_geografia ON SOAT.DIM_GEOGRAFIA;
        END

        -- Crear índice único temporalmente para eliminar duplicados en SOAT.DIM_GEOGRAFIA
        CREATE UNIQUE INDEX idx_temp_geografia ON SOAT.DIM_GEOGRAFIA (departamento_ocurrencia, municipio_ocurrencia);

        -- Eliminar duplicados en SOAT.DIM_GEOGRAFIA
        WITH CTE AS (
            SELECT *,
                   ROW_NUMBER() OVER (PARTITION BY departamento_ocurrencia, municipio_ocurrencia ORDER BY id_geografia) AS rn
            FROM SOAT.DIM_GEOGRAFIA
        )
        DELETE FROM CTE WHERE rn > 1;

        -- Eliminar índice único temporal
        DROP INDEX idx_temp_geografia ON SOAT.DIM_GEOGRAFIA;

        -- Poblar SOAT.DIM_GEOGRAFIA sin duplicados
        INSERT INTO SOAT.DIM_GEOGRAFIA (departamento_ocurrencia, municipio_ocurrencia)
        SELECT DISTINCT departamento_ocurrencia, municipio_ocurrencia
        FROM AseguradorSOAT.SOAT.VictimasSOAT V
        WHERE NOT EXISTS (
            SELECT 1 
            FROM SOAT.DIM_GEOGRAFIA G
            WHERE V.departamento_ocurrencia = G.departamento_ocurrencia 
            AND V.municipio_ocurrencia = G.municipio_ocurrencia
        );

        -- Verificar y eliminar índice único temporal en SOAT.DIM_RECLAMANTE si existe
        IF EXISTS (SELECT name FROM sys.indexes WHERE name = 'idx_temp_reclamante' AND object_id = OBJECT_ID('SOAT.DIM_RECLAMANTE'))
        BEGIN
            DROP INDEX idx_temp_reclamante ON SOAT.DIM_RECLAMANTE;
        END

        -- Crear índice único temporalmente para eliminar duplicados en SOAT.DIM_RECLAMANTE
        CREATE UNIQUE INDEX idx_temp_reclamante ON SOAT.DIM_RECLAMANTE (ips_reclamante, nit_ips_reclamante);

        -- Eliminar duplicados en SOAT.DIM_RECLAMANTE
        WITH CTE AS (
            SELECT *,
                   ROW_NUMBER() OVER (PARTITION BY ips_reclamante, nit_ips_reclamante ORDER BY id_reclamante) AS rn
            FROM SOAT.DIM_RECLAMANTE
        )
        DELETE FROM CTE WHERE rn > 1;

        -- Eliminar índice único temporal
        DROP INDEX idx_temp_reclamante ON SOAT.DIM_RECLAMANTE;

        -- Poblar SOAT.DIM_RECLAMANTE sin duplicados
        INSERT INTO SOAT.DIM_RECLAMANTE (ips_reclamante, nit_ips_reclamante)
        SELECT DISTINCT ips_reclamante, nit_ips_reclamante
        FROM AseguradorSOAT.SOAT.VictimasSOAT V
        WHERE NOT EXISTS (
            SELECT 1 
            FROM SOAT.DIM_RECLAMANTE R
            WHERE V.ips_reclamante = R.ips_reclamante 
            AND V.nit_ips_reclamante = R.nit_ips_reclamante
        );

        -- Verificar y eliminar índice único temporal en SOAT.DIM_AGENTE si existe
        IF EXISTS (SELECT name FROM sys.indexes WHERE name = 'idx_temp_agente' AND object_id = OBJECT_ID('SOAT.DIM_AGENTE'))
        BEGIN
            DROP INDEX idx_temp_agente ON SOAT.DIM_AGENTE;
        END

        -- Crear índice único temporalmente para eliminar duplicados en SOAT.DIM_AGENTE
        CREATE UNIQUE INDEX idx_temp_agente ON SOAT.DIM_AGENTE (agente_recibe_reclamacion);

        -- Eliminar duplicados en SOAT.DIM_AGENTE
        WITH CTE AS (
            SELECT *,
                   ROW_NUMBER() OVER (PARTITION BY agente_recibe_reclamacion ORDER BY id_agente) AS rn
            FROM SOAT.DIM_AGENTE
        )
        DELETE FROM CTE WHERE rn > 1;

        -- Eliminar índice único temporal
        DROP INDEX idx_temp_agente ON SOAT.DIM_AGENTE;

        -- Poblar SOAT.DIM_AGENTE sin duplicados
        INSERT INTO SOAT.DIM_AGENTE (agente_recibe_reclamacion)
        SELECT DISTINCT agente_recibe_reclamacion
        FROM AseguradorSOAT.SOAT.VictimasSOAT V
        WHERE NOT EXISTS (
            SELECT 1 
            FROM SOAT.DIM_AGENTE A
            WHERE V.agente_recibe_reclamacion = A.agente_recibe_reclamacion
        );

        -- Verificar y eliminar restricciones únicas permanentes si existen antes de crearlas
        IF EXISTS (SELECT * FROM sys.key_constraints WHERE name = 'UQ_DIM_GEOGRAFIA')
        BEGIN
            ALTER TABLE SOAT.DIM_GEOGRAFIA DROP CONSTRAINT UQ_DIM_GEOGRAFIA;
        END

        IF EXISTS (SELECT * FROM sys.key_constraints WHERE name = 'UQ_DIM_RECLAMANTE')
        BEGIN
            ALTER TABLE SOAT.DIM_RECLAMANTE DROP CONSTRAINT UQ_DIM_RECLAMANTE;
        END

        IF EXISTS (SELECT * FROM sys.key_constraints WHERE name = 'UQ_DIM_AGENTE')
        BEGIN
            ALTER TABLE SOAT.DIM_AGENTE DROP CONSTRAINT UQ_DIM_AGENTE;
        END

        -- Agregar restricciones únicas permanentes
        ALTER TABLE SOAT.DIM_GEOGRAFIA
        ADD CONSTRAINT UQ_DIM_GEOGRAFIA UNIQUE (departamento_ocurrencia, municipio_ocurrencia);

        ALTER TABLE SOAT.DIM_RECLAMANTE
        ADD CONSTRAINT UQ_DIM_RECLAMANTE UNIQUE (ips_reclamante, nit_ips_reclamante);

        ALTER TABLE SOAT.DIM_AGENTE
        ADD CONSTRAINT UQ_DIM_AGENTE UNIQUE (agente_recibe_reclamacion);

        SET @Resultado = 1; -- Indica éxito
        SET @Logs = 'Ejecución exitosa';
    END TRY
    BEGIN CATCH
        SET @Resultado = 0; -- Indica error
        SET @Logs = ERROR_MESSAGE();
    END CATCH

    SET @Fin = GETDATE();

    SET @CantRegistros = (
        SELECT COUNT(*) FROM SOAT.DIM_GEOGRAFIA
    ) + (
        SELECT COUNT(*) FROM SOAT.DIM_RECLAMANTE
    ) + (
        SELECT COUNT(*) FROM SOAT.DIM_AGENTE
    );

    -- Registrar el log
    EXEC SOAT.RegistrarLogProceso 
        @Paquete = 'PoblarDimensiones', 
        @Vertical = 'DIM', 
        @Logs = @Logs, 
        @CantRegistros = @CantRegistros, 
        @Inicio = @Inicio, 
        @Fin = @Fin, 
        @Usuario = @Usuario;
END;
GO
