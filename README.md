# Sales Data Analysis Dashboard – Excel, SQL & Power BI

An end-to-end data analytics project on two years (2024–2025) of retail sales data from 16 Indian cities. The raw data is **cleaned in Excel**, analysed with **SQL (MySQL)** to answer business questions, and presented in an interactive **Power BI dashboard**.

![Dashboard](images/dashboard.png)

## Business Questions

1. What are total sales, profit and profit margin?
2. Which regions, cities and categories sell the most – and which are most profitable?
3. Which products are the top sellers, and which ones make losses?
4. How do sales change month by month? Is there a festive-season peak?
5. How do discounts affect profit?
6. Which payment modes do customers prefer?

## Tools Used

| Step | Tool | What was done |
|---|---|---|
| 1. Cleaning | **MS Excel** | Removed duplicates, trimmed spaces, fixed text case and date formats, filled blanks, added helper columns, SUMIFS summary and charts |
| 2. Analysis | **SQL (MySQL)** | 14 queries using GROUP BY, aggregates, HAVING, CASE, subqueries, DATEDIFF and window functions (RANK) |
| 3. Visualisation | **Power BI** | KPI cards, trend line, bar and donut charts, slicers, DAX measures |

## Dataset

`data/sales_raw.csv` – 1,632 rows with real-world problems (duplicates, extra spaces, mixed text case, mixed date formats, blanks).
`data/sales_clean.csv` – 1,600 cleaned rows used for SQL and Power BI.

| Column | Description |
|---|---|
| Order ID, Order Date, Ship Date | Order details |
| Customer ID, Segment | Consumer / Corporate / Home Office |
| Region, City | North, South, East, West – 16 cities |
| Category, Product | Electronics, Furniture, Clothing, Office Supplies – 22 products |
| Quantity, Unit Price, Discount | Order values |
| Sales, Profit | In ₹ |
| Payment Mode | UPI, Card, Cash on Delivery, Net Banking |

> The dataset is a realistic **sample dataset generated for practice**; it does not contain real company data.

## Key Insights

| Metric | Value |
|---|---|
| Total Sales | ₹58.19 lakh |
| Total Profit | ₹9.01 lakh |
| Profit Margin | 15.5% |
| Orders | 1,600 |
| Average Order Value | ₹3,637 |

1. **South is the top region** with ₹18.5 lakh in sales (32% of the total). **West has the best margin** at 17.0%.
2. **Electronics sells the most** (₹22.9 lakh), but **Furniture has the lowest margin (8.2%)** even though it brings 34% of sales.
3. **Clothing (26.5%) and Office Supplies (24.9%) are the most profitable** categories per rupee sold.
4. **Festive season peak:** October–December is the strongest period in both years; **November** is the best month. June–July are the weakest.
5. **Discounts of 15% or more cause every loss-making order** (43 orders). Orders with no discount earn ₹798 average profit vs ₹105 at 20% discount.
6. **Study Table, Bookshelf and Office Chair** made the biggest losses when heavily discounted.
7. **UPI is the most used payment mode** (43% of orders).
8. **2025 had 16% more orders than 2024**, but sales stayed flat – customers bought cheaper items.

**Recommendations:** cap furniture discounts at 10%, plan stock and marketing for Oct–Dec, and promote high-margin clothing and office supplies.

## Project Structure

```
sales-data-analysis-dashboard/
├── data/
│   ├── sales_raw.csv            # Raw data with quality issues
│   └── sales_clean.csv          # Cleaned data
├── excel/
│   └── Sales_Analysis.xlsx      # Raw, Clean (table), Summary (formulas + charts), Cleaning Steps
├── sql/
│   ├── 01_create_table.sql      # Database + table + data loading
│   └── 02_analysis_queries.sql  # 14 business queries
├── powerbi/
│   ├── POWER_BI_GUIDE.md        # Step-by-step dashboard build
│   ├── DAX_Measures.dax         # All DAX measures
│   └── Sales_Dashboard.pbix     # Power BI file
├── images/
│   └── dashboard.png            # Dashboard screenshot
└── README.md
```

## How to Run

1. **Excel:** open `excel/Sales_Analysis.xlsx` – see the *Cleaning Steps* and *Summary* sheets.
2. **SQL:** run `sql/01_create_table.sql` in MySQL Workbench, import `data/sales_clean.csv` into the `orders` table (Table Data Import Wizard), then run `sql/02_analysis_queries.sql`.
3. **Power BI:** open `powerbi/Sales_Dashboard.pbix` in Power BI Desktop.

## Sample SQL

```sql
-- Best-selling category in each region
SELECT region, category, total_sales
FROM (
    SELECT region, category, ROUND(SUM(sales), 2) AS total_sales,
           RANK() OVER (PARTITION BY region ORDER BY SUM(sales) DESC) AS rnk
    FROM orders
    GROUP BY region, category
) ranked
WHERE rnk = 1;
```

## Author

**Yashas S** – [GitHub](https://github.com/yashas1537) · [LinkedIn](https://www.linkedin.com/in/yashas-s-ab7019283)
