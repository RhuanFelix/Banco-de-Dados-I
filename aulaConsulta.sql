create table departamentos (
id serial primary key,
nome varchar(80)

);
create table empregados (

cpf varchar(11) primary key,
nome varchar(80),
salario float,
endereco varchar(60),
id_departamento int,
FOREIGN KEY (id_departamento) REFERENCES departamentos(id)

);
insert into departamentos (nome) values ('Computação'), 
('Filosofia'), ('Literatura');

insert into empregados(cpf, nome, salario, endereco, id_departamento) values
('333', 'Maria', 5000, 'Rua das Graças, Natal/RN', 1),
('777', 'José', 3000, 'Rua Natal, Sertânia/PE', 2),
('999', 'Priscila', 3000, 'Rua Cunha Silva, Picuí/PB', 3),
('888', 'Paulo', 7000, null, 1);

select salario 
from empregados 
where nome = 'José';

select salario as salario_bruto
from empregados as funcionarios
where nome = 'José';

select salario salario_bruto 
from empregados funcionarios 
where nome = 'José';

select endereco
from empregados
where nome = 'José' and cpf = '777';

select distinct salario -- mostra sem exibir repetição
from empregados;

select salario
from empregados;

select nome
from empregados
where salario between 2000 and 4000;

select nome
from empregados
where endereco like '%Rua%';

-- Rua%: pesquisa os nomes em que o endereço comecem com "Rua"
-- %Rua: pesquisa os nomes em que o endereço terminem com "Rua"
-- %Rua%: uma forma mais genérica de pesquisa

select nome
from empregados
where endereco like '%Natal%';

select nome
from empregados
where endereco is null;

select nome
from empregados
where endereco is not null;

select nome
from empregados
where salario in (3000, 7000);

select nome
from empregados
where cpf not in ('111', '333', '888');

select e.nome as empregados, d.nome as departamento
from empregados e, departamentos d
where e.id_departamento = d.id;

select sum(salario) as soma_salario, 
max(salario) as salario_maximo,
min(salario) as salario_minimo,
avg(salario) as media_salario
from empregados;

select max(salario), min(salario)
from empregados e, departamentos d
where e.id_departamento = d.id and d.nome = 'Computação'

SELECT id_departamento FROM Empregados GROUP BY id_departamento;

SELECT id_departamento, COUNT(*) total FROM Empregados GROUP BY id_departamento;

SELECT * FROM Empregados 
WHERE salario > 4000;

SELECT id_departamento, MAX(salario) FROM Empregados 
WHERE salario > 4000 
GROUP BY id_departamento;

SELECT id_departamento, MAX(salario) FROM Empregados
GROUP BY id_departamento

SELECT * FROM Empregados
ORDER BY nome; -- Já usa o ASC por padrão

SELECT * FROM Empregados
ORDER BY nome DESC;

SELECT * FROM Empregados
WHERE salario > 3000
ORDER BY nome DESC;

SELECT id_departamento, COUNT(*) total FROM Empregados
GROUP BY id_departamento
ORDER BY total DESC;