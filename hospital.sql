CREATE DATABASE Hospital;

USE Hospital;

CREATE TABLE
	Medico (
		id_medico INT PRIMARY KEY IDENTITY (1, 1),
		nome VARCHAR(100) NOT NULL
	);

GO
CREATE TABLE
	Paciente (
		id_paciente INT PRIMARY KEY IDENTITY (1, 1),
		nome VARCHAR(100) NOT NULL
	);

GO
CREATE TABLE
	Atendimento (
		id_atendimento INT PRIMARY KEY IDENTITY (1, 1),
		id_medico INT,
		id_paciente INT,
		FOREIGN KEY (id_medico) REFERENCES Medico (id_medico),
		FOREIGN KEY (id_paciente) REFERENCES Paciente (id_paciente)
	);

GO