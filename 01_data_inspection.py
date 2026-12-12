# %%
import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import seaborn as sns
import os

sns.set_style("whitegrid")
pd.set_option("display.max_columns", None)

# %%
df = pd.read_csv("../air_quality_raw.csv")
print("Shape:", df.shape)
df.head()

# %%
df.info()
df.describe(include="all").T

# %%
print("Duplicates:", df.duplicated().sum())
print("\nMissing values:")
print(df.isnull().sum())
print("\nMissing % by pollutant:")
print(df.groupby("pollutant_id")["pollutant_avg"].apply(lambda s: s.isnull().mean()).round(3))

# %%
df_clean = df.copy()

# Trim spaces in text columns
for col in ["country", "state", "city", "station", "pollutant_id"]:
    df_clean[col] = df_clean[col].astype(str).str.strip()

# Fix types
df_clean["last_update"] = pd.to_datetime(df_clean["last_update"], format="%d-%m-%Y %H:%M:%S")
for col in ["latitude", "longitude", "pollutant_min", "pollutant_max", "pollutant_avg"]:
    df_clean[col] = pd.to_numeric(df_clean[col], errors="coerce")

# Remove duplicates and rows with no reading
df_clean = df_clean.drop_duplicates()
df_clean = df_clean.dropna(subset=["pollutant_min", "pollutant_max", "pollutant_avg"])
df_clean = df_clean.reset_index(drop=True)

print("Before:", df.shape, "| After:", df_clean.shape)
print(df_clean.isnull().sum())

# %%
summary = df_clean.groupby("pollutant_id")["pollutant_avg"].agg(
    ["count", "mean", "median", "min", "max", "std"]).round(2)
display(summary)

plt.figure(figsize=(10, 5))
sns.boxplot(data=df_clean, x="pollutant_id", y="pollutant_avg")
plt.title("Pollutant Average Distribution")
plt.show()

# %%
pm25 = df_clean[df_clean["pollutant_id"] == "PM2.5"]

state_pm25 = (pm25.groupby("state")
              .agg(avg_pm25=("pollutant_avg", "mean"), stations=("station", "nunique"))
              .sort_values("avg_pm25", ascending=False).round(1))
display(state_pm25.head(10))

state_pm25["avg_pm25"].head(10).plot(kind="barh", figsize=(9, 5), title="Top 10 States by Avg PM2.5").invert_yaxis()
plt.show()

# %%
city_pm25 = (pm25.groupby(["state", "city"])
             .agg(avg_pm25=("pollutant_avg", "mean"), stations=("station", "nunique"))
             .sort_values("avg_pm25", ascending=False).round(1))
city_pm25.head(10)

# %%
wide = df_clean.pivot_table(index=["state", "city", "station"],
                            columns="pollutant_id", values="pollutant_avg").reset_index()

plt.figure(figsize=(8, 6))
sns.heatmap(wide.drop(columns=["state", "city", "station"]).corr(), annot=True, cmap="coolwarm", fmt=".2f")
plt.title("Pollutant Correlation")
plt.show()

# %%
os.makedirs("../../processed", exist_ok=True)

df_clean.to_csv("../../processed/air_quality_cleaned.csv", index=False,
                date_format="%Y-%m-%d %H:%M:%S")
wide.to_csv("../../processed/air_quality_wide.csv", index=False)
print("Exported to Data/processed")

# %%
import sqlite3

conn = sqlite3.connect("../../processed/air_quality.db")
df_clean.to_sql("air_quality", conn, if_exists="replace", index=False)

print(pd.read_sql("SELECT COUNT(*) AS total_rows FROM air_quality", conn))

# %%
numeric_cols = ["latitude", "longitude", "pollutant_min", "pollutant_max", "pollutant_avg"]

df_mysql = df_clean.copy()

# Final guarantee: no blank or NaN values anywhere
df_mysql = df_mysql.dropna(subset=numeric_cols + ["last_update"]).reset_index(drop=True)

# Round decimals to match the MySQL column types
df_mysql["pollutant_min"] = df_mysql["pollutant_min"].round(2)
df_mysql["pollutant_max"] = df_mysql["pollutant_max"].round(2)
df_mysql["pollutant_avg"] = df_mysql["pollutant_avg"].round(2)
df_mysql["latitude"] = df_mysql["latitude"].round(6)
df_mysql["longitude"] = df_mysql["longitude"].round(6)

mysql_path = "../../processed/air_quality_mysql.csv"

df_mysql.to_csv(
    mysql_path,
    index=False,
    date_format="%Y-%m-%d %H:%M:%S",   # MySQL DATETIME format
    na_rep=""
)

print("MySQL CSV exported:", mysql_path)
print("Shape:", df_mysql.shape)

# %%
check = pd.read_csv(mysql_path, dtype=str, keep_default_na=False)

print("Total rows:", len(check))
print("Columns:", check.columns.tolist())

print("\nBlank values per column:")
print((check == "").sum())

print("\nRemaining \\N values:", (check == r"\N").sum().sum())
check.head()

# %%
import pandas as pd
from urllib.parse import quote_plus
from sqlalchemy import create_engine, text

PASSWORD = quote_plus("your_password")
engine = create_engine(f"mysql+pymysql://root:{1234}@localhost:3306/india_air_quality")

df_mysql = pd.read_csv("../../processed/air_quality_mysql.csv")
df_mysql["last_update"] = pd.to_datetime(df_mysql["last_update"])

# Safety: clear the table so re-running never creates duplicates
with engine.begin() as conn:
    conn.execute(text("TRUNCATE TABLE air_quality"))

df_mysql.to_sql("air_quality", engine, if_exists="append", index=False, chunksize=500)

with engine.connect() as conn:
    total = conn.execute(text("SELECT COUNT(*) FROM air_quality")).scalar()
print("CSV rows:", len(df_mysql), "| MySQL rows:", total)

# %%



