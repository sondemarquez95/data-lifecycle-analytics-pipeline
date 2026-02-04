
USE AseguradorSOAT

CREATE TABLE [SOAT].[VictimasSOAT](
	[nombre_victima] [varchar](max) NULL,
	[id_victima] [varchar](max) NULL,
	[direccion_victima] [varchar](max) NULL,
	[fecha_registro] [datetime] NULL,
	[fecha_siniestro] [datetime] NULL,
	[estado] [varchar](max) NULL,
	[valor_reclamado] [float] NULL,
	[valor_aprobado] [float] NULL,
	[valor_glosado] [float] NULL,
	[departamento_ocurrencia] [varchar](max) NULL,
	[municipio_ocurrencia] [varchar](max) NULL,
	[fecha_liquidacion] [datetime] NULL,
	[ips_reclamante] [varchar](max) NULL,
	[nit_ips_reclamante] [varchar](max) NULL,
	[estado_reclamacion] [varchar](max) NULL,
	[agente_recibe_reclamacion] [varchar](max) NULL,
	[id_agente] [varchar](max) NULL,
	[observacion_reclamacion] [varchar](max) NULL
)