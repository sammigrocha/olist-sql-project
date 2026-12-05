/*
===============================================================================
Projeto : Olist SQL Project
Arquivo : 16_funcoes_de_numero.sql
Objetivo: Aplicar funções numéricas (ROUND) a valores de pagamento e comparar
          níveis de arredondamento.
Banco   : SQLite (data/olist.db)
Autora  : sammigrocha
===============================================================================
Convenções
- ROUND(número, casas) arredonda para a quantidade de casas decimais indicada.
- O separador decimal é o ponto (13664.1); a vírgula separa os argumentos.
- A função altera apenas o resultado da consulta, e não a tabela.
- Comentários ao final da linha indicam o número de linhas retornado.
===============================================================================
*/


/* -----------------------------------------------------------------------------
   1. ARREDONDAMENTO DOS MAIORES PAGAMENTOS
   Pergunta: como os maiores valores de pagamento ficam com menos casas
   decimais?
   Coluna utilizada: payment_value (valor do pagamento, em reais).
----------------------------------------------------------------------------- */

-- Arredondamento para 0 casas (valor inteiro)
SELECT order_id, payment_value, ROUND(payment_value, 0) AS valor_inteiro
FROM olist_order_payments_dataset
ORDER BY payment_value DESC
LIMIT 5;                                                                -- 5 | primeira linha: 13664.0

-- Arredondamento para 1 casa decimal
SELECT order_id, payment_value, ROUND(payment_value, 1) AS valor_1_casa
FROM olist_order_payments_dataset
ORDER BY payment_value DESC
LIMIT 5;                                                                -- 5 | primeira linha: 13664.1

/* Observação: quanto menor o número de casas mantidas, maior pode ser a
   diferença para o valor original (até 0,5 com 0 casas e até 0,05 com 1
   casa). Na primeira linha, o arredondamento para 0 casas (13664.0) ficou
   mais distante do valor original que o de 1 casa (13664.1). */


/* -----------------------------------------------------------------------------
   2. CÁLCULO ENTRE COLUNAS E VALOR ABSOLUTO (ABS)
   Pergunta: em quais itens o frete supera o preço do produto?
   Colunas utilizadas: price (preço do item) e freight_value (frete do item).
----------------------------------------------------------------------------- */

-- Itens com a menor diferença entre preço e frete (mais negativa primeiro)
SELECT order_id, price, freight_value, price - freight_value AS diferenca
FROM olist_order_items_dataset
ORDER BY diferenca ASC
LIMIT 5;                                                                -- 5

-- Mesma consulta, com a distância absoluta entre preço e frete
SELECT order_id, price, freight_value,
       price - freight_value AS diferenca,
       ABS(price - freight_value) AS distancia
FROM olist_order_items_dataset
ORDER BY diferenca ASC
LIMIT 5;                                                                -- 5

/* Resultado (primeira linha): price 74.9, freight_value 215.43,
   diferenca -140.53, distancia 140.53.
   Interpretação: diferenca negativa indica que o frete é maior que o preço do
   item; ABS retorna apenas o tamanho dessa diferença, sem o sinal.
   Observação: o apelido pode ser usado no ORDER BY, mas não no WHERE em
   outros bancos (ver 12_aliases.sql). */