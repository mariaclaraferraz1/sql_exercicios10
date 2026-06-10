CREATE DATABASE Restaurante;

USE Restaurante;

CREATE TABLE
	Pedido (id INT PRIMARY KEY, data_pedido DATE);

CREATE TABLE
	Prato (id INT PRIMARY KEY, nome VARCHAR(100));

CREATE TABLE
	Item_Pedido (
		id_pedido INT,
		id_prato INT,
		PRIMARY KEY (id_pedido, id_prato),
		FOREIGN KEY (id_pedido) REFERENCES Pedido (id),
		FOREIGN KEY (id_prato) REFERENCES Prato (id)
	);

INSERT INTO
	Pedido
VALUES
	(1, '2026-06-02');

INSERT INTO
	Prato
VALUES
	(1, 'Parmegiana');

INSERT INTO
	Item_Pedido
VALUES
	(1, 1);