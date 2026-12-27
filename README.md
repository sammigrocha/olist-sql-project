# Olist SQL Project

Análise de dados de e-commerce com SQL, usando o dataset público da Olist e o SQLite.

> **Status:** em desenvolvimento. Este README é atualizado a cada etapa concluída.

## Objetivo

Construir uma análise de dados completa sobre o e-commerce brasileiro, cobrindo exploração, validação da qualidade dos dados, consultas analíticas e modelagem, com todas as consultas documentadas e versionadas.

## Dataset

[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) (Kaggle): cerca de 100 mil pedidos feitos entre 2016 e 2018 em marketplaces brasileiros, distribuídos em 9 tabelas.

| Tabela | Conteúdo |
|---|---|
| `olist_customers_dataset` | clientes e localização |
| `olist_orders_dataset` | pedidos, status e datas |
| `olist_order_items_dataset` | itens de cada pedido e preços |
| `olist_order_payments_dataset` | pagamentos dos pedidos |
| `olist_order_reviews_dataset` | avaliações dos clientes |
| `olist_products_dataset` | produtos e categorias |
| `olist_sellers_dataset` | vendedores e localização |
| `olist_geolocation_dataset` | coordenadas por CEP |
| `product_category_name_translation` | tradução das categorias para o inglês |

## Ferramentas

- SQL (dialeto SQLite)
- DB Browser for SQLite
- Git e GitHub

## Estrutura do projeto

```
olist-sql-project/
├── README.md
├── .gitignore
└── sql/          consultas SQL, numeradas por etapa
```

A pasta `data/` (arquivos CSV e banco `olist.db`) existe apenas no ambiente local e não é versionada, devido ao tamanho dos arquivos.

## Como reproduzir

1. Baixe o dataset no Kaggle e extraia os 9 arquivos `.csv`.
2. No DB Browser for SQLite, crie um banco chamado `olist.db` na pasta `data/`.
3. Importe cada `.csv` (Arquivo > Importar > Tabela de arquivo CSV), com a opção de nomes de coluna na primeira linha, mantendo o nome da tabela igual ao do arquivo.
4. Grave as alterações e execute os arquivos da pasta `sql/`.

## Consultas

| Arquivo | Conteúdo |
|---|---|
| `01_exploracao_inicial.sql` | reconhecimento das tabelas, recortes por estado e status |
| `02_valores_distintos.sql` | valores distintos de colunas categóricas e validação dos status |
| `03_filtros_com_and.sql` | filtros combinados e validação geográfica |
| `04_filtros_com_or.sql` | filtros alternativos por estado e status |
| `05_filtros_com_in.sql` | filtros por lista de valores |
| `06_filtros_com_not.sql` | complementos de conjuntos (NOT IN) |
| `07_filtros_com_between.sql` | filtros por faixa de preço |
| `08_filtros_com_like.sql` | busca de texto por padrão |
| `09_valores_nulos_e_qualidade.sql` | valores ausentes e consistência entre status e data |
| `10_ordenacao.sql` | ordenação de resultados |
| `11_limit.sql` | rankings por preço e data |
| `12_aliases.sql` | apelidos de colunas |
| `13_funcoes_de_texto.sql` | funções de texto e inconsistências de grafia |
| `14_verificacao_de_espacos.sql` | verificação de espaços sobrando e produtos sem categoria |
| `15_padronizacao_de_texto.sql` | padronização de grafia de cidades com REPLACE |
| `16_funcoes_de_numero.sql` | funções numéricas (ROUND, ABS) e relação entre preço e frete |
| `17_funcoes_de_data.sql` | extração de ano e mês e tempo de entrega |
| `18_tratamento_de_null.sql` | tratamento de valores ausentes com COALESCE |
| `19_conversao_de_tipos.sql` | conversão de tipos e divisão entre inteiros |
| `20_contagens.sql` | contagens e diferença entre pedidos e pessoas |
| `21_somas.sql` | somas de pagamentos, itens e frete |
| `22_medias.sql` | médias e comparação com a divisão manual |
| `23_minimos_e_maximos.sql` | menores e maiores valores e período das compras |
| `24_agrupamentos.sql` | contagens e somas por grupo (GROUP BY) |
| `25_agrupamentos_com_having.sql` | filtros de grupos com HAVING, combinados com WHERE |
| `26_inner_join.sql` | junção de pedidos e clientes (INNER JOIN) |

## Principais achados até agora

**Volume e distribuição**
- A base tem 99.441 pedidos e 99.441 registros de clientes.
- São Paulo concentra cerca de 42% dos clientes (41.746).
- Cerca de 97% dos pedidos estão como `delivered` (96.478).
- Os preços dos itens vão de R$ 0,85 a R$ 6.735,00.
- Os pedidos vão de 04/09/2016 a 17/10/2018, as datas da primeira e da última compra registradas.
- SP (41.746), RJ (12.852) e MG (11.635) somam 66.233 dos 99.441 pedidos (66,6%).

**Clientes**
- A tabela de clientes tem 99.441 linhas, mas apenas 96.096 clientes distintos (`customer_unique_id`): o `customer_id` identifica o cadastro de cada pedido, e as 3.345 linhas excedentes correspondem a compras repetidas dos mesmos clientes.
- Contar clientes por `customer_id` retorna o número de pedidos, e não de pessoas.

**Valores monetários**
- Os 112.650 itens vendidos somam R$ 13.591.643,70, e o frete soma R$ 2.251.909,54.
- O preço médio por item é de R$ 120,65 e o frete médio é de R$ 19,99, cerca de 16,6% do preço.
- A faixa de R$ 100 a R$ 200 concentra 27.111 itens, cerca de 29% do valor total dos itens.
- O total de pagamentos (R$ 16.008.872,12) supera a soma de itens e frete (R$ 15.843.553,24) em R$ 165.318,88. A diferença ainda precisa ser investigada.
- O tempo entre compra e entrega vai de 0,5 a 209,6 dias.

**Qualidade dos dados**
- Os 8 status de pedido existentes somam exatamente o total de pedidos (99.441), sem lacunas.
- 8 pedidos estão como `delivered` sem data de entrega.
- 6 pedidos com data de entrega estão como `canceled`.
- A cidade de Paraty aparece com duas grafias (`parati`, 13 clientes, e `paraty`, 19), o que exige padronização antes de análises por cidade.
- Nenhum espaço sobrando foi encontrado nas colunas de cidade, estado e categoria verificadas.
- 610 produtos (cerca de 2% dos 32.951) não possuem categoria informada.
- 2 produtos não possuem peso informado, o que afeta médias calculadas com `COUNT(*)` em vez de `AVG`.

## Limitações

- O SQLite foi escolhido por simplicidade. Algumas funções e comportamentos (por exemplo, `LIKE` sem diferenciação de maiúsculas e `UPPER` sem tratar acentos) variam em outros bancos, como PostgreSQL, MySQL e SQL Server.
- Os nomes de cidade do dataset vêm sem acento e com grafias inconsistentes.
- A divisão entre números inteiros varia entre bancos (por exemplo, `7 / 2` retorna 3 no SQLite e 3,5 no MySQL); por isso os cálculos usam `CAST` para `REAL` quando o resultado decimal é necessário.

## Próximos passos

- Novas junções de tabelas (`LEFT JOIN` e múltiplos `JOIN`) para análises de vendas, entregas e avaliações.
- Subconsultas, CTEs e funções de janela para análises mais avançadas.
- Limpeza e padronização dos dados e modelagem.
