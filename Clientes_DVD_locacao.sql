create table clientes(
codigo_cliente serial primary key,
nome varchar(100),
data_nascimento date,
sexo varchar(1)
);

create table dvd(
codigo_dvd serial primary key,
titulo varchar(100),
genero varchar(50),
duracao time
);

create table locacoes(
codigo_cliente serial,
codigo_dvd serial,
data date,
primary key (codigo_cliente, codigo_dvd),
foreign key (codigo_cliente) references clientes (codigo_cliente),
foreign key (codigo_dvd) references dvd (codigo_dvd)
);


-- clientes
insert into clientes(codigo_cliente, nome, data_nascimento, sexo)
values(1, 'Heber', '1979-10-02', 'M');

insert into clientes values(2, 'Gabi', '2000-05-17', 'F');

insert into clientes values(3, 'Rosana', '1999-09-23', 'F');

-- apagando clientes
delete from clientes where codigo_cliente = 5;


-- atualizando clientes
update clientes set nome = 'Gabriele' where codigo_cliente = 2; -- sem where atualiza para todos

update clientes set nome = 'Rhuan'; 

update clientes set nome = 'Heber' where codigo_cliente = 1;

update clientes set nome = 'Gabi' where codigo_cliente = 2;

-- Abaixo é um exemplo de atualização de várias colunas
update clientes set nome = 'Rosana', data_nascimento = '1980-10-02' where codigo_cliente = 3;


-- dvd
insert into dvd(codigo_dvd, titulo, genero, duracao)
values(1, 'Matrix', 'Ficção', '02:30:00');

insert into dvd values(2, 'Harry Potter e a Pedra Filosofial', 'Aventura', '02:50:25');

insert into dvd values(3, 'Doctor Who', 'Ficção Científica');


-- locações
insert into locacoes values(1, 1, '2003-11-11');

insert into locacoes values(2, 2, '2004-12-25');

insert into locacoes values(2, 1, '2003-11-11');

insert into locacoes values(3, 1, '2005-10-29');

insert into locacoes values(1, 3, '2007-07-17');

insert into locacoes values(2, 1, current_date); -- current_date mostra a data de hoje


-- apagando locações
delete from locacoes where codigo_cliente = 2;


-- consultas
select * from dvd;

select * from clientes;

select * from locacoes;