--use master 

CREATE DATABASE AseguradorSOAT
ON
(
	NAME= VerticalSaludAseguradordata,
	FILENAME='H:\Estudio\ING de sistemas\Materias\SEXTO SEMESTRE\Ing. Software 2\Desarrollo ACA Final\SQL\AseguradorSOAT.mdf',
	SIZE= 10mb,
	MAXSIZE= UNLIMITED,
	FILEGROWTH= 10MB
)
LOG ON 
(
	NAME=VerticalSaludAseguradorlog,
	FILENAME='H:\Estudio\ING de sistemas\Materias\SEXTO SEMESTRE\Ing. Software 2\Desarrollo ACA Final\SQL\AseguradorSOAT.ldf',
	SIZE=10MB,
	MAXSIZE=5GB,
	FILEGROWTH=10MB
)
GO 

SELECT * FROM SYS.DATABASES 