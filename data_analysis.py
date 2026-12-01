import pandas as pd
import matplotlib.pyplot as plt
data = {
    "Product": ["Mouse", "Keyboard", "Bottle", "Notebook", "Lamp"],
    "Quantity": [2, 1, 3, 4, 1],
    "Price": [599, 899, 299, 199, 1299]
}

df = pd.DataFrame(data)

df["Sales"] = df["Quantity"] * df["Price"]

print("RETAIL SALES DATA")
print(df)

print("\nTOTAL SALES:")
print(df["Sales"].sum())

print("\nPRODUCT-WISE SALES:")
print(df.groupby("Product")["Sales"].sum())
print("\nTOTAL ORDERS:")
print(df.shape[0])

print("\nTOTAL PRODUCTS:")
print(df["Product"].nunique())

print("\nBEST SELLING PRODUCT:")
print(df.groupby("Product")["Sales"].sum().idxmax())

df.to_csv("retail_sales_analyzed.csv", index=False)

print("\nDataset saved successfully!")
df.groupby("Product")["Sales"].sum().plot(kind="bar")
plt.title("Retail Sales by Product")
plt.xlabel("Product")
plt.ylabel("Sales")
plt.tight_layout()
plt.show()
