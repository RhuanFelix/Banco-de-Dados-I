CREATE TABLE Departamento(
id SERIAL PRIMARY KEY,
nome VARCHAR(50),
localizacao VARCHAR(50),
id_gerente INT,
FOREIGN KEY (id_gerente) REFERENCES Funcionario(id_funcionario)
);

CREATE TABLE Funcionario(
id_funcionario SERIAL PRIMARY KEY,
primeiro_nome VARCHAR(50),
segundo_nome VARCHAR(100),
ultimo_nome VARCHAR(100),
data_nascimento DATE,
cpf VARCHAR(14),
rg VARCHAR(20),
cidade VARCHAR(100),
funcao VARCHAR(100),
salario DECIMAL,
id_departamento INT
-- FOREIGN KEY(id_departamento) REFERENCES Departamento(id_departamento)
);

ALTER TABLE Funcionario 
ADD FOREIGN KEY(id_departamento) REFERENCES Departamento(id);

INSERT INTO Departamento(nome, localizacao) VALUES
('TI', 'local 1'),
('Marketing', 'local 2');

INSERT INTO Funcionario(primeiro_nome, segundo_nome, ultimo_nome, 
data_nascimento, cpf, rg, cidade, funcao, salario, id_departamento) 
VALUES ('Rhuan', 'Santos', 'Félix', '2005-09-26', '12345678901', '5289345', 
'Alagoa Grande', 'Desenvolvedor', 8000, 1),
('Gabriel', 'Silva', 'Oliveira', '2006-06-11', '53681920445', '6290534',
'Guarabira', 'Suporte de redes', 5000, 1),
('José', 'Gomes','Silva', '1995-12-27', '12345678910', '475012', 'João Pessoa', 
'social media', 2000, 2),
('Eduardo', 'Farias', 'Souza', '2000-04-19', '83514085245', '5291734', 
'Cajazeiras', 'social media', 1000, 2);

INSERT INTO Funcionario(primeiro_nome, segundo_nome, ultimo_nome, 
data_nascimento, cpf, rg, cidade, funcao, salario, id_departamento) 
VALUES ('João', 'Gabriel', 'Menezes', '1992-10-27', '93415739265', '6273441', 
'João Pessoa', 'Gerente de TI', 10000, 1), 
('Fernando', 'Guedes', 'Marinho', '2000-08-24', '73523691086', '3204531', 
'João Pessoa', 'Gerente de Marketing', 10000, 2);

SELECT * FROM Departamento;
SELECT * FROM Funcionario;

UPDATE Departamento SET id_gerente = 12 WHERE id = 1;
UPDATE Departamento SET id_gerente = 13 WHERE id = 2;

-- questão 1
SELECT primeiro_nome FROM Funcionario WHERE salario > 3000;

-- questão 2
SELECT SUM(salario) soma_salarios FROM Funcionario;

-- questão 3
SELECT cidade FROM Funcionario
GROUP BY cidade
ORDER BY cidade DESC;

-- questão 4
SELECT cidade, COUNT(*) FROM Funcionario
GROUP BY cidade
HAVING cidade = 'João Pessoa';

-- questão 5
SELECT func.primeiro_nome, dpto.nome, func.funcao
FROM Funcionario func, Departamento dpto
WHERE func.id_departamento = dpto.id;

-- questão 6
SELECT Count(*) FROM Funcionario
WHERE data_nascimento BETWEEN '1990-01-01' AND '1999-12-31';

-- questão 7
SELECT dpto.nome nome_departamento, func.primeiro_nome primeiro_nome_gerente
FROM Funcionario func, Departamento dpto
WHERE dpto.id_gerente = func.id_funcionario;

-- questão 8
SELECT SUM(salario), dpto.id
FROM Funcionario func, Departamento dpto
WHERE func.id_departamento = dpto.id
GROUP BY dpto.id;

-- questão 9
SELECT MIN(salario), dpto.id
FROM Funcionario func, Departamento dpto
WHERE func.id_departamento = dpto.id
GROUP BY dpto.id;

-- questão 10
SELECT primeiro_nome, ultimo_nome
FROM Funcionario
WHERE segundo_nome IS NULL;

-- questão 11
SELECT * FROM Funcionario
ORDER BY data_nascimento DESC;

-- questão 12
SELECT f.funcao, d.nome nome_departamento, d.id
FROM Funcionario f, Departamento d
WHERE f.id_departamento = d.id
GROUP BY d.id, f.funcao;