import sqlite3
import pandas as pd

conn = sqlite3.connect(r"C:\Users\ravip\OneDrive\Desktop\data learnings\tennis_db.db")
results = pd.read_sql_query("SELECT * FROM results", conn)
print(results.shape)

results["net_profit"] = results["prize_money"] - results["buy_in"]
print(results.groupby("bracketeer")["net_profit"].sum().sort_values(ascending=False).head(5))

print(results[results["prize_money"] == 1])

print(results.groupby("tournament")[["buy_in", "prize_money"]].sum())

tournaments = pd.read_sql_query("SELECT * FROM tournaments", conn)

bracketeers = pd.read_sql_query("SELECT * FROM bracketeers", conn)

merged = pd.merge(results, bracketeers, on="bracketeer")

champs = merged[merged["placement"] == 1]
print(champs.groupby("country").size().sort_values(ascending=False))

