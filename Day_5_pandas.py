
import pandas as pd

# 1. Import Pandas
print("Pandas Imported Successfully!")

# 2. Load Dataset
df = pd.read_csv("Student_Performance_Dataset.csv", encoding="utf-8-sig")
print("\nDataset Loaded Successfully!")

# 3. Display Complete Dataset
print("\nComplete Dataset:")
print(df)

# 4. Display First 10 Rows
print("\nFirst 10 Rows:")
print(df.head(10))

# 5. Display Last 10 Rows
print("\nLast 10 Rows:")
print(df.tail(10))

# 6. Number of Rows and Columns
print("\nDataset Shape:")
print(df.shape)
print("Number of Rows:", df.shape[0])
print("Number of Columns:", df.shape[1])

# 7. Display Column Names
print("\nColumn Names:")
print(df.columns)

# 8. Check Data Types
print("\nData Types:")
print(df.dtypes)

# 9. Dataset Information
print("\nDataset Information:")
df.info()

# 10. Check Missing Values
print("\nMissing Values:")
print(df.isnull().sum())

# 11. Summary Statistics
print("\nSummary Statistics:")
print(df.describe())

# 12. Display Student Name Column
print("\nStudent Names (Series):")
print(df["Name"])

# 13. Display Complete DataFrame
print("\nDataFrame:")
print(df)
