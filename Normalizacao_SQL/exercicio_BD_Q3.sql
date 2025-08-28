CREATE TABLE paciente(
rg VARCHAR(7) PRIMARY KEY,
nome VARCHAR(200) NOT NULL,
data_nascimento DATE NOT NULL,
sexo VARCHAR(1) NOT NULL,
estado_civil VARCHAR(10) NOT NULL
);

CREATE TABLE endereco(
id_endereco SERIAL PRIMARY KEY,
rua VARCHAR(200) NOT NULL,
numero INT NOT NULL,
bairro VARCHAR(200) NOT NULL,
complemento VARCHAR(50),
cidade VARCHAR(100) NOT NULL,
uf VARCHAR(2) NOT NULL,
cep VARCHAR(9) NOT NULL,
rg_paciente VARCHAR(7) NOT NULL,
FOREIGN KEY (rg_paciente) REFERENCES paciente(rg)
);

CREATE TABLE telefone(
id_telefone SERIAL PRIMARY KEY,
numero VARCHAR(11) NOT NULL,
rg_paciente VARCHAR(7) NOT NULL,
FOREIGN KEY (rg_paciente) REFERENCES  paciente(rg)
);

CREATE TABLE ficha_medica(
numero_paciente SERIAL PRIMARY KEY,
rg_paciente VARCHAR(7) NOT NULL,
FOREIGN KEY (rg_paciente) REFERENCES paciente(rg)
);

CREATE TABLE convenio(
id_convenio SERIAL PRIMARY KEY,
nome_convenio VARCHAR(100) NOT NULL
);

CREATE TABLE ficha_convenio(
numero_paciente INT NOT NULL,
id_convenio INT NOT NULL,
PRIMARY KEY (numero_paciente, id_convenio),
FOREIGN KEY (numero_paciente) REFERENCES ficha_medica(numero_paciente),
FOREIGN KEY (id_convenio) REFERENCES convenio(id_convenio)
);

CREATE TABLE medico(
crm VARCHAR(20) PRIMARY KEY,
nome VARCHAR(200)
);

CREATE TABLE consulta(
numero_consulta SERIAL PRIMARY KEY,
data DATE NOT NULL,
diagnostico VARCHAR(100) NOT NULL,
numero_paciente INT NOT NULL,
crm VARCHAR(20) NOT NULL,
FOREIGN KEY (numero_paciente) REFERENCES ficha_medica(numero_paciente),
FOREIGN KEY (crm) REFERENCES medico(crm)
);

CREATE TABLE exame(
exame VARCHAR(100) NOT NULL,
data DATE NOT NULL,
numero_consulta INT NOT NULL,
PRIMARY KEY (numero_consulta, exame),
FOREIGN KEY (numero_consulta) REFERENCES consulta(numero_consulta)
);

INSERT INTO paciente (rg, nome, data_nascimento, sexo, estado_civil) VALUES
('1234567', 'Ana Souza', '1990-05-10', 'F', 'Solteira'),
('2345678', 'Bruno Lima', '1985-08-22', 'M', 'Casado'),
('3456789', 'Carla Mendes', '2000-12-01', 'F', 'Casada');

INSERT INTO endereco (rua, numero, bairro, complemento, cidade, uf, cep, rg_paciente) VALUES
('Rua das Flores', 123, 'Centro', 'Apto 101', 'Guarabira', 'PB', '58200000', '1234567'),
('Av. Brasil', 456, 'Industrial', NULL, 'João Pessoa', 'PB', '58000000', '2345678'),
('Rua do Sol', 789, 'Bela Vista', 'Casa', 'Campina Grande', 'PB', '58100000', '3456789');

INSERT INTO telefone (numero, rg_paciente) VALUES
('83911112222', '1234567'),
('83922223333', '2345678'),
('83933334444', '3456789');

INSERT INTO ficha_medica (rg_paciente) VALUES
('1234567'),
('2345678'),
('3456789');

INSERT INTO convenio (nome_convenio) VALUES
('Unimed'),
('Amil'),
('SUS');

INSERT INTO ficha_convenio (numero_paciente, id_convenio) VALUES
(1, 1),  -- Ana Souza usa Unimed
(2, 2),  -- Bruno Lima usa Amil
(3, 3);  -- Carla Mendes usa SUS

INSERT INTO medico (crm, nome) VALUES
('12345-PB', 'Dr. João Alberto'),
('23456-PB', 'Dra. Maria Luísa'),
('34567-PB', 'Dr. Pedro Henrique');

INSERT INTO consulta (data, diagnostico, numero_paciente, crm) VALUES
('2024-06-01', 'Gripe forte', 1, '12345-PB'),
('2024-06-05', 'Dor nas costas', 2, '23456-PB'),
('2024-06-10', 'Exame de rotina', 3, '34567-PB');

INSERT INTO exame (exame, data, numero_consulta) VALUES
('Hemograma completo', '2024-06-01', 1),
('Raio-X da coluna', '2024-06-06', 2),
('Eletrocardiograma', '2024-06-10', 3);

SELECT * FROM paciente
SELECT * FROM endereco
SELECT * FROM telefone
SELECT * FROM ficha_medica
SELECT * FROM convenio
SELECT * FROM medico
SELECT * FROM consulta
SELECT * FROM exame