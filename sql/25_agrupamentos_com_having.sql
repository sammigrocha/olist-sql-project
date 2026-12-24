/*
===============================================================================
Projeto : Olist SQL Project
Arquivo : 25_agrupamentos_com_having.sql
Objetivo: Filtrar grupos formados por GROUP BY com HAVING e combiná-lo com
          WHERE para responder perguntas de negócio sobre clientes, pedidos e
          pagamentos.
Banco   : SQLite (data/olist.db)
Autora  : sammigrocha
===============================================================================
Convenções
- WHERE filtra linhas antes do agrupamento; HAVING filtra grupos depois do
  agrupamento e pode usar agregações (COUNT, SUM, AVG...).
- Ordem das cláusulas: SELECT, FROM, WHERE, GROUP BY, HAVING, ORDER BY, LIMIT.
- No HAVING usa-se a agregação completa (e não o apelido), por portabilidade.
===============================================================================
*/


/* -----------------------------------------------------------------------------
   1. ESTADOS COM MAIS DE 5.000 CLIENTES
   Pergunta: quais estados concentram mais de 5.000 clientes?
----------------------------------------------------------------------------- */

SELECT customer_state, COUNT(*) AS clientes
FROM olist_customers_dataset
GROUP BY customer_state
HAVING COUNT(*) > 5000
ORDER BY clientes DESC;
/* SP 41.746 | RJ 12.852 | MG 11.635 | RS 5.466 | PR 5.045   (5 estados) */


/* -----------------------------------------------------------------------------
   2. STATUS MENOS FREQUENTES
   Pergunta: quais status de pedido têm menos de 1.000 pedidos?
----------------------------------------------------------------------------- */

SELECT order_status, COUNT(*) AS pedidos
FROM olist_orders_dataset
GROUP BY order_status
HAVING COUNT(*) < 1000
ORDER BY pedidos DESC;
/* canceled 625 | unavailable 609 | invoiced 314 | processing 301 |
   created 5 | approved 2   (6 status) */

/* Observação: delivered (96.478) e shipped (1.107) ficam de fora por
   superarem 1.000 pedidos. */


/* -----------------------------------------------------------------------------
   3. WHERE E HAVING COMBINADOS
   Pergunta: quais tipos de pagamento somam mais de R$ 300.000, considerando
   apenas pagamentos com valor positivo?
----------------------------------------------------------------------------- */

SELECT payment_type, ROUND(SUM(payment_value), 2) AS total_pago
FROM olist_order_payments_dataset
WHERE payment_value > 0
GROUP BY payment_type
HAVING SUM(payment_value) > 300000
ORDER BY total_pago DESC;
/* credit_card 12.542.084,19 | boleto 2.869.361,27 | voucher 379.436,87
   (3 tipos) */

/* Passo a passo: (1) WHERE remove os pagamentos com valor zero; (2) GROUP BY
   forma um grupo por tipo; (3) HAVING mantém os grupos com soma acima de
   300.000; (4) ORDER BY ordena o resultado.
   Observação: o WHERE não altera as somas (zero não muda uma soma), mas
   alteraria contagens de pagamentos. O debit_card (217.989,79) fica abaixo do
   corte. */


/* -----------------------------------------------------------------------------
   4. PAGAMENTOS SEM TIPO DEFINIDO
   Pergunta: quantos pagamentos têm o tipo 'not_defined' e quais os valores?
----------------------------------------------------------------------------- */

SELECT order_id, payment_value
FROM olist_order_payments_dataset
WHERE payment_type = 'not_defined';                                     -- 3 linhas, todas com valor 0.0

/* Achado de qualidade de dados: 3 pagamentos sem tipo definido e com valor
   zero. Não afetam as somas de valores. Pendência: identificar os pedidos
   correspondentes (por exemplo, o status) após o estudo de JOINs. */