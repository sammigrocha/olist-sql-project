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


/* -----------------------------------------------------------------------------
   3. VALORES DISTINTOS: PEDIDOS x PESSOAS
   Pergunta: o número de linhas da tabela de clientes corresponde ao número de
   pessoas diferentes?
   COUNT(DISTINCT coluna) conta cada valor uma única vez.
----------------------------------------------------------------------------- */

SELECT COUNT(*) AS linhas,
       COUNT(DISTINCT customer_id) AS ids_diferentes,
       COUNT(DISTINCT customer_unique_id) AS pessoas_diferentes
FROM olist_customers_dataset;                                           -- 1 linha: 99.441 | 99.441 | 96.096

/* Achado:
   - customer_id é único por linha (99.441 valores): identifica o cadastro de
     um pedido e muda a cada compra.
   - customer_unique_id identifica a pessoa (96.096 valores) e se repete
     quando a mesma pessoa faz mais de um pedido.
   - Diferença: 99.441 - 96.096 = 3.345 linhas referentes a compras repetidas.
   Consequência: contar clientes por COUNT(*) ou por customer_id retorna o
   número de pedidos (99.441), e não de pessoas; o número de pessoas é obtido
   com COUNT(DISTINCT customer_unique_id).
   Cuidado: sem o DISTINCT, COUNT(customer_unique_id) retorna 99.441, pois
   conta todas as linhas com valor. */