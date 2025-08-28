create table aluno(
matricula varchar(10) primary key,
nome varchar(100),
idade int,
cpf varchar(11) unique
);

alter table aluno
add nome_pai varchar(100);

alter table aluno
add nome_mae varchar(100);

alter table aluno
add numero_RG varchar(7);

select * from aluno; -- consulta

drop table aluno

-- As 3 linhas abaixo é para alterar o tipo de uma coluna em uma tabela
alter table aluno
alter column cpf
set data type varchar(11);