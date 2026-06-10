CREATE DATABASE Empresa;

USE Empresa;

CREATE TABLE
    Departamento (
        id INT PRIMARY KEY,
        nome VARCHAR(50),
        id_gerente INT
    );

CREATE TABLE
    Funcionario (
        id INT PRIMARY KEY,
        nome VARCHAR(100),
        id_departamento INT,
        FOREIGN KEY (id_departamento) REFERENCES Departamento (id)
    );

INSERT INTO
    Departamento
VALUES
    (1, 'TI', 1);

INSERT INTO
    Funcionario
VALUES
    (1, 'Maria', 1);