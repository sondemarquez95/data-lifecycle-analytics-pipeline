USE AseguradorSOAT
GO

/****** Object: StoredProcedure [ANALITICA].[RegistrarLogProceso]    Script Date: 06/26/2024 11:53:59 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE SOAT.RegistrarLogProceso
(
    @Paquete VARCHAR(100),
    @Vertical VARCHAR(50),
    @Logs VARCHAR(MAX),
    @CantRegistros INT,
    @Inicio DATETIME,
    @Fin DATETIME,
    @Usuario VARCHAR(50)
)
AS
BEGIN
    -- Registrar el log
    INSERT INTO LOGS.LOG_PROCESOS (Paquete, Vertical, Logs, CANT_REGISTROS, Inicio, Fin, Usuario)
    VALUES (@Paquete, @Vertical, @Logs, @CantRegistros, @Inicio, @Fin, @Usuario)
END
GO
