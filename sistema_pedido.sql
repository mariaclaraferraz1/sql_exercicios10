CREATE DATABASE SistemaPedidos;

USE SistemaPedidos;

CREATE TABLE
	Pedido (id_pedido INT PRIMARY KEY IDENTITY (1, 1));

GO
CREATE TABLE
	Produto (
		id_produto INT PRIMARY KEY IDENTITY (1, 1),
		nome VARCHAR(100) NOT NULL
	);

GO
CREATE TABLE
	ItemPedido (
		id_itempedido INT PRIMARY KEY IDENTITY (1, 1),
		id_pedido INT,
		id_produto INT,
		FOREIGN KEY (id_pedido) REFERENCES Pedido (id_pedido),
		FOREIGN KEY (id_produto) REFERENCES Produto (id_produto)
	);