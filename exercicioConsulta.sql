CREATE TABLE Produto(
id_produto SERIAL PRIMARY KEY,
descricao VARCHAR(100),
preco DECIMAL
);

CREATE TABLE Vendedor(
id_vendedor SERIAL PRIMARY KEY,
nome VARCHAR(100) NOT NULL,
cpf VARCHAR(11) NOT NULL
);

CREATE TABLE Cliente(
id_cliente SERIAL PRIMARY KEY,
nome VARCHAR(100) NOT NULL,
tipo_cliente VARCHAR(50)
);

CREATE TABLE Vendas(
id_venda SERIAL PRIMARY KEY,
valor_venda DECIMAL NOT NULL,
valor_desconto DECIMAL,
data_venda DATE NOT NULL,
id_vendedor INT NOT NULL,
id_cliente INT NOT NULL,
id_produto INT NOT NULL,
FOREIGN KEY (id_vendedor) REFERENCES Vendedor(id_vendedor),
FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente),
FOREIGN KEY (id_produto) REFERENCES Produto(id_produto)
);

CREATE TABLE Telefone(
id_telefone SERIAL PRIMARY KEY,
ddd VARCHAR(2) NOT NULL,
numero VARCHAR(9) NOT NULL,
id_vendedor INT,
id_cliente INT,
FOREIGN KEY (id_vendedor) REFERENCES Vendedor(id_vendedor),
FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente)
);

CREATE TABLE Endereco(
id_endereco SERIAL PRIMARY KEY,
rua VARCHAR(100),
bairro VARCHAR(100),
numero INT,
cidade VARCHAR(100),
uf VARCHAR(2),
id_cliente INT,
FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente)
);

-- clientes
INSERT INTO Cliente(nome, tipo_cliente) VALUES 
('Carlos Silva', 'Comum'),
('André Souza', 'Premium'),
('João Montenegro', 'Vip'),
('Jacqueline Albuquerque', 'Vip');

-- Vendedores
INSERT INTO Vendedor(nome, cpf) VALUES
('Nicolas', '14328300116'),
('Júlia', '73925135760'),
('Bento', '12345678901');

-- Telefones
INSERT INTO Telefone(ddd, numero, id_vendedor, id_cliente) VALUES 
('83', '937261457', NULL, 1),
('83', '991745392', NULL, 2),
('83', '984261734', NULL, 3),
('83', '995374915', NULL, 4),
('83', '937261457', 1, NULL),
('83', '937261457', 2, NULL),
('83', '937261457', 3, NULL);

-- Enderecos
INSERT INTO Endereco(rua, bairro, numero, cidade, uf, id_cliente) VALUES
('rua 1', 'bairro 1', 73,  'Guarabira', 'PB', 1),
('rua 3', 'bairro 3', 271,  'Guarabira', 'PB', 2),
('rua 2', 'bairro 1', 21,  'Guarabira', 'PB', 3),
('rua 7', 'bairro 2', 48,  'Guarabira', 'PB', 4);

-- Produtos
INSERT INTO Produto(descricao, preco) VALUES
('iPhone', 7499.99),
('Desktop', 3000),
('Maçã', 5),
('Mouse', 70),
('Teclado', 50),
('Cabo de rede', 80),
('Fonte', 65),
('Refrigerante', 20.45);

-- Vendas
INSERT INTO Vendas(valor_venda, valor_desconto, data_venda, id_vendedor, id_cliente, id_produto) VALUES
(7499.99, 0, CURRENT_DATE, 3, 4, 1),
(5, 0, CURRENT_DATE, 1, 3, 3),
(7499.99, 0, CURRENT_DATE, 2, 1, 1),
(2850, 150, CURRENT_DATE, 3, 2, 2);


-- questão 1:
SELECT preco FROM Produto WHERE preco > 552;

-- questão 2:
SELECT DISTINCT tipo_cliente FROM Cliente;

-- questão 3:
SELECT preco
FROM Produto
WHERE preco > 50 AND  preco < 80;

-- questão 4:
SELECT valor_venda, nome as nome_cliente
FROM Vendas v, Cliente c
WHERE v.id_cliente = c.id_cliente AND c.nome = 'Carlos Silva';

-- questão 5:
SELECT AVG(preco) as media_preco
FROM Produto;

-- questão 6:
SELECT valor_desconto, v.cpf cpf_vendedor
FROM Vendas vendas, Vendedor v
WHERE v.id_vendedor = vendas.id_vendedor AND id_produto = 1 AND v.cpf = '12345678901';

-- questão 7:
SELECT MAX(valor_desconto)
FROM Vendas V
WHERE v.id_cliente = 1;

-- questão 8:
SELECT nome
FROM Cliente
WHERE nome LIKE '%José%';

-- questão 9:
SELECT valor_venda, data_venda, c.nome nome_cliente, v.nome nome_vendedor
FROM Vendas, Cliente c, Vendedor v
WHERE Vendas.id_cliente = c.id_cliente AND Vendas.id_vendedor = v.id_vendedor;