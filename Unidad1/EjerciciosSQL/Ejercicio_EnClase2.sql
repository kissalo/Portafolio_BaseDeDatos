CREATE DATABASE ejemplo_cliente;
USE ejemplo_cliente;

CREATE TABLE cliente (
    CI int (10) NOT NULL,
    nombre varchar (20),
    apellidos varchar (20),
    direccion text,
    telefono varchar (10),
    PRIMARY KEY (CI)
)



// Comandos
INSERT INTO cliente (CI, nombre, apellidos) VALUES ("123456789", "Randomsito", "         ");
SELECT * FROM cliente ;


CREATE TABLE producto (
    cod_producto int (13) PRIMARY KEY AUTO_INCREMENT,
    nombre varchar (22),
    marca varchar (22),
    color varchar (22),
    modelo varchar (22),
    stock int (100),
    precio double
);