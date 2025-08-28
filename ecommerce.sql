-- CREATE DATABASE ecommerce;

-- SET SCHEMA 'public';

-- DROP TABLE IF EXISTS item_pedido;
-- DROP TABLE IF EXISTS produto;
-- DROP TABLE IF EXISTS categoria;
-- DROP TABLE IF EXISTS pedido;
-- DROP TABLE IF EXISTS transportadora;
-- DROP TABLE IF EXISTS cliente;
-- DROP TABLE IF EXISTS funcionario;

CREATE TABLE cliente(
 id SERIAL PRIMARY KEY,
 nome VARCHAR (50) NOT NULL,
 cpf VARCHAR (11) NOT NULL
);

CREATE TABLE funcionario (
 id SERIAL PRIMARY KEY,
 nome VARCHAR (50) NOT NULL,
 data_nascimento DATE NOT NULL,
 salario float NOT NULL
);

CREATE TABLE transportadora (
 id SERIAL PRIMARY KEY,
 nome VARCHAR (50) NOT NULL,
 telefone VARCHAR (15) NOT NULL
);

CREATE TABLE pedido(
 id SERIAL PRIMARY KEY,
 data DATE NOT NULL,
 id_cliente INT NOT NULL,
 id_transportadora INT,
 id_funcionario INT NOT NULL,
 FOREIGN KEY (id_cliente) references cliente(id),
 FOREIGN KEY (id_transportadora) references transportadora(id),
 FOREIGN KEY (id_funcionario) references funcionario(id)
);

CREATE TABLE categoria(
 id SERIAL PRIMARY KEY,
 nome VARCHAR (50) NOT NULL,
 descricao VARCHAR (100) NOT NULL
);

CREATE TABLE produto(
 id SERIAL PRIMARY KEY,
 nome VARCHAR (50) NOT NULL,
 descricao VARCHAR (100) NOT NULL,
 preco float,
 id_categoria INT,
 FOREIGN KEY (id_categoria) references categoria(id)
);

CREATE TABLE item_pedido (
 id_pedido INT NOT NULL,
 id_produto INT NOT NULL,
 PRIMARY KEY(id_pedido, id_produto),
 FOREIGN KEY (id_pedido) references pedido(id),
 FOREIGN KEY (id_produto) references produto(id)
);

INSERT INTO cliente (nome, cpf) VALUES('João Maria', '12345678910');
INSERT INTO cliente (nome, cpf) VALUES('Pedro Paulo', '98745612310');
INSERT INTO cliente (nome, cpf) VALUES('Felix Monteiro', '85754632124');
INSERT INTO cliente (nome, cpf) VALUES('Max Silva', '07654630105');

INSERT INTO funcionario (nome, data_nascimento, salario) VALUES('Felipe Silveira', '1990-12-12', 2500);
INSERT INTO funcionario (nome, data_nascimento, salario) VALUES('Leonardo Filgueira', '1995-10-10', 3000);
INSERT INTO funcionario (nome, data_nascimento, salario) VALUES('Matheus Oliveira', '1992-08-01', 2000);
INSERT INTO funcionario (nome, data_nascimento, salario) VALUES('Carlos André', '1997-10-10', 4000);

INSERT INTO transportadora (nome, telefone) VALUES('Correios', '99817-7161');
INSERT INTO transportadora (nome, telefone) VALUES('Brasil Express', '99631-6151');
INSERT INTO transportadora (nome, telefone) VALUES('Nordeste Express', '99875-9090');

INSERT INTO pedido (data, id_cliente, id_transportadora, id_funcionario) VALUES('2025-02-27', 1, 1, 2);
INSERT INTO pedido (data, id_cliente, id_transportadora, id_funcionario) VALUES('2025-02-28', 2, 2, 1);
INSERT INTO pedido (data, id_cliente, id_funcionario) VALUES('2025-03-01', 1, 2);
INSERT INTO pedido (data, id_cliente, id_transportadora, id_funcionario) VALUES('2025-03-28', 2, 2, 4);

INSERT INTO categoria (nome, descricao) VALUES('Alimentos', 'Alimentos em geral');
INSERT INTO categoria (nome, descricao) VALUES('Bebidas', 'Bebidas em geral');

