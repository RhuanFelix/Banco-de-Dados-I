CREATE TABLE Projeto(
cod_projeto SERIAL PRIMARY KEY,
nome VARCHAR(100) NOT NULL
);

CREATE TABLE Empregado(
cod_empregado SERIAL PRIMARY KEY,
nome VARCHAR(200) NOT NULL
);

CREATE TABLE Equipamento(
cod_equipamento SERIAL PRIMARY KEY,
nome VARCHAR(100) NOT NULL
);

CREATE TABLE Utilizacao(
cod_projeto INT,
cod_empregado INT,
cod_equipamento INT,
PRIMARY KEY(cod_projeto, cod_empregado, cod_equipamento),
FOREIGN KEY (cod_projeto) REFERENCES Projeto(cod_projeto),
FOREIGN KEY (cod_empregado) REFERENCES Empregado(cod_empregado),
FOREIGN KEY (cod_equipamento) REFERENCES Equipamento(cod_equipamento)
);

INSERT INTO Projeto(nome) VALUES ('Sistema Solar'), ('App de vendas'), ('Monitoramento remoto');
INSERT INTO Empregado(nome) VALUES ('Carla Mendes'), ('João Silva'), ('Aline Ferreira');
INSERT INTO Equipamento(nome) VALUES ('Impressora 3D'), ('Drone Industrial'), ('Notebook Dell XPS');
INSERT INTO Utilizacao VALUES (1, 2, 1), (2, 1, 3), (3, 3, 2);

SELECT * FROM Utilizacao;