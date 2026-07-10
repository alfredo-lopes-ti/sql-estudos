-- =======================================================================
-- DESAFIO 03: Relatório de Metas e Comissões de Vendas (Pasta: 02-avancado)
-- Contexto: Módulo de Recursos Humanos e Financeiro do ERP
-- =======================================================================

DROP DATABASE IF EXISTS erp_financeiro_db;
CREATE DATABASE erp_financeiro_db;
USE erp_financeiro_db;

-- 1. Criação das Tabelas
CREATE TABLE equipes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome_equipe VARCHAR(50) NOT NULL
);

CREATE TABLE vendedores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    equipe_id INT,
    FOREIGN KEY (equipe_id) REFERENCES equipes(id)
);

CREATE TABLE vendas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    vendedor_id INT NOT NULL,
    valor_venda DECIMAL(10,2) NOT NULL,
    data_venda DATE NOT NULL,
    FOREIGN KEY (vendedor_id) REFERENCES vendedores(id)
);

-- 2. Carga de Dados
INSERT INTO equipes (nome_equipe) VALUES ('Enterprise SC'), ('Inside Sales');

INSERT INTO vendedores (nome, equipe_id) VALUES 
('Mariana Santos', 1),
('Roberto Fonseca', 1),
('Aline Silveira', 2);

INSERT INTO vendas (vendedor_id, valor_venda, data_venda) VALUES 
(1, 15000.00, '2026-07-01'),
(1, 22000.00, '2026-07-04'),
(2, 4500.00, '2026-07-02'),
(3, 8000.00, '2026-07-03');

-- 3. Consulta Avançada: Cálculo de Comissão (5%) apenas para quem bateu a meta de 15k
-- Visão de Negócio: Automação de fechamento de folha de pagamento comercial sem erros de planilha.
SELECT 
    v.nome AS Vendedor,
    e.nome_equipe AS Regiao_Equipe,
    SUM(vd.valor_venda) AS Total_Vendido_Mes,
    SUM(vd.valor_venda) * 0.05 AS Comissao_A_Pagar
FROM vendas vd
INNER JOIN vendedores v ON vd.vendedor_id = v.id
INNER JOIN equipes e ON v.equipe_id = e.id
GROUP BY v.nome, e.nome_equipe
HAVING SUM(vd.valor_venda) >= 15000.00
ORDER BY Total_Vendido_Mes DESC;
