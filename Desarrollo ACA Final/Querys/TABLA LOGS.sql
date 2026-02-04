USE [AseguradorSOAT]
GO


CREATE TABLE [LOGS].[LOG_PROCESOS](
    [ID] [int] IDENTITY(1,1) NOT NULL,
      [PAQUETE] VARCHAR (100),
     VERTICAL VARCHAR (50),
    [LOGS] [varchar](MAX) NULL,
    [CANT_REGISTROS] [int] NULL,
    [INICIO] [datetime] NULL,
    [FIN] [datetime] NULL,
     USUARIO VARCHAR (50));
