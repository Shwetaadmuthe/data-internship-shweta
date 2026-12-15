import pandas as pd

data = {
    "Student_ID": [1, 2, 3, 4, 5, 5, 6, 7, 8, 9],
    "Name": [" Rahul ", "PRIYA", "Amit", "Sneha", "Rahul",
             "Rahul", "Kiran", "Pooja", "ROHAN", "Neha"],
    "Age": [20, 21, None, 22, 20, 20, 200, 23, 21, None],
    "Study_Hours": [3, 4, 2, None, 3, 3, 5, 4, -2, 6],
    "Marks": [85, 90, 75, 88, 85, 85, 95, None, 70, 92]
}

df = pd.DataFrame(data)

df.to_csv("dirty_student_data.csv", index=False)

print(df)

df = pd.read_csv("dirty_student_data.csv")

print(df)


import pandas as pd

# STEP 1: Create Dirty Dataset

data = {
    "Student_ID": [1, 2, 3, 4, 5, 5, 6, 7, 8, 9],
    "Name": [" Rahul ", "PRIYA", "Amit", "Sneha", "Rahul",
             "Rahul", "Kiran", "Pooja", "ROHAN", "Neha"],
    "Age": [20, 21, None, 22, 20, 20, 200, 23, 21, None],
    "Study_Hours": [3, 4, 2, None, 3, 3, 5, 4, -2, 6],
    "Marks": [85, 90, 75, 88, 85, 85, 95, None, 70, 92]
}

df = pd.DataFrame(data)

# Save Dirty Dataset
df.to_csv("dirty_student_data.csv", index=False)

print("BEFORE CLEANING")
print(df)

# STEP 2: Identify Missing Values

print("\nMissing Values:")
print(df.isnull().sum())

# STEP 3: Count Duplicates

print("\nDuplicate Records:")
print(df.duplicated().sum())

# STEP 4: Standardize Text

df["Name"] = df["Name"].str.strip().str.title()

# STEP 5: Remove Duplicate Records

df = df.drop_duplicates()

# STEP 6: Handle Incorrect Values

df.loc[df["Age"] > 100, "Age"] = None
df.loc[df["Study_Hours"] < 0, "Study_Hours"] = None

# STEP 7: Handle Missing Values

df["Age"] = df["Age"].fillna(df["Age"].median())

df["Study_Hours"] = df["Study_Hours"].fillna(
    df["Study_Hours"].median()
)

df["Marks"] = df["Marks"].fillna(
    df["Marks"].median()
)

# STEP 8: Fix Data Types

df["Age"] = df["Age"].astype(int)
df["Marks"] = df["Marks"].astype(int)

# STEP 9: Identify Outliers / Abnormal Values

print("\nAbnormal Values Check:")
print(df.describe())

# STEP 10: Save Clean Dataset

df.to_csv("cleaned_student_data.csv", index=False)

print("\nAFTER CLEANING")
print(df)

print("\nFinal Missing Values:")
print(df.isnull().sum())

print("\nFinal Duplicate Records:")
print(df.duplicated().sum())

print("\nData Cleaning Completed Successfully!")

# Display Original Dirty Dataset

dirty_df = pd.read_csv("dirty_student_data.csv")

print("\nBEFORE CLEANING DATASET")
print(dirty_df.to_string(index=False))

# Display Clean Dataset

clean_df = pd.read_csv("cleaned_student_data.csv")

print("\nAFTER CLEANING DATASET")
print(clean_df.to_string(index=False))

print("\nBEFORE CLEANING SHAPE:")
print(dirty_df.shape)

print("\nAFTER CLEANING SHAPE:")
print(clean_df.shape)

print("\nFINAL DATA QUALITY CHECK")

print("Missing Values:")
print(clean_df.isnull().sum())

print("\nDuplicate Rows:")
print(clean_df.duplicated().sum())

print("\nData Types:")
print(clean_df.dtypes)

print("\nChecking Cleaned File")

clean_df = pd.read_csv("cleaned_student_data.csv")

print(clean_df)

print("\nTotal Rows:", len(clean_df))
print("Total Columns:", len(clean_df.columns))


import pandas as pd
from pathlib import Path

# Get current Python file folder
folder = Path(__file__).resolve().parent

# STEP 1: Create Dirty Dataset
data = {
    "Student_ID": [1, 2, 3, 4, 5, 5, 6, 7, 8, 9],
    "Name": [" Rahul ", "PRIYA", "Amit", "Sneha", "Rahul",
             "Rahul", "Kiran", "Pooja", "ROHAN", "Neha"],
    "Age": [20, 21, None, 22, 20, 20, 200, 23, 21, None],
    "Study_Hours": [3, 4, 2, None, 3, 3, 5, 4, -2, 6],
    "Marks": [85, 90, 75, 88, 85, 85, 95, None, 70, 92]
}

df = pd.DataFrame(data)

# Save Dirty Dataset
df.to_csv(folder / "dirty_student_data.csv", index=False)

print("DIRTY DATASET")
print(df.to_string(index=False))

# STEP 2: Create Clean Dataset
clean_df = df.copy()

# Standardize Text
clean_df["Name"] = clean_df["Name"].str.strip().str.title()

# Remove Duplicates
clean_df = clean_df.drop_duplicates()

# Handle Incorrect Values
clean_df.loc[clean_df["Age"] > 100, "Age"] = None
clean_df.loc[clean_df["Study_Hours"] < 0, "Study_Hours"] = None

# Handle Missing Values
clean_df["Age"] = clean_df["Age"].fillna(
    clean_df["Age"].median()
)

clean_df["Study_Hours"] = clean_df["Study_Hours"].fillna(
    clean_df["Study_Hours"].median()
)

clean_df["Marks"] = clean_df["Marks"].fillna(
    clean_df["Marks"].median()
)

# Fix Data Types
clean_df["Age"] = clean_df["Age"].astype(int)
clean_df["Marks"] = clean_df["Marks"].astype(int)

# STEP 3: Save Clean Dataset
clean_file = folder / "cleaned_student_data.csv"

clean_df.to_csv(clean_file, index=False)

# STEP 4: Read Saved Clean Dataset
result = pd.read_csv(clean_file)

print("\nCLEANED DATASET")
print(result.to_string(index=False))

print("\nTotal Rows:", result.shape[0])
print("Total Columns:", result.shape[1])

print("\nMissing Values:")
print(result.isnull().sum())

print("\nDuplicate Rows:", result.duplicated().sum())

print("\nFile Saved Successfully At:")
print(clean_file)
