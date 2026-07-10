-- =======================================================================
-- DESAFIO 01: JOINs Complexos (Pasta: 02-avancado)
-- Contexto: Relatório de Faturamento por Cliente (Foco em ERP)
-- =======================================================================

DROP DATABASE IF EXISTS erp_avancado_db;
CREATE DATABASE erp_avancado_db;
USE erp_avancado_db;

-- 1. Criação das Tabelas (Estrutura Relacional)
CREATE TABLE clientes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

CREATE TABLE pedidos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id INT NOT NULL,
    data_pedido DATE NOT NULL,
    FOREIGN KEY (cliente_id) REFERENCES clientes(id)
);

CREATE TABLE itens_pedido (
    id INT AUTO_INCREMENT PRIMARY KEY,
    pedido_id INT NOT NULL,
    produto VARCHAR(100) NOT NULL,
    quantidade INT NOT NULL,
    preco_unitario DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (pedido_id) REFERENCES pedidos(id)
);

-- 2. Carga de Dados para Teste
INSERT INTO clientes (nome) VALUES ('Empresa Alfa LTDA'), ('Indústria Beta S.A.'), ('Comércio Gama');

INSERT INTO pedidos (cliente_id, data_pedido) VALUES (1, '2026-07-01'), (1, '2026-07-05'), (2, '2026-07-02'), (3, '2026-07-03');

INSERT INTO itens_pedido (pedido_id, produto, quantidade, preco_unitario) VALUES 
(1, 'Licença ERP Módulo Vendas', 1, 3500.00),
(1, 'Treinamento de Equipe', 2, 500.00),
(2, 'Consultoria Adicional', 5, 300.00),
(3, 'Suporte Anual Infra', 1, 6000.00),
(4, 'Ajuste de Relatório', 1, 450.00);

-- INNER JOIN
SELECT 
c.nome AS nome_cliente,
p.data_pedido
FROM pedidos p
INNER JOIN clientes c ON p.cliente_id = c.id;

SELECT 
c.nome AS nome_cliente,
p.data_pedido,
ip.produto,
ip.quantidade,
ip.preco_unitario
FROM pedidos p 
INNER JOIN clientes c ON p.cliente_id = c.id
INNER JOIN itens_pedido ip ON ip.pedido_id = p.id;


SELECT 
p.data_pedido, 
ip.produto, 
ip.quantidade 
FROM pedidos p
INNER JOIN itens_pedido ip ON ip.pedido_id = p.id;

-- Desafio 01: transformar essa lista de itens em um Relatório de Faturamento por Cliente agrupado, 
-- calculando o total gasto por cada um e filtrando apenas quem comprou mais de R$ 5.000,00.
SELECT 
    c.nome AS nome_cliente,
    SUM(ip.quantidade * ip.preco_unitario) AS total_faturado
FROM pedidos p
INNER JOIN clientes c ON p.cliente_id = c.id
INNER JOIN itens_pedido ip ON ip.pedido_id = p.id
GROUP BY c.nome
HAVING SUM(ip.quantidade * ip.preco_unitario) > 5000;


