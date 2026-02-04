-- Crear la tabla DIM_GEOGRAFIA
CREATE TABLE DIM_GEOGRAFIA (
    id_geografia INT PRIMARY KEY IDENTITY (1,1) NOT NULL ,
    departamento_ocurrencia VARCHAR(255),
    municipio_ocurrencia VARCHAR(255)
);

-- Crear la tabla DIM_RECLAMANTE
CREATE TABLE DIM_RECLAMANTE (
    id_reclamante INT PRIMARY KEY IDENTITY (1,1) NOT NULL,
    ips_reclamante VARCHAR(255),
    nit_ips_reclamante VARCHAR(20)
);

-- Crear la tabla DIM_AGENTE
CREATE TABLE DIM_AGENTE (
    id_agente INT PRIMARY KEY IDENTITY (1,1) NOT NULL,
    agente_recibe_reclamacion VARCHAR(255)
);

-- Crear la tabla FACT_HECHO_SOAT
CREATE TABLE FACT_HECHO_SOAT (
    id_fact INT PRIMARY KEY IDENTITY (1,1) NOT NULL,
    nombre_victima VARCHAR(255),
    id_victima VARCHAR(255),
    direccion_victima VARCHAR(255),
    fecha_registro DATETIME,
    fecha_siniestro DATETIME,
    valor_reclamado DECIMAL(10, 2),
    valor_aprobado DECIMAL(10, 2),
    valor_glosado DECIMAL(10, 2),
    fecha_liquidacion DATETIME,
    estado_reclamacion VARCHAR(50),
    observacion_reclamacion TEXT,
    id_geografia INT,
    id_reclamante INT,
    id_agente INT,
    FOREIGN KEY (id_geografia) REFERENCES DIM_GEOGRAFIA(id_geografia),
    FOREIGN KEY (id_reclamante) REFERENCES DIM_RECLAMANTE(id_reclamante),
    FOREIGN KEY (id_agente) REFERENCES DIM_AGENTE(id_agente)
);

