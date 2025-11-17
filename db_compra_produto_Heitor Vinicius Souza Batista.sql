-- Parte 1 – Criação do Banco de Dados e Tabelas
CREATE DATABASE db_compra_produto;

\c db_compra_produto;

CREATE TABLE Cliente (
    id_cliente SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100)
);

CREATE TABLE Atendente (
    id_atendente SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

CREATE TABLE Produto (
    id_produto SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    valor NUMERIC(10,2) NOT NULL
);

CREATE TABLE Compra (
    id_compra SERIAL PRIMARY KEY,
    id_cliente INTEGER NOT NULL REFERENCES Cliente(id_cliente),
    id_atendente INTEGER NOT NULL REFERENCES Atendente(id_atendente),
    data_compra DATE NOT NULL
);

CREATE TABLE Compra_Produto (
    id_compra INTEGER NOT NULL REFERENCES Compra(id_compra),
    id_produto INTEGER NOT NULL REFERENCES Produto(id_produto),
    quantidade INTEGER NOT NULL,
    PRIMARY KEY (id_compra, id_produto)
);

-- Parte 2 – Inserção de Dados
select * from Cliente

INSERT INTO Cliente (nome, email) VALUES
    ('João Souza', 'joao@gmail.com'),
    ('Maria Silva', 'maria@gmail.com'),
    ('Carlos Pereira', 'carlos@gmail.com');

select * from Atendente

INSERT INTO Atendente (nome) VALUES
    ('Ana Lima'),
    ('Roberto Santos'),
    ('Mariana Costa');

select * from Produto

INSERT INTO Produto (nome, valor) VALUES
    ('Notebook', 3500.00),
    ('Mouse', 50.00),
    ('Teclado', 150.00);

select * from Compra

INSERT INTO Compra (id_cliente, id_atendente, data_compra) VALUES
    (1, 1, '2025-10-02'),
    (2, 2, '2025-10-05'),
    (3, 3, '2025-09-01');

 select * from Compra_Produto
INSERT INTO Compra_Produto (id_compra, id_produto, quantidade) VALUES
    (1, 1, 1),
    (1, 2, 2),
    (2, 2, 1),
    (2, 3, 1),
    (3, 1, 1);

-- Parte 3 – Consultas SQL
-- 1. Cliente, atendente e valor total da compra


SELECT c.id_compra, cli.nome AS cliente, a.nome AS atendente,
    SUM(p.valor * cp.quantidade) AS valor_total
FROM Compra c
JOIN Cliente cli ON c.id_cliente = cli.id_cliente
JOIN Atendente a ON c.id_atendente = a.id_atendente
JOIN Compra_Produto cp ON c.id_compra = cp.id_compra
JOIN Produto p ON cp.id_produto = p.id_produto
GROUP BY c.id_compra, cli.nome, a.nome;

-- 2. Produtos vendidos, quantidade e valor parcial por compra
SELECT c.id_compra, p.nome AS produto, cp.quantidade,
    (p.valor * cp.quantidade) AS valor_parcial
FROM Compra_Produto cp
JOIN Produto p ON cp.id_produto = p.id_produto
JOIN Compra c ON cp.id_compra = c.id_compra;

-- 3. Compras após 01/10/2025
SELECT * FROM Compra
WHERE data_compra > '2025-10-01';

-- 4. Clientes com mais de uma compra
SELECT cli.nome, COUNT(*) AS total_compras
FROM Compra c
JOIN Cliente cli ON c.id_cliente = cli.id_cliente
GROUP BY cli.nome
HAVING COUNT(*) > 1;

-- Parte 4 – Alterações e Atualizações
ALTER TABLE Produto ADD COLUMN estoque INTEGER;

UPDATE Produto SET estoque = 100;

UPDATE Cliente
SET email = 'maria.silva@novoemail.com'
WHERE nome = 'Maria Silva';

-- Parte 5 – Consultas de Agregação e Junção
-- 1. Total geral de vendas
SELECT SUM(p.valor * cp.quantidade) AS total_geral_vendas
FROM Compra_Produto cp
JOIN Produto p ON cp.id_produto = p.id_produto;

-- 2. Produto mais caro
SELECT nome, valor
FROM Produto
ORDER BY valor DESC
LIMIT 1;

-- 3. Atendentes e número de vendas registradas
SELECT a.nome AS atendente, COUNT(c.id_compra) AS total_vendas
FROM Atendente a
LEFT JOIN Compra c ON a.id_atendente = c.id_atendente
GROUP BY a.nome;