INSERT INTO produto (nome, descricao, preco, id_categoria) VALUES('Feijão Preto', 'Feijão Preto', 8.50, 1);
INSERT INTO produto (nome, descricao, id_categoria) VALUES('Feijão Verde', 'Feijão Verde', 1);
INSERT INTO produto (nome, descricao, preco) VALUES('Feijão Branco', 'Feijão Branco', 5.50);
INSERT INTO produto (nome, descricao, preco, id_categoria) VALUES('Arroz São Joaquim', 'Arroz São Joaquim', 7.50, 1);
INSERT INTO produto (nome, descricao, preco, id_categoria) VALUES('Café São Braz', 'Café São Braz', 14.90, 2);
INSERT INTO produto (nome, descricao, id_categoria) VALUES('Achocolatado Nescau', 'Achocolatado Nescau', 2);
INSERT INTO produto (nome, descricao, id_categoria) VALUES('Água Mineral', 'Água Mineral', 2);

INSERT INTO item_pedido (id_pedido, id_produto) VALUES(1, 1);
INSERT INTO item_pedido (id_pedido, id_produto) VALUES(1, 4);
INSERT INTO item_pedido (id_pedido, id_produto) VALUES(2, 5);
INSERT INTO item_pedido (id_pedido, id_produto) VALUES(3, 1);
INSERT INTO item_pedido (id_pedido, id_produto) VALUES(3, 5);
INSERT INTO item_pedido (id_pedido, id_produto) VALUES(4, 1);

-- questão 1:
SELECT p.id id_produto, p.nome nome_produto, ctg.nome nome_categoria FROM produto p INNER JOIN categoria ctg
ON p.id_categoria = ctg.id
WHERE p.nome LIKE '%Feijão%';

-- questão 2:
SELECT p.id id_produto, p.nome nome_produto, ctg.nome nome_categoria
FROM produto p INNER JOIN categoria ctg
ON p.id_categoria = ctg.id
WHERE p.nome LIKE '%Feijão%' AND p.preco IS NOT NULL;

-- questão 3:
SELECT p.id id_produto, p.nome nome_produto, ctg.nome nome_categoria
FROM produto p LEFT JOIN categoria ctg
ON p.id_categoria = ctg.id
WHERE p.nome LIKE '%Feijão%' AND p.preco IS NULL;

-- questão 4:
SELECT f.id, f.nome, f.data_nascimento
FROM funcionario f INNER JOIN pedido p
ON p.id_funcionario = f.id
WHERE f.data_nascimento > '1990-01-01'
GROUP BY f.id
ORDER BY f.data_nascimento;

-- questão 5: 
SELECT p.id id_pedido, c.nome nome_cliente, prod.nome nome_produto
FROM pedido p INNER JOIN cliente c
ON c.id = p.id_cliente INNER JOIN item_pedido ip
ON p.id = ip.id_pedido INNER JOIN produto prod
ON prod.id = ip.id_produto
WHERE c.cpf = '12345678910';

-- questão 6:
SELECT * FROM transportadora t
WHERE t.id IN (SELECT p.id_transportadora FROM pedido p);

-- questão 7:
SELECT * FROM pedido p
WHERE p.id_cliente IN (
	SELECT c.id FROM cliente c
	WHERE c.cpf = '12345678910'
);

-- questão 8:
SELECT COUNT(p.*) qtd_produtos, ctg.id FROM produto p INNER JOIN categoria ctg
ON ctg.id = p.id_categoria
GROUP BY ctg.id
ORDER BY qtd_produtos;

-- questão 9:
SELECT c.id id_cliente, c.nome nome_cliente, COUNT(prod.*) qtd_produtos 
FROM cliente c INNER JOIN pedido p
ON p.id_cliente = c.id INNER JOIN item_pedido ip
ON ip.id_pedido = p.id INNER JOIN produto prod
ON ip.id_produto = prod.id
GROUP BY c.id
ORDER BY qtd_produtos;

-- questão 10:
SELECT c.id id_cliente, COUNT(p.*) qtd_pedidos
FROM cliente c INNER JOIN pedido p
ON p.id_cliente = c.id
GROUP BY c.id
HAVING COUNT(p.*) >= 2
ORDER BY qtd_pedidos DESC;