-- =======================================================================
-- SCRIPT 05: Sistema de Controle de Projetos de TI
-- Correção de Causa Raiz: Ajustada a sintaxe do VARCHAR NOT NULL que continha erro.
-- =======================================================================

DROP DATABASE IF EXISTS projetos_db;
CREATE DATABASE projetos_db;
USE projetos_db;

-- 1. Criação da Tabela com Correções Estruturais
CREATE TABLE projetos (
    id INT AUTO_INCREMENT,
    nome_projeto VARCHAR(100) NOT NULL, -- Correção: O tamanho do VARCHAR vem antes do NOT NULL
    responsavel VARCHAR(100) NOT NULL,
    orcamento DECIMAL(10, 2) NOT NULL,
    horas_estimadas INT NOT NULL,
    fase VARCHAR(50) DEFAULT 'PLANEJAMENTO',
    CONSTRAINT pk_projetos PRIMARY KEY (id)
);

-- 2. Inserção das Informações do Portfólio
INSERT INTO projects_db.projetos (nome_projeto, responsavel, orcamento, horas_estimadas, fase) VALUES 
('App Mobile Clientes', 'Rodrigo', 25000.00, 120, 'DESENVOLVIMENTO'),
('Migração de Banco de Dados', 'Aline', 8500.00, 40, 'PLANEJAMENTO'),
('Portal Web E-commerce', 'Rodrigo', 45000.00, 200, 'TESTES'),
('Integração API Pix', 'Mateus', 3200.00, 15, 'FINALIZADO');

-- 3. Consultas de Tomada de Decisão (Foco em Gestão)

-- Consulta A: Projetos sob responsabilidade de um Gestor específico
SELECT nome_projeto, orcamento, fase 
FROM projetos 
WHERE responsavel = 'Rodrigo';

-- Consulta B: Análise de Custo por Hora (Métrica de Eficiência)
-- Descobre o valor monetário estimado de cada hora do projeto. Excelente para dashboards.
SELECT 
    nome_projeto, 
    responsavel, 
    orcamento, 
    horas_estimadas,
    ROUND((orcamento / horas_estimadas), 2) AS custo_por_hora
FROM projetos
ORDER BY custo_por_hora DESC;