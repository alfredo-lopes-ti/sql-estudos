-- =======================================================================
-- SCRIPT 02: Manipulação de Dados (DML)
-- Objetivo: Inserir dados de teste (massa de dados) para validação do fluxo.
-- =======================================================================

USE estudo_fundamentos;

-- 1. Inserindo Clientes
-- Note que omitimos as colunas 'cidade' e 'estado' no segundo cliente para testar o DEFAULT (Blumenau/SC)
INSERT INTO clientes (razao_social, cnpj, cidade, estado) 
VALUES ('Tech Solutions Corporate LTDA', '12345678000199', 'Joinville', 'SC');

INSERT INTO clientes (razao_social, cnpj) 
VALUES ('Padaria e Confeitaria Central', '98765432000188');

INSERT INTO clientes (razao_social, cnpj, cidade, estado) 
VALUES ('Logística Express S.A.', '45612378000155', 'Curitiba', 'PR');


-- 2. Inserindo Pedidos vinculados aos clientes criados acima
-- Cliente 1 (Tech Solutions) fez dois pedidos
INSERT INTO pedidos (cliente_id, numero_pedido, valor_total, status_pedido)
VALUES (1, 'PED-2026-001', 1500.50, 'FATURADO');

INSERT INTO pedidos (cliente_id, numero_pedido, valor_total, status_pedido)
VALUES (1, 'PED-2026-002', 450.00, 'PENDENTE');

-- Cliente 2 (Padaria) fez um pedido
INSERT INTO pedidos (cliente_id, numero_pedido, valor_total, status_pedido)
VALUES (2, 'PED-2026-003', 89.90, 'FATURADO');

-- Cliente 3 (Logística Express) fez um pedido de alto valor
INSERT INTO pedidos (cliente_id, numero_pedido, valor_total, status_pedido)
VALUES (3, 'PED-2026-004', 12500.00, 'FATURADO');