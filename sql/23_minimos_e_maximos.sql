/*
===============================================================================
Projeto : Olist SQL Project
Arquivo : 23_minimos_e_maximos.sql
Objetivo: Identificar menor e maior valor de colunas numéricas e de data com
          MIN e MAX, e comparar com a ordenação seguida de LIMIT 1.
Banco   : SQLite (data/olist.db)
Autora  : sammigrocha
===============================================================================
Convenções
- MIN e MAX retornam um único valor (o menor e o maior) e ignoram NULL.
- Funcionam com números, datas (texto no formato ano-mês-dia) e textos.
- Para obter o registro completo associado ao extremo, usar ORDER BY com
  LIMIT 1.
- Comentários ao final da linha indicam o resultado.
===============================================================================
*/


/* -----------------------------------------------------------------------------
   1. FAIXA DE PREÇOS DOS ITENS
   Pergunta: quais são o menor e o maior preço de item vendido?
----------------------------------------------------------------------------- */

SELECT MIN(price) AS mais_barato,
       MAX(price) AS mais_caro
FROM olist_order_items_dataset;                                         -- 0.85 | 6735.0


/* -----------------------------------------------------------------------------
   2. PERÍODO DAS COMPRAS
   Pergunta: qual o intervalo de datas das compras registradas?
----------------------------------------------------------------------------- */

SELECT MIN(order_purchase_timestamp) AS primeira_compra,
       MAX(order_purchase_timestamp) AS ultima_compra
FROM olist_orders_dataset;                                              -- 2016-09-04 21:15:19 | 2018-10-17 17:30:18

/* Resultado: os pedidos vão de 04/09/2016 a 17/10/2018, cerca de 25 meses. */


/* -----------------------------------------------------------------------------
   3. MAX x ORDER BY ... LIMIT 1
   Pergunta: a qual pedido pertence o item mais caro?
----------------------------------------------------------------------------- */

SELECT order_id, price
FROM olist_order_items_dataset
ORDER BY price DESC
LIMIT 1;                                    -- 0812eb902a67711a1cb742b3cdaa65ae | 6735.0

/* Observação: MAX(price) retorna apenas o valor (6735.0); ORDER BY com
   LIMIT 1 retorna a linha completa, incluindo o order_id do item. O preço
   coincide com o MAX obtido na seção 1. */