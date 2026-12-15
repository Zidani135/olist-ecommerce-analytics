# Dia 1 — passo a passo (30-45 min)

Meta: repositório no ar + base baixada + limpeza rodando. Só isso.

## 1. GitHub
- Sem conta: crie em github.com (use o mesmo e-mail do LinkedIn).
- Com conta: New repository > nome `olist-ecommerce-analytics` > Public > NÃO marque "Add a README" (já tem um aqui) > Create.

## 2. Base
Kaggle > "Brazilian E-Commerce Public Dataset by Olist" > Download.
Descompacte e coloque todos os CSVs em `data/raw/`.

## 3. Rodar
Abra a pasta no VS Code, terminal integrado, e rode os comandos do README.
Se der erro, me manda print do erro inteiro — não tenta adivinhar sozinho por 1h.

## 4. Primeiro commit
```bash
git init
git add .
git commit -m "Dia 1: estrutura do projeto e script de limpeza"
git branch -M main
git remote add origin https://github.com/SEU-USUARIO/olist-ecommerce-analytics.git
git push -u origin main
```
Confira no GitHub se os CSVs NÃO subiram (o .gitignore já bloqueia).
