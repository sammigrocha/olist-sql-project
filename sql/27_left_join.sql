-- ============================================================
-- Arquivo: 27_left_join.sql
-- Assunto: LEFT JOIN e identificação de registros sem par (anti-join)
-- Base: Olist (SQLite)
-- Relação: olist_order_items_dataset.order_id (FK)
--          -> olist_orders_dataset.order_id (PK)
-- ============================================================

-- Pergunta 1: Existem pedidos sem nenhum item?
-- Resultado: 775 linhas
SELECT
    pedidos.order_id,
    pedidos.order_status
FROM olist_orders_dataset AS pedidos
LEFT JOIN olist_order_items_dataset AS itens
    ON pedidos.order_id = itens.order_id
WHERE itens.order_id IS NULL;

-- Pergunta 2: Quantos pedidos sem item há em cada status?
-- unavailable 603 | canceled 164 | created 5 | invoiced 2 | shipped 1
-- Ponto de atenção: 1 pedido "shipped" sem item registrado
SELECT
    pedidos.order_status,
    COUNT(*) AS total
FROM olist_orders_dataset AS pedidos
LEFT JOIN olist_order_items_dataset AS itens
    ON pedidos.order_id = itens.order_id
WHERE itens.order_id IS NULL
GROUP BY pedidos.order_status
ORDER BY total DESC;
