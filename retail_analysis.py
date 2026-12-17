import pandas as pd
print("pandas imported successfully!")

df = pd.read_csv("Enterprise_Retail_Sales.csv")
numeric_columns = ['Sales', 'Profit', 'Cost',
                   'Shipping_Cost', 'Unit_Price', 'Discount', 'Quantity']

for col in numeric_columns:
    df[col] = pd.to_numeric(
        df[col].astype(str).str.replace(',', '', regex=False),
        errors='coerce'
    )
print(df.head())
print("Dataset Shape:", df.shape)
print(df.columns)
print(df.info())
print(df.describe())
print(df.isnull().sum())
print("Duplicate Rows:", df.duplicated().sum())

clean_df = df.drop_duplicates()
print("Original Rows:", len(df))
print("Cleaned Rows:", len(clean_df))

df['Order_Date'] = pd.to_datetime(df['Order_Date'])
df['Ship_Date'] = pd.to_datetime(df['Ship_Date'])
print(df[['Order_Date', 'Ship_Date']].dtypes)

category_sales = df.groupby('Category')['Sales'].sum()
print(category_sales)

region_sales = df.groupby('Region')['Sales'].sum()
print(region_sales)

category_profit = df.groupby('Category')['Profit'].sum()
print(category_profit)

df['Order_Date'] = pd.to_datetime(df['Order_Date'])
df['Month'] = df['Order_Date'].dt.month
monthly_sales = df.groupby('Month')['Sales'].sum()
print(monthly_sales)

top_products = df.groupby('Product_Name')['Sales'].sum()
top_10_products = top_products.sort_values(ascending=False).head(10)
print("Top 10 Products by Sales:")
print(top_10_products)

segment_sales = df.groupby('Segment')['Sales'].sum()
print("Customer Segment-wise Sales:")
print(segment_sales)

total_sales = df['Sales'].sum()
total_profit = df['Profit'].sum()
total_orders = df['Order_ID'].nunique()
profit_margin = (total_profit / total_sales) * 100
print("Total Sales:", total_sales)
print("Total Profit:", total_profit)
print("Total Orders:", total_orders)
print("Profit Margin:", profit_margin)

shipping_analysis = df.groupby('Ship_Mode')['Sales'].sum()
print("Shipping Mode-wise Sales:")
print(shipping_analysis)

payment_analysis = df.groupby('Payment_Mode')['Sales'].sum()
print("Payment Mode-wise Sales:")
print(payment_analysis)

city_sales = df.groupby('City')['Sales'].sum()
top_10_cities = city_sales.sort_values(ascending=False).head(10)
print("Top 10 Cities by Sales:")
print(top_10_cities)

discount_analysis = df.groupby('Discount')['Sales'].sum()
print("Discount Impact on Sales:")
print(discount_analysis)

region_profit = df.groupby('Region')['Profit'].sum()
print("Region-wise Profit:")
print(region_profit)

category_quantity = df.groupby('Category')['Quantity'].sum()
print("Category-wise Quantity Sold:")
print(category_quantity)

average_order_value = df.groupby('Order_ID')['Sales'].sum().mean()
print("Average Order Value:", average_order_value)

product_profit = df.groupby('Product_Name')['Profit'].sum()
top_10_profit_products = product_profit.sort_values(ascending=False).head(10)
print("Top 10 Products by Profit:")
print(top_10_profit_products)
lowest_profit_products = product_profit.sort_values(ascending=True).head(10)
print("Bottom 10 Products by Profit:")
print(lowest_profit_products)

sales_profit = df.groupby('Category')[['Sales', 'Profit']].sum()
print("Category-wise Sales vs Profit:")
print(sales_profit)

import matplotlib.pyplot as plt

category_sales = df.groupby('Category')['Sales'].sum()
category_sales.plot(kind='bar')
plt.title('Category-wise Sales')
plt.xlabel('Product Category')
plt.ylabel('Total Sales')
plt.show()

region_sales = df.groupby('Region')['Sales'].sum()
region_sales.plot(kind='bar')
plt.title('Region-wise Sales')
plt.xlabel('Region')
plt.ylabel('Total Sales')
plt.show()

monthly_sales.plot(kind='line', marker='o')
plt.title('Monthly Sales Trend')
plt.xlabel('Month')
plt.ylabel('Total Sales')
plt.grid(True)
plt.show()

category_profit.plot(kind='pie', autopct='%1.1f%%')
plt.title('Category-wise Profit Contribution')
plt.ylabel('')
plt.show()

clean_df.to_csv("Enterprise_Retail_Sales.csv", index=False)

print("Cleaned Dataset Saved Successfully!")