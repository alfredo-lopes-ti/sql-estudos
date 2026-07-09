-- =======================================================================
-- SCRIPT 01: Definição de Estrutura (DDL)
-- Objetivo: Criar a base de dados e as tabelas com integridade referencial.
-- =======================================================================

-- 1. Criação do banco de dados (Schema)
CREATE DATABASE IF NOT EXISTS estudo_fundamentos;
USE estudo_fundamentos;

-- 2. Criação da tabela de Clientes
-- Nota de Consultoria: Usamos VARCHAR para textos variáveis e DECIMAL para valores.
-- O INT AUTO_INCREMENT gera chaves primárias automáticas, padrão na maioria dos ERPs.
CREATE TABLE IF NOT EXISTS clientes (
    id INT AUTO_INCREMENT,
    razao_social VARCHAR(150) NOT NULL,
    cnpj CHAR(14) NOT NULL,
    cidade VARCHAR(100) DEFAULT 'Blumenau', -- Valor padrão caso não seja informado
    estado CHAR(2) DEFAULT 'SC',
    data_cadastro DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_clientes PRIMARY KEY (id),
    CONSTRAINT uq_clientes_cnpj UNIQUE (cnpj) -- Garante que não haverá CNPJ duplicado
);

-- 3. Criação da tabela de Pedidos (Relacionamento 1:N com Clientes)
-- Importante: A chave estrangeira (FOREIGN KEY) garante a integridade. 
-- O sistema não vai deixar criar um pedido para um cliente que não existe.
CREATE TABLE IF NOT EXISTS pedidos (
    id INT AUTO_INCREMENT,
    cliente_id INT NOT NULL,
    numero_pedido VARCHAR(20) NOT NULL,
    valor_total DECIMAL(12, 2) NOT NULL, -- 12 dígitos no total, 2 casas decimais
    status_pedido VARCHAR(20) DEFAULT 'PENDENTE',
    CONSTRAINT pk_pedidos PRIMARY KEY (id),
    CONSTRAINT fk_pedidos_clientes FOREIGN KEY (cliente_id) REFERENCES clientes (id)
);