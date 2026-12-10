/*
===============================================================================
Projeto : Olist SQL Project
Arquivo : 20_contagens.sql
Objetivo: Contar registros com COUNT(*) e COUNT(coluna), reproduzindo e
          validando os totais obtidos nas etapas anteriores.
Banco   : SQLite (data/olist.db)
Autora  : sammigrocha
===============================================================================
Convenções
- Funções de agregação reduzem várias linhas a uma única linha de resultado.
- COUNT(*) conta todas as linhas; COUNT(coluna) conta apenas as linhas em que
  a coluna não é NULL.
- COUNT sempre retorna uma linha; sem linhas correspondentes, o valor é 0.
- O WHERE é aplicado antes da contagem.
===============================================================================
*/


/* -----------------------------------------------------------------------------
   1. TOTAIS DE REGISTROS
   Pergunta: quantos pedidos, pedidos entregues e clientes de SP existem?
----------------------------------------------------------------------------- */

SELECT COUNT(*) AS total
FROM olist_orders_dataset;                                              -- 99.441

SELECT COUNT(*) AS total
FROM olist_orders_dataset
WHERE order_status = 'delivered';                                       -- 96.478

SELECT COUNT(*) AS total
FROM olist_customers_dataset
WHERE customer_state = 'SP';                                            -- 41.746

/* Validação: os três totais coincidem com os obtidos antes pelo número de
   linhas do resultado (01_exploracao_inicial.sql). */


/* -----------------------------------------------------------------------------
   2. LINHAS x VALORES PREENCHIDOS
   Pergunta: quantos produtos têm categoria informada?
----------------------------------------------------------------------------- */

SELECT COUNT(*) AS total,
       COUNT(product_category_name) AS com_categoria,
       COUNT(*) - COUNT(product_category_name) AS sem_categoria
FROM olist_products_dataset;                                            -- 1 linha: 32.951 | 32.341 | 610

/* Validação: 32.341 + 610 = 32.951. A quantidade sem categoria (610) coincide
   com a obtida por IS NULL em 14_verificacao_de_espacos.sql, confirmando que
   COUNT(coluna) desconsidera valores NULL. */