import pandas as pd
from sqlalchemy import create_engine

df = pd.read_csv("hr_cleaned.csv")
engine = create_engine("mysql+pymysql://root:@localhost:3306/hr_analytics")
df.to_sql("employees", engine, if_exists="replace", index=False)
print("Loaded", len(df), "rows into employees table")