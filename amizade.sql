CREATE DATABASE RedeSocial;

USE RedeSocial;

CREATE TABLE
    Usuario (id INT PRIMARY KEY, nome VARCHAR(100));

CREATE TABLE
    Amizade (
        id_usuario1 INT,
        id_usuario2 INT,
        data_inicio DATE,
        PRIMARY KEY (id_usuario1, id_usuario2),
        FOREIGN KEY (id_usuario1) REFERENCES Usuario (id),
        FOREIGN KEY (id_usuario2) REFERENCES Usuario (id)
    );

INSERT INTO
    Usuario
VALUES
    (1, 'Julia');

INSERT INTO
    Usuario
VALUES
    (2, 'Carlos');

INSERT INTO
    Amizade
VALUES
    (1, 2, '2026-05-18');