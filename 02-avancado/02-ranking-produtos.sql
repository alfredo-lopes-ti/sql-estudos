-- =======================================================================
-- DESAFIO 02: Análise de Desempenho de Produtos (Pasta: 02-avancado)
-- Contexto: Curva ABC de Vendas e Giro de Estoque (Visão Comercial ERP)
-- =======================================================================

DROP DATABASE IF EXISTS erp_comercial_db;
CREATE DATABASE erp_comercial_db;
USE erp_comercial_db;

-- 1. Criação das Tabelas
CREATE TABLE categorias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome_categoria VARCHAR(50) NOT NULL
);

CREATE TABLE produtos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome_produto VARCHAR(100) NOT NULL,
    categoria_id INT,
    FOREIGN KEY (categoria_id) REFERENCES categorias(id)
);

CREATE TABLE itens_venda (
    id INT AUTO_INCREMENT PRIMARY KEY,
    produto_id INT NOT NULL,
    quantidade_vendida INT NOT NULL,
    valor_total_item DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (produto_id) REFERENCES produtos(id)
);

-- 2. Carga de Dados para Simulação
INSERT INTO categorias (nome_categoria) VALUES ('Hardwares'), ('Licenças SaaS'), ('Serviços Cloud');

INSERT INTO produtos (nome_produto, categoria_id) VALUES 
('Servidor Dell PowerEdge', 1),
('Licença Anual CRM BI', 2),
('Migração de Banco de Dados', 3),
('Switch Cisco 24p', 1);

INSERT INTO itens_venda (produto_id, quantidade_vendida, valor_total_item) VALUES 
(1, 2, 24000.00),
(2, 10, 15000.00),
(3, 1, 4500.00),
(1, 1, 12000.00),
(4, 5, 7500.00);

-- 3. Consulta Avançada: Ranking de Faturamento por Produto e Categoria
-- Visão de Negócio: Identificar os produtos "Carro-Chefe" (Curva A) para estratégias de compras.
SELECT 
    p.nome_produto AS Produto,
    c.nome_categoria AS Categoria,
    SUM(iv.quantidade_vendida) AS Total_Unidades_Vendidas,
    SUM(iv.valor_total_item) AS Faturamento_Acumulado
FROM itens_venda iv
INNER JOIN produtos p ON iv.produto_id = p.id
INNER JOIN categorias c ON p.categoria_id = c.id
GROUP BY p.nome_produto, c.nome_categoria
HAVING SUM(iv.valor_total_item) >= 10000.00
ORDER BY Faturamento_Acumulado DESC;
