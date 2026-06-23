import pandas as pd

df = pd.read_csv(r"D:\Netflix_data.csv")

print(df.head())
print(df.info())
print(df.describe())

print(df.isnull().sum())
duplicate_count  = df.duplicated().sum()
if duplicate_count > 0:
    df.drop_duplicates(subset="title", keep="first", inplace=True)

top_popular = df.sort_values("popularity", ascending=False).head(10)
print(top_popular)


from sqlalchemy import create_engine, TEXT, VARCHAR

df.columns = df.columns.str.lower()
engine  = create_engine("postgresql://postgres:1111@localhost:5432/netflix_db")

data_types = {'overview': TEXT,
              'title': VARCHAR(255)
              }

df.to_sql("netflix_data", engine, if_exists='replace', index=False)
