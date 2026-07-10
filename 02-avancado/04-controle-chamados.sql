-- =======================================================================
-- DESAFIO 04: Indicadores de SLA e Performance de Suporte (Pasta: 02-avancado)
-- Contexto: Módulo de Helpdesk / Relacionamento pós-venda ERP
-- =======================================================================

DROP DATABASE IF EXISTS erp_suporte_db;
CREATE DATABASE erp_suporte_db;
USE erp_suporte_db;

-- 1. Criação das Tabelas
CREATE TABLE niveis_prioridade (
    id INT AUTO_INCREMENT PRIMARY KEY,
    descricao_prioridade VARCHAR(20) NOT NULL,
    SLA_horas INT NOT NULL
);

CREATE TABLE analistas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome_analista VARCHAR(100) NOT NULL
);

CREATE TABLE chamados (
    id INT AUTO_INCREMENT PRIMARY KEY,
    analista_id INT NOT NULL,
    prioridade_id INT NOT NULL,
    tempo_resolucao_horas INT NOT NULL,
    FOREIGN KEY (analista_id) REFERENCES analistas(id),
    FOREIGN KEY (prioridade_id) REFERENCES niveis_prioridade(id)
);

-- 2. Carga de Dados
INSERT INTO niveis_prioridade (descricao_prioridade, SLA_horas) VALUES 
('Crítico', 4), 
('Alto', 8), 
('Médio', 24);

INSERT INTO analistas (nome_analista) VALUES ('Ricardo Freela'), ('Julia Tech');

INSERT INTO chamados (analista_id, prioridade_id, tempo_resolucao_horas) VALUES 
(1, 1, 3),  -- Dentro do SLA
(1, 1, 6),  -- Estourou o SLA
(2, 2, 5),  -- Dentro do SLA
(2, 1, 2),  -- Dentro do SLA
(1, 3, 12); -- Dentro do SLA

-- 3. Consulta Avançada: Média de Tempo de Resolução por Analista em Chamados Críticos
-- Visão de Negócio: Avaliar eficiência operacional de TI frente aos contratos de suporte corporativo (SLA).
SELECT 
    a.nome_analista AS Analista,
    np.descricao_prioridade AS Impacto,
    COUNT(c.id) AS Total_Chamados_Atendidos,
    AVG(c.tempo_resolucao_horas) AS Media_Horas_Resolucao
FROM chamados c
INNER JOIN analistas a ON c.analista_id = a.id
INNER JOIN niveis_prioridade np ON c.prioridade_id = np.id
WHERE np.descricao_prioridade = 'Crítico'
GROUP BY a.nome_analista, np.descricao_prioridade
ORDER BY Media_Horas_Resolucao ASC;
