/*
===============================================================================
Projeto : Olist SQL Project
Arquivo : 22_medias.sql
Objetivo: Calcular médias com AVG e compará-las com a divisão manual
          SUM / COUNT, avaliando o efeito de valores NULL e da divisão entre
          inteiros.
Banco   : SQLite (data/olist.db)
Autora  : sammigrocha
===============================================================================
Convenções
- AVG(coluna) = soma dos valores preenchidos / quantidade de valores
  preenchidos; ignora NULL.
- COUNT(*) conta todas as linhas; COUNT(coluna) conta apenas as preenchidas.
- Divisão entre inteiros descarta o resto; converter para REAL (CAST) preserva
  as casas decimais.
===============================================================================
*/


/* -----------------------------------------------------------------------------
   1. PREÇO MÉDIO DOS ITENS
   Pergunta: qual o preço médio e o frete médio por item vendido?
----------------------------------------------------------------------------- */

SELECT ROUND(AVG(price), 2) AS preco_medio
FROM olist_order_items_dataset;                                         -- 120,65

SELECT ROUND(SUM(price) / COUNT(*), 2) AS preco_medio,
       ROUND(SUM(freight_value) / COUNT(*), 2) AS frete_medio
FROM olist_order_items_dataset;                                         -- 120,65 | 19,99

/* Observação: o frete médio (19,99) equivale a cerca de 16,6% do preço médio
   (120,65). O AVG e a divisão manual coincidem porque price não possui NULL. */


/* -----------------------------------------------------------------------------
   2. AVG x DIVISÃO MANUAL COM VALORES AUSENTES
   Pergunta: por que a média do peso difere conforme a forma de cálculo?
   Coluna utilizada: product_weight_g (INTEGER, em gramas, com 2 valores NULL).
----------------------------------------------------------------------------- */

SELECT COUNT(*) - COUNT(product_weight_g) AS sem_peso
FROM olist_products_dataset;                                            -- 2

SELECT ROUND(AVG(product_weight_g), 2) AS peso_medio_avg,
       ROUND(SUM(product_weight_g) / COUNT(*), 2) AS divisao_inteira,
       ROUND(CAST(SUM(product_weight_g) AS REAL) / COUNT(*), 2) AS divisao_count_star,
       ROUND(CAST(SUM(product_weight_g) AS REAL) / COUNT(product_weight_g), 2) AS divisao_count_coluna
FROM olist_products_dataset;                                            -- 2276,47 | 2276,0 | 2276,33 | 2276,47

/* Conclusões:
   - SUM / COUNT(*) entre inteiros descarta os decimais (2276,0): convertê-lo
     para REAL com CAST preserva as casas (2276,33).
   - COUNT(*) conta também os 2 produtos sem peso, e o divisor fica maior
     (32.951 em vez de 32.949), reduzindo a média (2276,33).
   - COUNT(coluna) e AVG consideram apenas os valores preenchidos e coincidem
     (2276,47).
   Por isso, AVG é a forma mais segura de calcular médias. */