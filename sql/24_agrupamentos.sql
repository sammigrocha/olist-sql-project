/*
===============================================================================
Projeto : Olist SQL Project
Arquivo : 24_agrupamentos.sql
Objetivo: Calcular contagens e somas por grupo (GROUP BY) para responder
          perguntas de negócio sobre pedidos, clientes e pagamentos.
Banco   : SQLite (data/olist.db)
Autora  : sammigrocha
===============================================================================
Convenções
- Ordem das cláusulas: SELECT, FROM, WHERE, GROUP BY, ORDER BY, LIMIT.
- GROUP BY forma um grupo por valor distinto da coluna e a agregação é
  calculada em cada grupo; o resultado tem uma linha por grupo.
- Colunas do SELECT que não são agregações devem estar no GROUP BY.
- O WHERE é aplicado antes do agrupamento.
- No GROUP BY usa-se a coluna; no ORDER BY pode-se usar o apelido.
===============================================================================
*/


/* -----------------------------------------------------------------------------
   1. PEDIDOS POR STATUS
   Pergunta: quantos pedidos existem em cada status?
----------------------------------------------------------------------------- */

SELECT order_status, COUNT(*) AS pedidos
FROM olist_orders_dataset
GROUP BY order_status
ORDER BY pedidos DESC;
/* delivered   96.478
   shipped      1.107
   canceled       625
   unavailable    609
   invoiced       314
   processing     301
   created          5
   approved         2 */

/* Validação: a soma dos 8 grupos é 99.441, igual ao total de pedidos.
   Cerca de 97% dos pedidos estão entregues. */


/* -----------------------------------------------------------------------------
   2. CLIENTES POR ESTADO
   Pergunta: quais os cinco estados com mais clientes?
----------------------------------------------------------------------------- */

SELECT customer_state, COUNT(*) AS clientes
FROM olist_customers_dataset
GROUP BY customer_state
ORDER BY clientes DESC
LIMIT 5;
/* SP  41.746
   RJ  12.852
   MG  11.635
   RS   5.466
   PR   5.045 */

/* Observação: os cinco estados concentram 76.744 clientes (cerca de 77% do
   total). Contagem por linhas da tabela de clientes, ou seja, por pedidos;
   para pessoas distintas, usar customer_unique_id (20_contagens.sql). */


/* -----------------------------------------------------------------------------
   3. VALOR PAGO POR TIPO DE PAGAMENTO
   Pergunta: quanto foi pago em cada tipo de pagamento?
----------------------------------------------------------------------------- */

SELECT payment_type, ROUND(SUM(payment_value), 2) AS total_pago
FROM olist_order_payments_dataset
GROUP BY payment_type
ORDER BY total_pago DESC;
/* credit_card  12.542.084,19
   boleto        2.869.361,27
   voucher         379.436,87
   debit_card      217.989,79
   not_defined           0,00 */

/* Validação: a soma dos grupos é 16.008.872,12, igual ao total pago obtido
   em 21_somas.sql. O cartão de crédito representa cerca de 78% do valor pago
   e o boleto cerca de 18%.
   Ponto de atenção: o tipo 'not_defined' tem valor total zero; investigar
   a quantidade de registros nessa condição. */