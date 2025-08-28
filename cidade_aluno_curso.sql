create table cidade(
id_cidade int primary key,
nome varchar(45) not null
);

------------------
create table curso2(
id_curso serial primary key,
nome varchar(45) not null
);

insert into curso2(nome) values('curso2'), ('curso 3');
alter table curso2 add ano_criacao date, add descricao varchar(50);

select * from curso2;
------------------

create table curso(
id_curso int primary key,
nome varchar(45) not null
);

create table aluno(
id_aluno int primary key,
nome varchar(80) not null,
email varchar(45),
id_cidade int not null,
id_curso int not null,
foreign key (id_cidade) references cidade(id_cidade),
foreign key (id_curso) references curso(id_curso)
);

-- adição cidade:
insert into cidade values(1, 'Alagoa Grande'), 
(2, 'Guarabira'), 
(3, 'Solânea'),;

-- adição de curso:
insert into curso values(1, 'TSI'), (2, 'Gestão'), (3, 'Informática');

-- adição de alunos:
insert into aluno values(1, 'Rhuan', 'rhuan@gmail.com', 1, 1),
(2, 'João', 'joao@gmail.com', 2, 1),
(3, 'Thais', 'thais@gmail.com', 3, 1);

-- adição de colunas:
alter table curso add descricao varchar(50);
alter table cidade add descricao varchar(50);
alter table aluno add data_nascimento date;
alter table cidade add data_cadastro date;
alter table curso add data_hora_cadastro time;

alter table cidade add UF varchar(2);

-- adição de UFs:
update cidade set UF = 'PE' where id_cidade = 1;
update cidade set UF = 'SC' where id_cidade = 2;
update cidade set UF = 'AM' where id_cidade = 3;

update cidade set UF = 'PB' where id_cidade = 1;
update cidade set UF = 'PB' where id_cidade = 2;
update cidade set UF = 'PB' where id_cidade = 3;

-- update data_nascimento
update cidade set data_cadastro = current_date where id_cidade = 1;
update cidade set data_cadastro = current_date where id_cidade = 2;
update cidade set data_cadastro = current_date where id_cidade = 3;

-- update data_hora_cadastro
update curso set data_hora_cadastro = current_timestamp where id_curso = 1;

-- consulta:
select * from curso;
select * from cidade;
select * from aluno