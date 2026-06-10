CREATE DATABASE Escola;

USE Escola;

CREATE TABLE
    Turma (id INT PRIMARY KEY, nome VARCHAR(50));

CREATE TABLE
    Aluno (
        id INT PRIMARY KEY,
        nome VARCHAR(100),
        idade INT,
        matricula VARCHAR(20),
        id_turma INT,
        FOREIGN KEY (id_turma) REFERENCES Turma (id)
    );

INSERT INTO
    Turma
VALUES
    (1, '3DS');

INSERT INTO
    Aluno
VALUES
    (1, 'Joana', 17, '20260', 1);