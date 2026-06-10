CREATE DATABASE Curso;

USE Curso;

CREATE TABLE
	Aluno (
		id_aluno INT PRIMARY KEY IDENTITY (1, 1),
		nome VARCHAR(100)
	);

GO
CREATE TABLE
	Curso (
		id_curso INT PRIMARY KEY IDENTITY (1, 1),
		nome VARCHAR(100)
	);

GO
CREATE TABLE
	Inscricao (
		id_inscricao INT PRIMARY KEY IDENTITY (1, 1),
		id_aluno INT,
		id_curso INT,
		FOREIGN KEY (id_aluno) REFERENCES Aluno (id_aluno),
		FOREIGN KEY (id_curso) REFERENCES Curso (id_curso)
	);