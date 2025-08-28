create table Funcionario(
matricula serial primary key,
rg varchar(7) unique not null,
cic varchar(11) unique not null,
nome varchar(100) not null,
data_nascimento date not null,
nacionalidade varchar(20) not null,
sexo varchar(1) not null,
estado_civil varchar(10) not null,
data_admissao date not null
);

create table Telefone(
id_telefone serial primary key,
numero varchar(8) not null,
matricula int not null,
foreign key (matricula) references Funcionario(matricula)
);

create table Endereco(
id_endereco serial primary key,
rua varchar(100) not null,
numero int not null,
bairro varchar(100) not null,
complemento varchar(50),
cidade varchar(30) not null,
UF varchar(2) not null,
CEP varchar(8) not null,
matricula int not null,
foreign key (matricula) references Funcionario(matricula)
);

create table Cargo(
id_cargo serial primary key,
nome varchar(50) not null,
data_inicio date not null,
data_fim date,
matricula int not null,
foreign key (matricula) references Funcionario(matricula)
);

create table Dependente(
matricula int not null,
nome varchar(100) not null,
data_nascimento date not null,
primary key (matricula, nome),
foreign key (matricula) references Funcionario(matricula)
);

-- inserindo funcionarios:
insert into Funcionario(rg, cic, nome, data_nascimento, nacionalidade, sexo, estado_civil, data_admissao)
values('4750044', '14319622448', 'José Herculano', '1978-10-26', 'Brasileiro', 'M', 'Casado', '2002-03-01'),
('7243908', '82541307528', 'João Gabriel', '1993-02-17', 'Brasileiro', 'M', 'Divorciado', '2016-06-28'), 
('9172536', '92736575735', 'Julia', '2002-12-02', 'Brasileira', 'F', 'Casada', '2022-04-18');

-- inserindo telefones:
insert into Telefone(numero, matricula) values('91243946', 1), ('91732306', 3), ('98512394', 2);

-- inserindo endereços:
insert into Endereco(rua, numero, bairro, complemento, cidade, UF, CEP, matricula) 
values('Rua Guilherme Rodrigues Magalhães', 73, 'Vila da Amizade', 'Casa', 'Rio Branco', 'AC', '69909648', 1),
('Rua D', 114, 'Inhoaíba', 'Edificio', 'Rio de Janeiro', 'RJ', '23057012', 2),
('Rua Aroeira', 557, 'Potecas', 'Casa', 'São José', 'SC', '88119179', 3);

-- inserindo cargos:
insert into Cargo(nome, data_inicio, data_fim, matricula)
values('Analista de TI', '2022-04-20', null, 3), 
('Desenvolvedor de Software', '2016-06-30', null, 2), 
('Advogado', '2002-03-01', '2018-07-26', 1);

-- inserindo dependentes:
insert into Dependente(matricula, nome, data_nascimento)
values(2, 'Júlio Farias', '2015-07-28'), (1, 'Maria do Bairro', '2000-03-17'), (1, 'Ricardo Nunes', '2013-05-27');

select * from Funcionario;
select * from Telefone;
select * from Endereco;
select * from Cargo;
select * from Dependente;