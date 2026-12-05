# E-Commerce Sales & Customer Analytics

A beginner-friendly Data Analyst portfolio project that explores e-commerce sales, product performance, customer purchasing behaviour, payment preferences, and returns using Python, SQL, and Power BI.

---

## 1. Project Overview

This project analyzes an e-commerce dataset containing customer, product, order, payment, and return information. The objective is to transform raw business data into useful findings and present those findings through exploratory analysis, SQL queries, and an interactive Power BI dashboard.

### Project Objective

> To analyze e-commerce sales and customer data, identify important business trends, understand customer behavior, evaluate product performance, and provide actionable business recommendations.

### Business Questions

- How much calculated sales value was generated during the observed period?
- How do sales and order volumes change month by month?
- Which product categories and products contribute the most sales value?
- How many customers place repeat orders?
- Which customer segments contribute to customer spending?
- Which payment methods are used most often?
- How many return records are present, and what reasons are recorded?
- What actions could help improve customer retention and average order value?

---

## 2. Project Highlights

| Area | Work completed |
|---|---|
| Data understanding | Reviewed the workbook sheets, columns, row counts, missing values, and duplicate records |
| Data cleaning | Handled missing values, duplicates, column-name formatting, text formatting, data types, and validation checks |
| Python EDA | Analyzed sales KPIs, order status, monthly trends, products, categories, customers, payments, and returns |
| Sales analysis | Calculated order-level sales value and average order value |
| Customer analysis | Performed RFM-style segmentation, historical customer-spend analysis, repeat-purchase, and retention analysis |
| SQL | Used MySQL Workbench for business-question analysis |
| Power BI | Built an interactive dashboard with KPI cards, charts, relationships, and slicers |

---

## 3. Dataset Description

The original workbook is `Ecommerce_Data_Analytics_Combined_Dataset.xlsx`. The analysis uses five cleaned CSV files.

| Dataset | Rows | Columns | Main fields |
|---|---:|---:|---|
| Customers | 500 | 7 | `customer_id`, `customer_name`, `gender`, `age`, `city`, `state`, `signup_date` |
| Orders | 3,000 | 7 | `order_id`, `customer_id`, `product_id`, `order_date`, `quantity`, `discount`, `order_status` |
| Products | 30 | 5 | `product_id`, `product_name`, `category`, `sub_category`, `price` |
| Payments | 3,000 | 5 | `payment_id`, `order_id`, `payment_method`, `payment_status`, `payment_date` |
| Returns | 200 | 4 | `return_id`, `order_id`, `return_date`, `return_reason` |

### Important data-model notes

- `orders` does not contain a pre-calculated `total_amount` column.
- `payments` does not contain an amount column.
- `returns` contains `order_id` but does not contain `product_id`.
- Sales value is calculated by joining orders to products using `product_id`.
- Returns can be connected to orders using `order_id`.

### Data period

Order dates range from **2025-01-01 to 2026-09-15**. September 2026 is a partial month, so it should not be compared directly with complete months.

---

## 4. Tools & Technologies

- **Microsoft Excel** – initial workbook review and data inspection.
- **Python** – analysis and data preparation.
  - Pandas
  - NumPy
  - Matplotlib
  - Seaborn
- **Jupyter Notebook** – step-by-step Python workflow.
- **MySQL / MySQL Workbench** – SQL joins, aggregations, and business questions.
- **Microsoft Power BI** – data model, DAX measures, interactive dashboard, and slicers.

---

## 5. Project Folder Structure

The recommended project structure is:

```text
Ecommerce_Sales_Customer_Analytics/
│
├── 01_Dataset/
│   └── Ecommerce_Data_Analytics_Combined_Dataset.xlsx
│
├── 02_Python/
│   ├── 01_data_understanding.ipynb
│   ├── 02_data_cleaning.ipynb
│   ├── 03_exploratory_data_analysis.ipynb
│   ├── 04_sales_customer_analysis.ipynb
│   └── 05_data_visualization.ipynb
│
├── 03_Cleaned_Data/
│   ├── customers_cleaned.csv
│   ├── orders_cleaned.csv
│   ├── payments_cleaned.csv
│   ├── products_cleaned.csv
│   └── returns_cleaned.csv
│
├── 04_SQL/
│   └── [Add your verified SQL query file here, if available]
│
├── 05_PowerBI/
│   └── [Add your Power BI .pbix file here]
│
├── 06_Reports/
│   ├── [Python analysis summary CSV exports]
│   └── E-Commerce_Sales_Customer_Analytics_Final_Report.pdf
│
├── 07_Visualizations/
│   ├── monthly_sales_trend.png
│   ├── top_10_products.png
│   ├── category_sales.png
│   ├── customer_distribution.png
│   └── payment_methods.png
│
└── README.md
```

**File availability note:** The five cleaned CSVs, five approved notebooks, original Excel workbook, and final PDF report were supplied for this project. A standalone SQL script and the Power BI `.pbix` file were not included with the materials reviewed for this README. Add those files to their folders when you have them; do not create placeholder files and present them as completed deliverables.

