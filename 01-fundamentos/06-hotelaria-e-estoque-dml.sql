-- =======================================================================
-- SCRIPT 06: Controle de Inventário e Reservas (Hotelaria)
-- Objetivo: Dominar manipulação segura de dados (Updates e Deletes com chaves)
-- =======================================================================

DROP DATABASE IF EXISTS hotel_db;
CREATE DATABASE hotel_db;
USE hotel_db;

-- 1. Estrutura de Quartos
CREATE TABLE quartos (
    id INT AUTO_INCREMENT,
    numero INT NOT NULL,
    tipo VARCHAR(50) NOT NULL,
    preco_diaria DECIMAL(10, 2) NOT NULL,
    disponivel TINYINT(1) DEFAULT 1, -- Usando padrão booleano (1 para Sim, 0 para Não)
    CONSTRAINT pk_quartos PRIMARY KEY (id),
    CONSTRAINT uq_numero_quarto UNIQUE (numero)
);

-- 2. Carga de Dados do Exercício
INSERT INTO quartos (numero, tipo, preco_diaria, disponivel) VALUES 
(101, 'Standard', 150.00, 1),
(102, 'Standard', 150.00, 0),
(201, 'Luxo', 320.00, 1),
(301, 'Presidencial', 850.00, 1);

-- 3. Simulação de Operação em Tempo Real (Regra de Negócio do ERP)

-- Operação 1 (Check-in): O cliente entrou no Quarto 201 (id = 3). Alteramos a disponibilidade para 0.
-- Nota de Consultoria: Updates em produção SEMPRE devem usar a Chave Primária (ID) para evitar desastres.
UPDATE quartos 
SET disponivel = 0 
WHERE id = 3;

-- Operação 2 (Manutenção): O quarto 102 (id = 2) foi desativado temporariamente do inventário comercial.
DELETE FROM quartos 
WHERE id = 2;

-- 4. Validação dos Resultados
-- Consulta para o painel de reservas da recepção: Quais quartos estão prontos para venda abaixo de R$ 400?
SELECT numero, tipo, preco_diaria 
FROM quartos 
WHERE disponivel = 1 AND preco_diaria < 400.00;