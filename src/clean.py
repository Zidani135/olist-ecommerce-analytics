"""Dia 1 - ingestão e limpeza da base Olist.
Lê os CSVs de data/raw/, padroniza tipos/datas, remove duplicados
e salva em data/processed/ como Parquet, imprimindo um resumo.
"""
from pathlib import Path
import pandas as pd

RAW = Path(__file__).resolve().parents[1] / "data" / "raw"
OUT = Path(__file__).resolve().parents[1] / "data" / "processed"
DATE_COLS = ["order_purchase_timestamp","order_approved_at",
             "order_delivered_carrier_date","order_delivered_customer_date",
             "order_estimated_delivery_date","shipping_limit_date",
             "review_creation_date","review_answer_timestamp"]

def main():
    csvs = sorted(RAW.glob("*.csv"))
    if not csvs:
        raise SystemExit(f"Nenhum CSV em {RAW}. Baixe a base da Olist no Kaggle e coloque os arquivos lá.")
    OUT.mkdir(parents=True, exist_ok=True)
    for path in csvs:
        df = pd.read_csv(path)
        before = len(df)
        df.columns = [c.strip().lower() for c in df.columns]
        for col in DATE_COLS:
            if col in df.columns:
                df[col] = pd.to_datetime(df[col], errors="coerce")
        df = df.drop_duplicates()
        name = path.stem.replace("olist_","").replace("_dataset","")
        df.to_parquet(OUT / f"{name}.parquet", index=False)
        print(f"{name}: {before} -> {len(df)} linhas | nulos: {int(df.isna().sum().sum())} | colunas: {list(df.columns)}")

if __name__ == "__main__":
    main()