---

## 6. Data Cleaning Workflow

The cleaning notebook follows these steps:

1. Load the source tables.
2. Identify missing values and calculate missing-value percentages.
3. Handle missing values.
4. Detect duplicate records.
5. Remove confirmed duplicate rows.
6. Standardize column names.
7. Clean extra spaces in text fields.
8. Correct data types.
9. Check invalid values, including quantities, prices, dates, and customer IDs.
10. Create a cleaning summary.
11. Export the cleaned CSV datasets.
12. Build reusable cleaning and summary functions.

### Cleaning results

| Dataset | Rows before | Rows after | Missing before | Missing after | Duplicate rows after |
|---|---:|---:|---:|---:|---:|
| Customers | 500 | 500 | 5 | 0 | 0 |
| Orders | 3,000 | 3,000 | 13 | 0 | 0 |
| Products | 30 | 30 | 0 | 0 | 0 |

The uploaded cleaned CSV files were checked and contain no null values or fully duplicated rows. The cleaning notebook's validation summary also reports zero invalid records for the checks it performed.

---

## 7. Python Analysis

Run the notebooks in the following order:

| Notebook | Purpose |
|---|---|
| `01_data_understanding.ipynb` | Understand the workbook, tables, columns, row counts, missing values, duplicates, and key fields |
| `02_data_cleaning.ipynb` | Clean the data, validate values, and export cleaned datasets |
| `03_exploratory_data_analysis.ipynb` | Explore sales KPIs, order statuses, monthly sales, products, categories, customers, payments, and returns |
| `04_sales_customer_analysis.ipynb` | Analyze sales performance, product performance, customer segments, historical customer spend, repeat customers, and retention |
| `05_data_visualization.ipynb` | Create charts for monthly sales, top products, category sales, customer distribution, and payment methods |

### Sales value calculation

The order-level sales value is derived from quantity, product price, and discount:

```python
sales_amount = (
    quantity
    * price
    * (1 - discount / 100)
)
```

The calculation requires joining `orders` with `products` using `product_id`.

**Metric definition:** The resulting figure is called **calculated order sales value** in this project. It is not confirmed cash collected or accounting net revenue because the calculation does not reconcile payment amounts, refunds, or exclusions for cancelled/returned orders.

### Customer segmentation

The sales/customer analysis notebook calculates Recency, Frequency, and Monetary (RFM) measures and applies these project rules:

- **High Value:** frequency of at least 3 orders and monetary spend at or above the customer-spend median.
- **Regular:** frequency of at least 2 orders and not classified as High Value.
- **Low Engagement:** one order.

The Customer Lifetime Value (CLV) measure in this project is historical customer spend over the observed dataset period. It is not a prediction of future customer value.

---

## 8. SQL Analysis

SQL analysis was completed in **MySQL Workbench**. The business-question areas include:

- Monthly sales and order trends.
- Revenue and average order value.
- Order-status distribution.
- Category-wise sales value.
- Top products by sales value and quantity.
- Customer order frequency and repeat purchasing.
- Customer spending and segment analysis.
- Payment-method distribution and payment statuses.
- Return counts and return reasons.

The exact standalone SQL script was not included in the uploaded project materials reviewed for this README. Add the actual query file to `04_SQL/` if you want visitors to run the SQL work directly.

### Example: calculated sales value by category

```sql
SELECT
    p.category,
    SUM(
        o.quantity * p.price * (1 - o.discount / 100)
    ) AS calculated_sales_value
FROM orders AS o
JOIN products AS p
    ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY calculated_sales_value DESC;
```

This query uses the available order and product fields. It does not account for payment amounts, refunds, or exclusions by order status.

---

## 9. Power BI Dashboard

The Power BI dashboard contains the following KPI cards:

- Total Revenue (displayed approximately as **₹6.13M**)
- Total Orders (**3K**)
- Total Customers (**500**)
- Total Quantity Sold (displayed approximately as **5K**)
- Average Order Value (displayed approximately as **₹2.04K**)
- Repeat Customers (**492**)
- Repeat Customer Percentage (**98.40%**)
- One-time Customer Percentage (**1.60%**, dashboard definition described below)

### Dashboard visuals

1. Monthly Sales Trend
2. Sales by Category
3. Top 10 Products by Revenue
4. Orders by Order Status
5. Payment Method Distribution

### Slicers

- Date
- Product Category
- Order Status

### Data model relationships

| One side | Many side |
|---|---|
| Customers (1) | Orders (*) |
| Products (1) | Orders (*) |
| Orders (1) | Payments (*) |
| Orders (1) | Returns (*) |

The Power BI `.pbix` file and dashboard screenshots were not included in the materials reviewed for this README. Add the actual dashboard file and screenshots to `05_PowerBI/` when available.

---

## 10. Key Findings

The following findings are based on the cleaned data and the approved Python analysis notebooks.

