CREATE TABLE Cidade(
id_cidade SERIAL PRIMARY KEY,
nome VARCHAR(45) NOT NULL
);

CREATE TABLE Curso(
id_curso SERIAL PRIMARY KEY,
nome VARCHAR(45) NOT NULL
);

CREATE TABLE Aluno(
id_aluno SERIAL PRIMARY KEY,
nome VARCHAR(80) NOT NULL,
email VARCHAR(45) NOT NULL,
id_cidade INT NOT NULL,
id_curso INT,
FOREIGN KEY (id_cidade) REFERENCES Cidade(id_cidade),
FOREIGN KEY (id_curso) REFERENCES Curso(id_curso)
);

ALTER TABLE Aluno ADD data_nascimento DATE NOT NULL;
ALTER TABLE Cidade ADD data_cadastro DATE NOT NULL;
ALTER TABLE Curso ADD data_hora_cadastro TIME NOT NULL;
ALTER TABLE Aluno ADD situacao VARCHAR(50) DEFAULT 'Cadastrado';
ALTER TABLE Cidade ADD descricao VARCHAR(100);
ALTER TABLE Curso ADD descricao VARCHAR(100);

INSERT INTO Cidade(nome, data_cadastro, descricao) VALUES ('Guarabira', CURRENT_DATE, NULL), ('João Pessoa', CURRENT_DATE, 'Capital da Paraíba'), ('Campina Grande', CURRENT_DATE, NULL), ('Monteiro', CURRENT_DATE, NULL);
INSERT INTO Curso(nome, data_hora_cadastro, descricao) VALUES ('Ciência da Computação', CURRENT_TIMESTAMP, 'Área de tecnologia'), ('Medicina', CURRENT_TIMESTAMP, 'Área da saúde'), ('Pedagogia', CURRENT_TIMESTAMP, 'Área da educação'), ('Matemática', CURRENT_TIMESTAMP, NULL);
INSERT INTO Aluno(nome, email, id_cidade, id_curso, data_nascimento, situacao) VALUES ('Maria Vitória', 'maria.vitoria@gmail.com', 2, NULL, '2005-02-16', 'Não cadastrado'), ('Vinícius Farias', 'vinifarias@gmail.com', 3, NULL, '2000-11-30', 'Não cadastrado'), ('João Miguel', 'joaomiguel@gmail.com', 1, NULL, '2003-07-28', NULL),('João Antônio', 'joaoantonio@gmail.com', 4, NULL, '1998-02-01', NULL);

INSERT INTO Curso(nome, data_hora_cadastro, descricao) VALUES ('Telemática', CURRENT_TIMESTAMP, NULL), ('Filosofia', CURRENT_TIMESTAMP, NULL); -- cursos extras sem alunos

UPDATE Aluno SET id_curso = 1, situacao = 'Matriculado' WHERE id_aluno = 1;
UPDATE Aluno SET id_curso = 2, situacao = 'Matriculado' WHERE id_aluno = 3;
UPDATE Aluno SET id_curso = 3, situacao = 'Cadastrado' WHERE id_aluno = 2;
UPDATE Aluno SET id_curso = 4 WHERE id_aluno = 4;

ALTER TABLE Cidade ADD UF VARCHAR(2);

UPDATE Cidade SET UF = 'PE' WHERE id_cidade = 1;
UPDATE Cidade SET UF = 'SE' WHERE id_cidade = 2;
UPDATE Cidade SET UF = 'BA' WHERE id_cidade = 3;
UPDATE Cidade SET UF = 'AM' WHERE id_cidade = 4;

UPDATE Cidade SET UF = 'PB' WHERE id_cidade = 1;
UPDATE Cidade SET UF = 'PB' WHERE id_cidade = 2;
UPDATE Cidade SET UF = 'PB' WHERE id_cidade = 3;
UPDATE Cidade SET UF = 'PB' WHERE id_cidade = 4;

DELETE FROM Curso WHERE nome = 'Telemática';
DELETE FROM Curso WHERE nome = 'Filosofia';

DELETE FROM Curso; -- Não é possível deletar todos os cursos (já que coloquei que todos tem alunos), 
-- pois eles estão se relacionando com outra tabela (Aluno), no qual teria que excluir ela primeiro
-- para que eu pudesse excluir todos os cursos com alunos matriculados

SELECT * FROM Curso;
SELECT * FROM Aluno;
SELECT * FROM Cidade;