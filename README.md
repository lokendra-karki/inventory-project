# Inventory Health Dashboard

An end-to-end inventory analysis of 990 grocery products, built with **Excel, SQL (SQLite) and Power BI**.

![Inventory Health Dashboard](Dashboard_Screenshot.png)

## Question
Which products are at or below their reorder level, and which should be reordered first?

## Steps
1. **Excel:** cleaned the raw data (fixed the misspelled "Catagory" column, trimmed extra spaces from prices) and added a `Low_Stock` flag (stock at or below reorder level).
2. **SQL:** loaded the clean data into SQLite and wrote queries for low-stock counts and rates by category and status, and the biggest shortages (`Inventory_Queries.sql`).
3. **Power BI:** built a one-page dashboard with total and low-stock product cards, low-stock products by category, and a status filter.

## Key findings
- 465 of 990 products (about 47%) are at or below their reorder level.
- Grains & Pulses (52.5%) and Oils & Fats (51.9%) have the highest low-stock rates. Fruits & Vegetables has the most low-stock items (150 of 332) because it is the largest category.
- Among products still sold, 140 Active and 158 Backordered products are low on stock. The 167 low-stock Discontinued products don't need reordering.
- The biggest Active shortages are Basmati Rice and Haddock, each 76 units below their reorder level.

**Recommendation:** reorder the Active and Backordered products with the biggest shortages first, starting with Basmati Rice and Haddock.

## Files
| File | What it is |
| --- | --- |
| `Grocery_Inventory_and_Sales_Dataset.csv` | Original raw data |
| `Inventory_Clean.csv` | Cleaned data with the `Low_Stock` flag |
| `Inventory_Working.xlsx` | Excel cleaning workbook |
| `Inventory_Queries.sql` | SQL queries with results noted in comments |
| `Inventory_Dashboard.pbix` | Power BI dashboard file |
| `Dashboard_Screenshot.png` | Dashboard image |

## Data
Public sample grocery inventory dataset from Kaggle. Results show my analysis method and are not real company figures.

*Lokendra Karki · lokendra.karki134@gmail.com*
