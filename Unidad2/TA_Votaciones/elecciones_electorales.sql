CREATE DATABASE elecciones_electorales; 
USE elecciones_electorales; 

CREATE TABLE provincia ( 
id VARCHAR(5) PRIMARY KEY, 
nombre VARCHAR(100) NOT NULL 
); 

CREATE TABLE canton ( 
id VARCHAR(7) PRIMARY KEY, 
nombreCanton VARCHAR(100) NOT NULL, 
provincia VARCHAR(5) NOT NULL, 
FOREIGN KEY (provincia) REFERENCES provincia(id) 
); 

CREATE TABLE organizacionPolitica ( 
id VARCHAR(10) PRIMARY KEY, 
nombre VARCHAR(150) NOT NULL, 
siglas VARCHAR(20), 
tipo VARCHAR(50) NOT NULL, 
ambito VARCHAR(50) NOT NULL, 
fechaInscripcion DATE NOT NULL 
); 

CREATE TABLE dignidad ( 
id VARCHAR(5) PRIMARY KEY, 
nombreDignidad VARCHAR(100) NOT NULL, 
circunscripcionElectoral VARCHAR(100) 
); 

CREATE TABLE circunscripcionElectoral ( 
id VARCHAR(7) PRIMARY KEY, 
nombre VARCHAR(100) NOT NULL, 
tipo VARCHAR(50) NOT NULL, 
canton VARCHAR(7) NOT NULL, 
FOREIGN KEY (canton) REFERENCES canton(id) 
); 

CREATE TABLE candidato ( 
id VARCHAR(10) PRIMARY KEY, 
nombres VARCHAR(100) NOT NULL, 
apellidos VARCHAR(100) NOT NULL, 
organizacion VARCHAR(10) NOT NULL, 
dignidad VARCHAR(5) NOT NULL, 
circunscripcion VARCHAR(7) NOT NULL, 
FOREIGN KEY (organizacion) REFERENCES organizacionPolitica(id), 
FOREIGN KEY (dignidad) REFERENCES dignidad(id), 
FOREIGN KEY (circunscripcion) REFERENCES circunscripcionElectoral(id) 
); 

CREATE TABLE votante ( 
id VARCHAR(10) PRIMARY KEY, 
cedula VARCHAR(10) UNIQUE NOT NULL, 
nombres VARCHAR(100) NOT NULL, 
apellidos VARCHAR(100) NOT NULL, 
circunscripcion VARCHAR(7) NOT NULL, 
FOREIGN KEY (circunscripcion) REFERENCES circunscripcionElectoral(id) 
); 

CREATE TABLE resultadoObtenido ( 
id VARCHAR(10) PRIMARY KEY, 
candidato VARCHAR(10) NOT NULL, 
votosObtenidos INT NOT NULL, 
FOREIGN KEY (candidato) REFERENCES candidato(id) 
); 