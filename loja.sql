CREATE DATABASE Loja;

USE Loja;

CREATE TABLE
    Cliente (
        id INT PRIMARY KEY,
        nome VARCHAR(100),
        cpf VARCHAR(14)
    );

CREATE TABLE
    Produto (
        id INT PRIMARY KEY,
        nome VARCHAR(100),
        preco DECIMAL(10, 2)
    );

CREATE TABLE
    Venda (
        id_cliente INT,
        id_produto INT,
        PRIMARY KEY (id_cliente, id_produto),
        FOREIGN KEY (id_cliente) REFERENCES Cliente (id),
        FOREIGN KEY (id_produto) REFERENCES Produto (id)
    );

INSERT INTO
    Cliente
VALUES
    (1, 'Carlos', '123.456.789-00');

INSERT INTO
    Produto
VALUES
    (1, 'Mouse', 80.00);

INSERT INTO
    Venda
VALUES
    (1, 1);