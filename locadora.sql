CREATE DATABASE LocadoraVeiculos;

USE LocadoraVeiculos;

CREATE TABLE
    Cliente (id INT PRIMARY KEY, nome VARCHAR(100));

CREATE TABLE
    Veiculos (placa CHAR(7) PRIMARY KEY, modelo VARCHAR(50));

CREATE TABLE
    Aluguel (
        id_cliente INT,
        placa CHAR(7),
        data_inicio DATE,
        data_fim DATE,
        PRIMARY KEY (id_cliente, placa),
        FOREIGN KEY (id_cliente) REFERENCES Cliente (id),
        FOREIGN KEY (placa) REFERENCES Veiculos (placa)
    );

INSERT INTO
    Cliente
VALUES
    (1, 'Pedro');

INSERT INTO
    Veiculos
VALUES
    ('ABC1234', 'Civic');

INSERT INTO
    Aluguel
VALUES
    (1, 'ABC1234', '2026-05-18', '2026-05-20');