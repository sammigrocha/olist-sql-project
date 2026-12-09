/*
===============================================================================
Projeto : Olist SQL Project
Arquivo : 19_conversao_de_tipos.sql
Objetivo: Converter tipos de dados com CAST e evitar a perda de casas decimais
          em divisões entre números inteiros.
Banco   : SQLite (data/olist.db)
Autora  : sammigrocha
===============================================================================
Convenções
- CAST(valor AS tipo): o tipo (INTEGER, REAL ou TEXT) vem depois do AS dentro
  dos parênteses; o apelido da coluna fica fora dos parênteses.
- CAST AS INTEGER corta a parte decimal (não arredonda).
- A função altera apenas o resultado da consulta, e não a tabela.
- Comentários ao final da linha indicam o número de linhas retornado.
===============================================================================
*/


/* -----------------------------------------------------------------------------
   1. PESO DOS PRODUTOS EM QUILOS
   Pergunta: como converter o peso de gramas para quilos sem perder as casas
   decimais?
   Coluna utilizada: product_weight_g (INTEGER, em gramas).
----------------------------------------------------------------------------- */

SELECT product_id,
       product_weight_g,
       product_weight_g / 1000 AS kg_inteiro,
       CAST(product_weight_g AS REAL) / 1000 AS kg
FROM olist_products_dataset
ORDER BY product_weight_g DESC
LIMIT 5;                                                                -- 5 | primeira linha: 40425 g, kg_inteiro 40, kg 40.425

/* Observação: product_weight_g é INTEGER; a divisão entre dois inteiros
   descarta o resto (40425 / 1000 = 40). Converter um dos operandos para REAL
   preserva as casas decimais (40.425). */


/* -----------------------------------------------------------------------------
   NOTA SOBRE DIVISÃO ENTRE INTEIROS (DIFERENÇA ENTRE BANCOS)
   O resultado de 7 / 2 entre inteiros varia conforme o banco:
     SQLite, PostgreSQL, SQL Server : 3
     MySQL, Oracle                  : 3.5
   Por portabilidade, converter um dos operandos para REAL (ou escrever 7.0 / 2)
   quando o resultado decimal for necessário.
----------------------------------------------------------------------------- */