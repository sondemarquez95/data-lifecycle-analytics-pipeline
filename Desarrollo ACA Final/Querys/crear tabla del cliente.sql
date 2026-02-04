use AseguradorSOAT;

CREATE TABLE VictimasSOAT (
    nombre_victima VARCHAR(255),
    id_victima VARCHAR(36) PRIMARY KEY,
    direccion_victima VARCHAR(255),
    fecha_registro DATE,
    fecha_siniestro DATE,
    estado VARCHAR(50),
    valor_reclamado DECIMAL(10, 2),
    valor_aprobado DECIMAL(10, 2),
    valor_glosado DECIMAL(10, 2),
    departamento_ocurrencia VARCHAR(50),
    municipio_ocurrencia VARCHAR(50),
    fecha_liquidacion DATE,
    ips_reclamante VARCHAR(255),
    nit_ips_reclamante VARCHAR(15),
    estado_reclamacion VARCHAR(50),
    agente_recibe_reclamacion VARCHAR(255),
    id_agente VARCHAR(36),
    observacion_reclamacion TEXT
);


CREATE SCHEMA PARAM

SELECT * FROM AseguradorSOAT.dbo.VictimasSOAT

CREATE TABLE AseguradorSOAT.PARAM.PARAMETROS (

			IDP_PARAMETRO INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
			NOMBRE_TABLA VARCHAR (50),
			NOMBRE_VERTICAL VARCHAR(20),
			NOMBRE_CLIENTE VARCHAR (100),
			PARAMETROS VARCHAR (100),
			VALORES INT,
			OBSERVACION VARCHAR(100)
);
