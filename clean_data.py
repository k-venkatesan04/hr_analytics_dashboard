import pandas as pd

df = pd.read_csv("WA_Fn-UseC_-HR-Employee-Attrition.csv")

# Inspect the data
print(df.shape)
print(df.isnull().sum().sum(), "missing values")
print(df.duplicated().sum(), "duplicate rows")

# Drop columns with the same value in every row
for col in ["EmployeeCount", "Over18", "StandardHours"]:
    if col in df.columns:
        df = df.drop(columns=col)

df = df.drop_duplicates()

# Add an age group column
df["AgeGroup"] = pd.cut(
    df["Age"],
    bins=[17, 25, 35, 45, 55, 100],
    labels=["18-25", "26-35", "36-45", "46-55", "56+"],
)

# Add a numeric attrition flag (easier to calculate rates)
df["AttritionFlag"] = (df["Attrition"] == "Yes").astype(int)

df.to_csv("hr_cleaned.csv", index=False)
print("Saved hr_cleaned.csv with", len(df), "rows")