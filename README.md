# Análise de E-commerce Brasileiro (Olist)

Projeto de análise de dados de ponta a ponta com a base pública da Olist: limpeza em Python, consultas SQL no Databricks, modelagem dbt com testes e dashboard em Power BI com medidas DAX.

**Achado principal: entrega atrasada derruba a satisfação.** A nota média das avaliações é **4,29** nos pedidos entregues no prazo e **2,57** nos atrasados — uma queda de 1,72 ponto.

## Problema

Quais categorias e regiões geram mais receita, onde a entrega atrasa mais e como o atraso afeta a satisfação do cliente?

## Principais achados

- **99.441 pedidos** analisados, volume financeiro dos pedidos de **R$ 16,01 milhões** e ticket médio de **R$ 160,99**.
- Pico de vendas em **novembro/2017** (7.289 pedidos, ~R$ 1,15 milhão), compatível com a Black Friday.
- **Beleza e saúde** lidera a receita por categoria (~R$ 1,23 milhão); relógios e presentes vem logo atrás com ticket bem maior.
- **8,11%** das entregas atrasaram, mas o atraso varia muito por UF: **~24% em AL** contra **~6% em SP**. Norte e Nordeste concentram os maiores percentuais e os maiores tempos de entrega (média geral de **12,5 dias**; RR perto de 30 dias).
- Nota média geral de **4,09**, com **57,78%** de avaliações nota 5 — e a queda para 2,57 quando a entrega atrasa mostra onde está o maior risco de satisfação.

## Dashboard (Power BI)

![Dashboard de vendas](docs/dashboard-vendas.png)

![Dashboard de entregas e satisfação](docs/dashboard-entregas.png)

Arquivo do dashboard: `olist-dashboard.pbix` (duas páginas: Vendas e Entregas e satisfação).

## Como foi feito

| Etapa | Ferramenta | O que foi feito |
|---|---|---|
| Ingestão e limpeza | Python (pandas) | Leitura dos CSVs, tratamento de tipos e datas, saída em Parquet (`src/clean.py`) |
| Análise SQL | Databricks (Unity Catalog) | Tabelas em `workspace.olist` e 5 consultas de negócio em `sql/perguntas.sql` |
| Modelagem | dbt + DuckDB | 7 modelos staging, 1 mart de entregas e 9 testes de qualidade (unique/not_null/relationships/accepted_values) |
| Visualização | Power BI + DAX | Medidas de receita, ticket médio, % de atrasadas, nota no prazo vs. atrasado, tempo médio de entrega e % de nota 5 |

## Definições

- **Pedidos (99.441):** todos os pedidos da base. As métricas de entrega e satisfação (% de atrasadas, nota no prazo vs. atrasado, tempo médio de entrega) consideram só pedidos com status `delivered` e data de entrega preenchida — o mesmo critério das consultas SQL.
- **Receita total (R$ 16,01 milhões) e ticket médio:** soma de `order_payments.payment_value` (valor efetivamente pago, incluindo frete e eventuais juros de parcelamento).
- **Receita por categoria:** soma de `order_items.price` (preço dos produtos, sem frete), porque o filtro de categoria não alcança a tabela de pagamentos no modelo. Por isso os totais por categoria não somam exatamente a receita total.
- **Fluxos:** o dbt (DuckDB local) modela staging e o mart de entregas a partir dos Parquet tratados, com testes de qualidade; o Power BI lê os mesmos Parquet tratados e aplica as medidas DAX. São dois fluxos documentados sobre a mesma base tratada, não uma cadeia única dbt → Power BI.

## Dados

[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) (Kaggle): ~100 mil pedidos anonimizados de 2016 a 2018. Os CSVs brutos não vão para o GitHub; baixe a base e coloque os arquivos em `data/raw/`.

## Como rodar
```
python -m venv .venv
# Windows (Git Bash): source .venv/Scripts/activate
# Linux/Mac: source .venv/bin/activate
pip install -r requirements.txt
python src/clean.py
```
Para rodar a modelagem dbt (DuckDB local), configure o perfil uma vez em ~/.dbt/profiles.yml apontando para um arquivo DuckDB local e execute dbt build dentro de olist_dbt/ (cria staging + mart e roda os 9 testes).


Saída: tabelas limpas em `data/processed/` (Parquet) e um resumo no terminal. As consultas SQL estão em `sql/perguntas.sql` e o dashboard em `olist-dashboard.pbix`.

## Limitações

- Base histórica (2016–2018) e anonimizada: os achados descrevem aquele período, não o e-commerce atual.
- Receita por categoria usa o preço dos itens (`order_items`), enquanto a receita total usa os pagamentos (`order_payments`); por isso os totais por categoria não somam exatamente a receita geral.
- A modelagem dbt cobre staging e um mart de entregas; camadas intermediate e dimensões/fatos são o próximo passo natural.
- Correlação entre atraso e nota não prova causalidade isolada, mas a diferença de 1,72 ponto é consistente e grande demais para ignorar.

## Ferramentas

Python · SQL · Databricks · dbt · DuckDB · Power BI · DAX