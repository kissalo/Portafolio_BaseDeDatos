CREATE DATABASE veterinaria;
USE veterinaria;

CREATE TABLE propietario (
    cedula varchar (10) PRIMARY KEY,
    nombres varchar (35) NOT NULL,
    apellidos varchar (35) NOT NULL,
    direccion text 
);

CREATE TABLE telefonos (
    propietario varchar (10) NOT NULL,
    numero varchar (10) NOT NULL,
    PRIMARY KEY (propietario, numero),
    FOREIGN KEY (propietario) REFERENCES propietario (cedula)
);

CREATE TABLE veterinario (
    codigo varchar (10) PRIMARY KEY,
    cedula varchar (10) UNIQUE NOT NULL,
    nombre varchar (35) NOT NULL,
    especialidad varchar (35) NOT NULL,
    fechaAlta Date NOT NULL
);

CREATE TABLE auxiliar (
    codigo varchar (10) PRIMARY KEY,
    cedula varchar (10) UNIQUE NOT NULL,
    nombre varchar (35) NOT NULL,
    baseCotizacion int
);

CREATE TABLE mascota (
    identificador varchar (7) PRIMARY KEY,
    fechaNacimiento Date NOT NULL,
    tipo varchar (10),
    nombre varchar (25) NOT NULL,
    propietario varchar (10) NOT NULL,
    veterinario varchar (10) NOT NULL,
    FOREIGN KEY (propietario) REFERENCES propietario (cedula),
    FOREIGN KEY (veterinario) REFERENCES veterinario (codigo)
);

CREATE TABLE familiar_contacto (
    cedula varchar (10) NOT NULL,
    familiar varchar (10) NOT NULL,
    telefono varchar (10) NOT NULL,
    nombre varchar (35) NOT NULL,
    PRIMARY KEY (cedula, familiar),
    FOREIGN KEY (familiar) REFERENCES propietario (cedula)
);

CREATE TABLE mascota_veterinario (
    mascota varchar (7) NOT NULL,
    veterinario varchar (10) NOT NULL,
    PRIMARY KEY (mascota, veterinario),
    FOREIGN KEY (mascota) REFERENCES mascota (identificador),
    FOREIGN KEY (veterinario) REFERENCES veterinario (codigo)
);