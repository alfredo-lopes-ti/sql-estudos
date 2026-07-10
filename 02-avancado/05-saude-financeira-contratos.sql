-- =======================================================================
-- DESAFIO 05: Auditoria de Contratos Recorrentes / Churn (Pasta: 02-avancado)
-- Contexto: Gestão de Contratos de TI e Faturamento Recorrente (SaaS/ERP)
-- =======================================================================

DROP DATABASE IF EXISTS erp_contratos_db;
CREATE DATABASE erp_contratos_db;
USE erp_contratos_db;

-- 1. Criação das Tabelas
CREATE TABLE planos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome_plano VARCHAR(50) NOT NULL,
    valor_mensal DECIMAL(10,2) NOT NULL
);

CREATE TABLE empresas_cliente (
    id INT AUTO_INCREMENT PRIMARY KEY,
    razao_social VARCHAR(100) NOT NULL,
    cidade VARCHAR(50) NOT NULL
);

CREATE TABLE assinaturas_ativas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    empresa_id INT NOT NULL,
    plano_id INT NOT NULL,
    meses_vigencia INT NOT NULL,
    FOREIGN KEY (empresa_id) REFERENCES empresas_cliente(id),
    FOREIGN KEY (plano_id) REFERENCES planos(id)
);

-- 2. Carga de Dados
INSERT INTO planos (nome_plano, valor_mensal) VALUES 
('Enterprise Full', 2500.00), 
('Standard SaaS', 850.00);

INSERT INTO empresas_cliente (razao_social, cidade) VALUES 
('Malharia Vale do Itajaí', 'Blumenau'),
('Têxtil Garcia', 'Blumenau'),
('Logística Express', 'Joinville');

INSERT INTO assinaturas_ativas (empresa_id, plano_id, meses_vigencia) VALUES 
(1, 1, 12), -- 2500 * 12 = 30000
(2, 2, 6),  -- 850 * 6 = 5100
(3, 1, 24); -- 2500 * 24 = 60000

-- 3. Consulta Avançada: Valor de Contrato Anualizado (LTV) por Cidade do Cliente
-- Visão de Negócio: Mapeamento de receita previsível (ARR) para direcionar investimentos de expansão regional.
SELECT 
    ec.cidade AS Polo_Regional,
    COUNT(aa.id) AS Quantidade_Contratos,
    SUM(p.valor_mensal * aa.meses_vigencia) AS Valor_Total_Contratado,
    AVG(p.valor_mensal) AS Ticket_Medio_Mensal
FROM assinaturas_ativas aa
INNER JOIN empresas_cliente ec ON aa.empresa_id = ec.id
INNER JOIN planos p ON aa.plano_id = p.id
GROUP BY ec.cidade
HAVING Valor_Total_Contratado > 10000.00
ORDER BY Valor_Total_Contratado DESC;
