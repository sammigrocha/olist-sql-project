/*
===============================================================================
Projeto : Olist SQL Project
Arquivo : 18_tratamento_de_null.sql
Objetivo: Tratar valores ausentes (NULL) com COALESCE, substituindo-os por um
          rótulo explícito, e validar o resultado contra o filtro IS NULL.
Banco   : SQLite (data/olist.db)
Autora  : sammigrocha
===============================================================================
Convenções
- COALESCE(valor, substituto) retorna o primeiro argumento que não é NULL.
- A função altera apenas o resultado da consulta, e não a tabela.
- No WHERE, usar a função completa (e não o apelido) por portabilidade.
- Comentários ao final da linha indicam o número de linhas retornado.
===============================================================================
*/


/* -----------------------------------------------------------------------------
   1. PRODUTOS SEM CATEGORIA
   Pergunta: como exibir um rótulo explícito para produtos sem categoria?
   Contexto: 610 produtos sem categoria (14_verificacao_de_espacos.sql).
----------------------------------------------------------------------------- */

SELECT product_id, COALESCE(product_category_name, 'sem_categoria') AS categoria
FROM olist_products_dataset
WHERE product_category_name IS NULL
LIMIT 5;                                                                -- 5 | categoria: sem_categoria

SELECT product_id, COALESCE(product_category_name, 'sem_categoria') AS categoria
FROM olist_products_dataset
WHERE product_category_name IS NULL;                                    -- 610


/* -----------------------------------------------------------------------------
   2. FILTRO PELO RESULTADO DO COALESCE
   Pergunta: filtrar pelo rótulo equivale a filtrar por IS NULL?
----------------------------------------------------------------------------- */

SELECT product_id, COALESCE(product_category_name, 'sem_categoria') AS categoria
FROM olist_products_dataset
WHERE COALESCE(product_category_name, 'sem_categoria') = 'sem_categoria';  -- 610

/* Validação: 610 linhas, igual ao filtro IS NULL. O COALESCE só devolve
   'sem_categoria' quando a coluna é NULL (nenhuma categoria real possui esse
   nome), então os dois filtros selecionam o mesmo conjunto.
   Observação: a tabela permanece inalterada (a coluna continua NULL); a
   substituição ocorre apenas no resultado.
   Cuidado: o substituto deve fazer sentido para o dado; trocar NULL por 0 em
   uma coluna numérica pode distorcer cálculos como médias. */