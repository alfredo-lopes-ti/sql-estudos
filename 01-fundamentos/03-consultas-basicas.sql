-- =======================================================================
-- SCRIPT 03: Consultas e Visão de Negócio (DQL)
-- Objetivo: Extrair relatórios operacionais e gerenciais básicos.
-- =======================================================================

USE estudo_fundamentos;

-- Consulta 1: Listagem simples de clientes de Santa Catarina
-- Foco operacional: Saber onde estão concentrados os clientes do estado polo.
SELECT id, razao_social, cidade 
FROM clientes 
WHERE estado = 'SC'
ORDER BY cidade ASC;


-- Consulta 2: Relatório Gerencial unindo tabelas (INNER JOIN)
-- Visão de Negócio: O comercial precisa ver o nome do cliente e o número do pedido juntos.
-- Exibir apenas códigos (IDs) não gera valor para o usuário final do ERP.
SELECT 
    c.razao_social AS 'Cliente',
    p.numero_pedido AS 'Número do Pedido',
    p.valor_total AS 'Valor do Pedido',
    p.status_pedido AS 'Status'
FROM pedidos p
INNER JOIN clientes c ON p.cliente_id = c.id
ORDER BY p.valor_total DESC;


-- Consulta 3: Indicador (KPI) de Faturamento Total por Cliente
-- Foco em BI: Agrupamento básico que serviria perfeitamente para um gráfico de barras no Power BI.
SELECT 
    c.razao_social AS 'Cliente',
    SUM(p.valor_total) AS 'Faturamento Acumulado',
    COUNT(p.id) AS 'Qtd Pedidos'
FROM pedidos p
INNER JOIN clientes c ON p.cliente_id = c.id
WHERE p.status_pedido = 'FATURADO' -- Apenas o que de fato virou receita
GROUP BY c.razao_social
ORDER BY [Faturamento Acumulado] DESC;