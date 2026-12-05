/*
===============================================================================
Projeto : Olist SQL Project
Arquivo : 17_funcoes_de_data.sql
Objetivo: Extrair partes de datas (ano, mês) com STRFTIME para identificar o
          período dos dados e filtrar pedidos por mês.
Banco   : SQLite (data/olist.db)
Autora  : sammigrocha
===============================================================================
Convenções
- No SQLite, datas são armazenadas como texto (ex.: 2018-10-17 17:30:18).
- STRFTIME(formato, data): o formato é um código com % que indica a parte
  extraída ('%Y' = ano, '%m' = mês, '%d' = dia).
- O resultado de STRFTIME é texto; valores de comparação vão entre aspas.
- No WHERE, usar a função completa (e não o apelido) por portabilidade.
- Comentários ao final da linha indicam o número de linhas retornado.
===============================================================================
*/


/* -----------------------------------------------------------------------------
   1. PERÍODO DOS DADOS
   Pergunta: em quais anos houve pedidos?
----------------------------------------------------------------------------- */

SELECT DISTINCT STRFTIME('%Y', order_purchase_timestamp) AS ano
FROM olist_orders_dataset
ORDER BY ano;                                                           -- 3 | 2016, 2017, 2018


/* -----------------------------------------------------------------------------
   2. PEDIDOS DE UM MÊS ESPECÍFICO
   Pergunta: quais foram as últimas compras de dezembro de 2017?
----------------------------------------------------------------------------- */

SELECT order_id, order_purchase_timestamp,
       STRFTIME('%Y', order_purchase_timestamp) AS ano,
       STRFTIME('%m', order_purchase_timestamp) AS mes
FROM olist_orders_dataset
WHERE STRFTIME('%Y', order_purchase_timestamp) = '2017'
  AND STRFTIME('%m', order_purchase_timestamp) = '12'
ORDER BY order_purchase_timestamp DESC
LIMIT 5;                                                                -- 5 | mais recente: 2017-12-31 23:29:31

/* Validação: as colunas ano e mês exibem 2017 e 12 em todas as linhas,
   confirmando que o filtro selecionou apenas dezembro de 2017.
   Observação: o código de formato ('%Y', '%m') fica dentro de STRFTIME; o
   valor procurado ('2017', '12') fica após o operador de comparação. */