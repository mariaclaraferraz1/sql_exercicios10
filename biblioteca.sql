CREATE DATABASE Biblioteca;

USE Biblioteca;

CREATE TABLE
	Usuario (
		id_usuario INT PRIMARY KEY IDENTITY (1, 1),
		nome varchar(100) NOT NULL
	);

GO
CREATE TABLE
	Livro (
		id_livro INT PRIMARY KEY IDENTITY (1, 1),
		titulo VARCHAR(100) NOT NULL,
		autor VARCHAR(100) NOT NULL
	);

GO
CREATE TABLE
	Emprestimo (
		id_emprestimo INT PRIMARY KEY IDENTITY (1, 1),
		id_usuario INT,
		id_livro INT,
		FOREIGN KEY (id_usuario) REFERENCES Usuario (id_usuario),
		FOREIGN KEY (id_livro) REFERENCES Livro (id_livro)
	);

GO