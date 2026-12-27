# Building the Power BI Dashboard (step by step)

You need **Power BI Desktop** (free, Windows – download from the Microsoft Store). This takes about 30–40 minutes.
When finished, save the file as `powerbi/Sales_Dashboard.pbix` and take a screenshot named `images/dashboard.png`.

---

## 1. Load the data

1. Open Power BI Desktop → **Get Data → Text/CSV** → select `data/sales_clean.csv` → **Transform Data**.
2. In **Power Query**, check the column types:
   - `Order Date`, `Ship Date` → **Date**
   - `Quantity` → **Whole Number**
   - `Unit Price`, `Sales`, `Profit` → **Decimal Number**
   - `Discount` → **Percentage**
3. Click **Close & Apply**.

## 2. Create a Date table (for monthly trends)

**Modeling → New Table**, paste:

```
Date =
ADDCOLUMNS (
    CALENDAR ( DATE ( 2024, 1, 1 ), DATE ( 2025, 12, 31 ) ),
    "Year", YEAR ( [Date] ),
    "Month No", MONTH ( [Date] ),
    "Month", FORMAT ( [Date], "MMM" ),
    "Year-Month", FORMAT ( [Date], "YYYY-MM" )
)
```

Then:
- Select the `Date` table → **Table tools → Mark as date table** → choose the `Date` column.
- Select the `Month` column → **Sort by column → Month No** (so months show Jan, Feb, Mar… not alphabetically).
- Go to **Model view** and drag `Date[Date]` onto `sales_clean[Order Date]` to create the relationship.

## 3. Add the measures

Open `DAX_Measures.dax` and add each one with **Home → New Measure**.
Format them: Total Sales / Profit / Avg Order Value → **Currency (₹)**, Profit Margin % and Sales YoY % → **Percentage**.

## 4. Build the dashboard page

Suggested layout (one page, 16:9):

```
┌──────────────────────────────────────────────────────────────────┐
│  SALES PERFORMANCE DASHBOARD 2024–2025          [Year] [Region]  │  ← title + slicers
├──────────┬──────────┬──────────┬──────────┬──────────────────────┤
│  Total   │  Total   │  Total   │  Profit  │  Avg Order Value     │  ← 5 KPI cards
│  Sales   │  Profit  │  Orders  │  Margin  │                      │
├──────────┴──────────┴──────────┴──────────┴──────────────────────┤
│  Monthly Sales Trend (line chart, full width)                    │
├───────────────────────────────┬──────────────────────────────────┤
│  Sales by Region (bar)        │  Sales & Profit by Category      │
│                               │  (clustered bar)                 │
├───────────────────────────────┼──────────────────────────────────┤
│  Top 5 Products (bar, Top N)  │  Orders by Payment Mode (donut)  │
└───────────────────────────────┴──────────────────────────────────┘
```

| Visual | Fields |
|---|---|
| **Card** ×5 | Total Sales, Total Profit, Total Orders, Profit Margin %, Average Order Value |
| **Line chart** | X-axis: `Date[Year-Month]` · Y-axis: Total Sales |
| **Bar chart** | Y-axis: Region · X-axis: Total Sales |
| **Clustered bar chart** | Y-axis: Category · X-axis: Total Sales and Total Profit |
| **Bar chart (Top 5)** | Y-axis: Product · X-axis: Total Sales → Filters pane: Product → **Top N = 5** by Total Sales |
| **Donut chart** | Legend: Payment Mode · Values: Total Orders |
| **Slicers** | `Date[Year]`, `sales_clean[Region]`, `sales_clean[Category]` (set to **Dropdown** style) |

Tips for a clean look:
- **View → Themes** → pick one theme and keep the same colours everywhere.
- Turn on **data labels** for bar charts; turn off gridlines.
- Give every visual a clear title (e.g. "Sales by Region").
- Click a bar (for example "South") – every other visual filters. This is **cross-filtering**; mention it in interviews.

## 5. Save and screenshot

1. **File → Save As** → `powerbi/Sales_Dashboard.pbix`
2. Take a screenshot of the full page → save as `images/dashboard.png` (the README shows it).
3. Optional: **File → Export → PDF** → `powerbi/Sales_Dashboard.pdf` so people without Power BI can view it.

## What you should find (check your dashboard matches)

| Metric | Value |
|---|---|
| Total Sales | ₹58,18,593 |
| Total Profit | ₹9,01,079 |
| Total Orders | 1,600 |
| Profit Margin | 15.5% |
| Top region | South (₹18.5 lakh) |
| Top category | Electronics (₹22.9 lakh) |