| Metric / Finding | Result |
|---|---:|
| Registered customers | 500 |
| Customers who placed at least one order | 497 |
| Orders | 3,000 |
| Products | 30 |
| Total quantity ordered | 4,840 |
| Calculated order sales value | ₹6,128,294.88 |
| Average order value | ₹2,042.76 |
| Repeat purchasers | 492 |
| One-time purchasers | 5 |
| Highest-revenue category | Home & Kitchen |
| Top product by calculated sales value | Air Fryer |
| Top product by quantity | Mixer Grinder |
| Most-used payment method | UPI — 1,058 payments (35.27%) |
| Return records | 200 (6.67% of 3,000 orders, using return records) |

### Category performance

| Category | Calculated sales value |
|---|---:|
| Home & Kitchen | ₹1,811,568.50 |
| Electronics | ₹1,371,147.00 |
| Sports | ₹1,002,953.00 |
| Fashion | ₹855,713.50 |
| Books | ₹585,298.90 |
| Beauty | ₹501,614.70 |

### Top product findings

- **Air Fryer** is the top product by calculated sales value: **₹697,610.45**.
- **Mixer Grinder** is the top product by quantity: **185 units**.

### Customer segments

| Segment | Customers |
|---|---:|
| High Value | 249 |
| Regular | 243 |
| Low Engagement | 5 |

### Customer percentage definitions — read carefully

There are 500 registered customers, but only 497 customers placed an order.

- **98.99% repeat-purchaser rate** = 492 repeat purchasers ÷ 497 purchasing customers.
- **98.40% registered-customer rate** = 492 repeat customers ÷ 500 registered customers.
- There are **5 one-time purchasers** and **3 registered customers with no orders**.

The dashboard's **1.60%** is the complement of 492 repeat customers among all 500 registered customers (8/500). It therefore includes both the 5 one-time purchasers and the 3 customers with no orders. It is not the same as the Python one-time-purchaser count.

### Returns interpretation

The returns table contains **200 return records** across 200 unique orders. Dividing 200 by 3,000 orders gives **6.67%** as a return-record rate. The order table has **145 orders** with `order_status = 'Returned'`. These are different measures and should not be treated as interchangeable until the business rule and records are reconciled.

### Partial final month

The dataset ends on **2026-09-15**. September 2026 is therefore incomplete; its monthly total should not be compared directly with full months.

---

## 11. Business Recommendations

1. **Customer retention:** Continue measuring repeat purchases and use relevant loyalty or follow-up campaigns to encourage future orders.
2. **High-value customers:** Consider personalized offers and recommendations for the High Value segment.
3. **Top products:** Monitor availability and evaluate relevant product bundles or cross-sell opportunities around the Air Fryer and Mixer Grinder.
4. **Low-performing categories:** Review assortment, pricing, product quality, and marketing performance for categories with lower calculated sales value.
5. **Increase average order value:** Test complementary products, bundles, and threshold-based offers, then measure the effect.
6. **Data-driven marketing:** Use purchase frequency, customer segment, category preference, and purchase recency to tailor campaigns.

These are recommendations for further business testing; the project data does not establish that any proposed action will necessarily improve sales or profit.

---

## 12. How to Run the Project

### Step 1 — Download or clone the project

Keep the folder structure shown above so that the relative paths used in the notebooks continue to work.

### Step 2 — Install Python libraries

Create and activate a virtual environment if desired, then install the libraries used in the notebooks:

```bash
pip install pandas numpy matplotlib seaborn openpyxl jupyter
```

### Step 3 — Open Jupyter Notebook

```bash
jupyter notebook
```

### Step 4 — Run the notebooks in order

Open the notebooks inside `02_Python/` and execute them in the order listed in the Python Analysis section. The cleaned CSVs should be available in `03_Cleaned_Data/` before running the EDA and later analysis notebooks.

### Step 5 — Run SQL analysis

Open MySQL Workbench, connect to your MySQL instance, load the project tables, and run the SQL queries. The SQL script should be added to `04_SQL/` when available.

### Step 6 — Open the Power BI dashboard

Open the actual `.pbix` file from `05_PowerBI/` when it is added. Use the Date, Product Category, and Order Status slicers to explore the visuals.

---

## 13. Limitations & Future Improvements

- Add product cost data to analyze profit and profit margin.
- Reconcile order statuses, return records, payment outcomes, and refunds before describing calculated sales value as realized revenue.
- Investigate why 200 return records differ from 145 orders marked as Returned.
- Build cohort-based retention analysis with a clearly defined observation period.
- Develop and validate predictive customer lifetime value or churn models.
- Add a calendar table and consistent DAX definitions for time intelligence.
- Treat the final month as partial or compare equal-length periods.

---

## 14. Conclusion

This project demonstrates an end-to-end beginner Data Analyst workflow: data understanding, data cleaning, exploratory data analysis, sales and customer analysis, SQL business questions, and Power BI reporting. It highlights the importance of validating metric definitions and using the correct denominator when communicating customer and sales KPIs.

---

## 15. Author

**Harshwardhan Jogdand**  
**Role:** Aspiring Data Analyst  
**Project:** E-Commerce Sales & Customer Analytics  
**Tools:** Excel, Python, SQL, MySQL Workbench, Power BI
