CREATE DATABASE Transmilenio;
USE transmilenio;
CREATE TABLE tarjetas (
	id_tarjeta INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    numero_tarjeta INT NOT NULL,
    saldo INT,
    nombre_pasajero varchar (100),
    documento varchar (20)
    
);

INSERT INTO tarjetas VALUES (
	NULL,
    1034455500,
    30.000,
    "Nicol Neira Lopez",
    "1031646416"

);

CREATE TABLE recarga (
	id_recarga INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    saldo INT,
    fecha DATETIME
);

INSERT INTO recarga VALUES (
	NULL,
    30.000,
    '2025-11-10'
);

CREATE TABLE estaciones (
	id_estacion INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nombre_estacion varchar (100)
);

INSERT INTO estaciones VALUES (
	NULL,
    "Portal Suba"
	
);

CREATE TABLE buses (
	id_bus INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nombre_bus varchar (100),
    tipo_bus varchar (100)
    
);

INSERT INTO buses VALUES (
	NULL,
    "Bus C15",
    "Transmilenio"
    
);

CREATE TABLE viaje (
	id_viaje INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nombre_pasajero varchar (100),
    estacion_origen varchar (100),
    estacion_destino varchar (100),
    valor_pasaje INT
    
);

INSERT INTO viaje VALUES (
	NULL,
    "Nicol",
    "Marly",
    "Portal Suba",
    3.200
    
);