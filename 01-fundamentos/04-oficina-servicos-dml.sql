-- =======================================================================
-- SCRIPT 04: Sistema de Gestão de Serviços (Oficina Automotiva)
-- Objetivo: Praticar controle de status, precificação e relatórios de O.S.
-- =======================================================================

-- 1. Criação e Configuração do Ambiente (DDL)
DROP DATABASE IF EXISTS oficina_db;
CREATE DATABASE oficina_db;
USE oficina_db;

-- Criando a tabela utilizando padronização snake_case (melhor prática de mercado)
CREATE TABLE servicos ( 
    id INT AUTO_INCREMENT,
    cliente VARCHAR(100) NOT NULL,
    veiculo VARCHAR(50) NOT NULL,
    descricao_defeito VARCHAR(150),
    valor_total DECIMAL(10, 2) NOT NULL DEFAULT 0.00, -- Evita valores nulos em faturamento
    status_servico VARCHAR(30) DEFAULT 'PENDENTE',    -- Nome mais descritivo que apenas 'status'
    data_registro DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_servicos PRIMARY KEY (id)
);

-- 2. Carga Inicial de Dados (DML)
INSERT INTO servicos (cliente, veiculo, descricao_defeito, valor_total, status_servico) VALUES 
('Marcos', 'Gol G5', 'Troca de óleo e filtros', 250.50, 'CONCLUIDO'),
('Beatriz Lima', 'Civic', 'Alinhamento e balanceamento', 180.00, 'PENDENTE'),
('Roberto Alves', 'Hilux', 'Revisão completa da injeção eletrônica', 1200.00, 'EM ANDAMENTO'),
('Aline Dias', 'Onix', 'Troca de bateria e testes elétricos', 450.00, 'PENDENTE');

-- 3. Consultas Analíticas (DQL com Visão de Negócio)

-- Consulta A: Auditoria de Serviços de Alto Valor
-- Importante para o gestor monitorar faturamentos expressivos ou aprovações pendentes.
SELECT id, cliente, veiculo, valor_total, status_servico
FROM servicos
WHERE valor_total > 400.00
ORDER BY valor_total DESC;

-- Consulta B: Indicador de Backlog (Fila de Trabalho)
-- Visão Gerencial: Quantos serviços ainda precisam ser executados para faturar?
SELECT status_servico, COUNT(*) AS qtd_servicos, SUM(valor_total) AS receita_prevista
FROM servicos
GROUP BY status_servico;