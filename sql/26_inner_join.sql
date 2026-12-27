-- ============================================================
-- Arquivo: 26_inner_join.sql
-- Assunto: INNER JOIN entre pedidos e clientes
-- Base: Olist (SQLite)
-- Relação: olist_orders_dataset.customer_id (FK)
--          -> olist_customers_dataset.customer_id (PK)
-- ============================================================

-- Pergunta 1: Qual é a cidade do cliente de cada pedido?
-- Resultado: 99.441 linhas (mesmo total de pedidos)
SELECT
    pedidos.order_id,
    clientes.customer_city
FROM olist_orders_dataset AS pedidos
INNER JOIN olist_customers_dataset AS clientes
    ON pedidos.customer_id = clientes.customer_id;

-- Pergunta 2: Quantos pedidos vieram de cada estado?
-- Resultado: 27 linhas
-- Top 3: SP 41.746 | RJ 12.852 | MG 11.635 (66,6% do total)
SELECT
    clientes.customer_state,
    COUNT(pedidos.order_id) AS total_pedidos
FROM olist_orders_dataset AS pedidos
INNER JOIN olist_customers_dataset AS clientes
    ON pedidos.customer_id = clientes.customer_id
GROUP BY clientes.customer_state
ORDER BY total_pedidos DESC;

