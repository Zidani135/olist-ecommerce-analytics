# Análise de E-commerce Brasileiro (Olist)

> Projeto em andamento — Dia 1: ingestão e limpeza.

## Problema
Quais categorias e regiões geram mais receita, onde a entrega atrasa mais e como o atraso afeta a satisfação do cliente?

## Dados
Brazilian E-Commerce Public Dataset by Olist (Kaggle): ~100 mil pedidos anonimizados (2016–2018).
Baixe os CSVs e coloque em `data/raw/` (eles não vão pro GitHub).

## Como rodar (Dia 1)
```bash
python -m venv .venv
# Windows: .venv\Scripts\activate
# Linux/Mac: source .venv/bin/activate
pip install -r requirements.txt
python src/clean.py
```
Saída: tabelas limpas em `data/processed/` (Parquet) + resumo no terminal.

## Ferramentas
Python · SQL · dbt · Power BI · DAX
