/*
===============================================================================
Projeto : Olist SQL Project
Arquivo : 21_somas.sql
Objetivo: Calcular totais com SUM (pagamentos, itens e frete) e comparar
          valores monetários agregados.
Banco   : SQLite (data/olist.db)
Autora  : sammigrocha
===============================================================================
Convenções
- SUM soma os valores de uma coluna numérica e ignora valores NULL.
- O WHERE é aplicado antes da soma; sem linhas correspondentes, SUM retorna
  NULL (e não 0).
- ROUND(SUM(coluna), 2) limita o resultado a 2 casas decimais.
- Valores monetários em reais (R$).
===============================================================================
*/


/* -----------------------------------------------------------------------------
   1. TOTAL PAGO
   Pergunta: qual o valor total dos pagamentos registrados?
----------------------------------------------------------------------------- */

SELECT ROUND(SUM(payment_value), 2) AS total_pago
FROM olist_order_payments_dataset;                                      -- 16.008.872,12


/* -----------------------------------------------------------------------------
   2. TOTAL DE ITENS E FRETE
   Pergunta: qual o valor total vendido em itens e em frete?
----------------------------------------------------------------------------- */

SELECT SUM(price) AS total_itens,
       SUM(freight_value) AS total_frete,
       COUNT(*) AS itens
FROM olist_order_items_dataset;                                         -- 13.591.643,70 | 2.251.909,54 | 112.650

/* Análise:
   - O frete representa cerca de um sexto do valor dos itens.
   - Frete médio por item: 2.251.909,54 / 112.650, cerca de R$ 19,99.
   - Preço médio por item: 13.591.643,70 / 112.650, cerca de R$ 120,65.
   Observação: itens + frete = 15.843.553,24, abaixo do total pago
   (16.008.872,12); a diferença (cerca de R$ 165 mil) deve ser investigada
   com a junção das tabelas (causas possíveis, como juros de parcelamento,
   não são confirmadas apenas por estes dados). */


/* -----------------------------------------------------------------------------
   3. TOTAL POR FAIXA DE PREÇO
   Pergunta: qual o valor somado dos itens entre R$ 100 e R$ 200?
----------------------------------------------------------------------------- */

SELECT ROUND(SUM(price), 2) AS total_faixa
FROM olist_order_items_dataset
WHERE price BETWEEN 100 AND 200;                                        -- 3.886.493,99

/* Observação: os 27.111 itens dessa faixa (07_filtros_com_between.sql)
   somam R$ 3.886.493,99, cerca de 29% do valor total dos itens. */