CREATE DATABASE cooperativa;
USE cooperativa;

CREATE TABLE persona (
    cedula varchar (10) PRIMARY KEY,
    primer_nombre varchar (25) NOT NULL,
    segundo_nomre varchar (25),
    apellido_paterno varchar (25) NOT NULL,
    apellido_materno varchar (25) NOT NULL,
    fechaNacimiento Date NOT NULL
);

CREATE TABLE conductor (
    numLicencia varchar (10) PRIMARY KEY,
    tipoLicencia set('A', 'B', 'C', 'D', 'E') NOT NULL,
    FOREIGN KEY (numLicencia) REFERENCES persona (cedula)
);

CREATE TABLE pasajero (
    cedula varchar (10) PRIMARY KEY,
    email varchar (50) NOT NULL,
    FOREIGN KEY (cedula) REFERENCES persona (cedula)
);

CREATE TABLE telefonos (
    pasajero varchar (10) NOT NULL,
    numero varchar (10) NOT NULL,
    PRIMARY KEY (pasajero, numero),
    FOREIGN KEY (pasajero) REFERENCES pasajero (cedula)
);

CREATE TABLE bus (
    placa varchar (8) PRIMARY KEY,
    modelo text NOT NULL,
    numAsientos int NOT NULL,
    chofer varchar (10) UNIQUE NOT NULL,
    FOREIGN KEY (chofer) REFERENCES conductor (numLicencia)
);

CREATE TABLE ruta (
    id varchar (5) PRIMARY KEY,
    origen varchar (20) NOT NULL,
    destino varchar (20) NOT NULL,
    distancia int NOT NULL
);

CREATE TABLE viaje (
    id varchar (8) PRIMARY KEY,
    fecha Date NOT NULL, 
    horaSalida DateTime NOT NULL, 
    ruta varchar (5) NOT NULL,
    FOREIGN KEY (ruta) REFERENCES ruta (id)
);

CREATE TABLE viaje_bus (
    viaje varchar (8) NOT NULL,
    bus varchar (8) NOT NULL,
    isBusTitular boolean NOT NULL,
    PRIMARY KEY (viaje, bus),
    FOREIGN KEY (viaje) REFERENCES viaje (id),
    FOREIGN KEY (bus) REFERENCES bus (placa)
);

CREATE TABLE boleto (
    numBoleto varchar (7) PRIMARY KEY,
    numAsiento int NOT NULL,
    precio double NOT NULL,
    pasajero varchar (10) NOT NULL,
    viaje_bus varchar (16) NOT NULL,
    FOREIGN KEY (pasajero) REFERENCES pasajero (cedula),
    FOREIGN KEY (viaje_bus) REFERENCES viaje_bus (viaje, bus)
);

