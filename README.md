# Instacart Market Basket Analysis

## Project Overview

This project analyzes the Instacart Market Basket dataset to understand customer shopping behavior, product reorder patterns, product performance, and frequently purchased product combinations.

The goal of this project is to generate business insights that can help with:

- Product recommendations
- Cross-selling strategies
- Inventory planning
- Customer segmentation
- Customer retention
- Dashboard reporting

This project was built as a professional Data Analyst portfolio project using Python, SQL, and Power BI.

---

## Business Problem

Instacart wants to better understand how customers shop on its platform.

The key business questions are:

1. What are the most ordered products?
2. Which departments drive the highest order volume?
3. When do customers place the most orders?
4. What is the average basket size?
5. Which products are reordered frequently?
6. Which products are commonly purchased together?
7. What customer segments can be identified from shopping behavior?
8. How can these insights support recommendations and customer retention?

---

## Dataset

Dataset source: Kaggle Instacart Market Basket Analysis

The dataset contains grocery order data including:

- Orders
- Products
- Aisles
- Departments
- Prior order products
- Train order products
- Reorder indicators

### Dataset Size

| Table | Rows | Columns |
|---|---:|---:|
| aisles | 134 | 2 |
| departments | 21 | 2 |
| orders | 3,421,083 | 7 |
| order_products_prior | 32,434,489 | 4 |
| order_products_train | 1,384,617 | 4 |
| products | 49,688 | 4 |

---

## Tools and Technologies

- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- SQL
- SQLite
- Power BI
- VS Code
- GitHub

---

## Project Structure

```text
Instacart-Market-Basket-Analysis/
│
├── data/
│   ├── raw/
│   ├── processed/
│   └── database/
│
├── notebooks/
│   ├── 01_data_understanding.ipynb
│   ├── 02_data_cleaning.ipynb
│   ├── 03_exploratory_data_analysis.ipynb
│   ├── 04_sql_analysis.ipynb
│   ├── 05_market_basket_analysis.ipynb
│   ├── 06_customer_segmentation.ipynb
│   └── 07_dashboard_preparation.ipynb
│
├── sql/
│   └── business_queries.sql
│
├── dashboard/
│   ├── data/
│   └── Instacart_Market_Basket_Dashboard.pbix
│
├── reports/
│   └── executive_summary.md
│
├── images/
│   ├── executive_overview_dashboard.png
│   ├── product_basket_analysis_dashboard.png
│   └── customer_segmentation_dashboard.png
│
├── README.md
└── requirements.txt
```

---

## Data Cleaning and Preparation

The raw data was cleaned and prepared using Python.

Main cleaning steps:

- Loaded and inspected all raw CSV files.
- Checked missing values and duplicate rows.
- Merged products with aisle and department information.
- Combined prior and train order-product tables.
- Created clean transaction-level datasets.
- Created dashboard-ready CSV files for Power BI.

The main missing value was in `days_since_prior_order`, which is expected for first-time orders. These values were filled with 0 for analysis.

---

## Key KPIs

| KPI | Value |
|---|---:|
| Total Orders | 3.42M |
| Total Customers | 206.21K |
| Total Products | 49.69K |
| Average Basket Size | 10.11 |
| Average Days Between Orders | 10.44 |
| Overall Reorder Rate | 59.01% |

---

## Exploratory Data Analysis

The EDA focused on understanding customer order behavior, product performance, department performance, reorder behavior, and basket size.

### Main Findings

- Customer orders are concentrated during daytime hours.
- Fresh produce products dominate order volume.
- Produce is the highest-performing department.
- The average basket contains around 10 items.
- The overall reorder rate is approximately 59%, showing strong repeat purchase behavior.

---

## SQL Analysis

SQL was used to answer business questions from the cleaned datasets.

Example SQL analysis included:

- Top 10 most ordered products
- Top reordered products
- Department order volume and reorder rate
- Orders by hour
- Average basket size
- Top aisles by order volume
- Customer order frequency

The SQL queries are stored in:

```text
sql/business_queries.sql
```

---

## Market Basket Analysis

Market basket analysis was performed to identify products commonly purchased together.

The analysis calculated:

- Pair count
- Support
- Confidence
- Lift

### Most Frequent Product Pairs

| Product 1 | Product 2 | Pair Count | Lift |
|---|---|---:|---:|
| Bag of Organic Bananas | Organic Hass Avocado | 64,761 | 2.48 |
| Bag of Organic Bananas | Organic Strawberries | 64,702 | 1.99 |
| Organic Strawberries | Banana | 58,330 | 1.44 |
| Banana | Organic Avocado | 55,611 | 2.06 |
| Organic Baby Spinach | Banana | 53,395 | 1.44 |

### Strong Product Associations

| Product 1 | Product 2 | Pair Count | Lift |
|---|---|---:|---:|
| Sparkling Lemon Water | Lime Sparkling Water | 8,874 | 17.89 |
| Lime Sparkling Water | Sparkling Water Grapefruit | 13,789 | 12.00 |
| Sparkling Lemon Water | Sparkling Water Grapefruit | 9,553 | 11.79 |
| Jalapeno Peppers | Bunched Cilantro | 6,034 | 9.57 |
| Orange Bell Pepper | Red Peppers | 5,529 | 7.75 |

### Business Meaning

Frequent product pairs can be used for cart recommendations and bundle promotions. Strong product associations can support cross-selling strategies and personalized recommendations.

For example, if a customer adds organic bananas to the cart, the platform can recommend organic strawberries, organic avocados, or spinach. If a customer buys jalapeno peppers, it can recommend cilantro, lime, or red onion because these items are often bought together.

---

## Customer Segmentation

Customers were segmented using explainable business rules based on:

- Total orders
- Average basket size
- Reorder ratio
- Average days between orders
- Total items ordered

### Customer Segments

| Segment | Customer Count |
|---|---:|
| Regular Customer | 75,161 |
| Occasional Customer | 73,591 |
| High-Value Loyal Customer | 22,624 |
| Frequent Small-Basket Customer | 21,256 |
| Low-Reorder Customer | 13,577 |

### Segment KPI Summary

| Segment | Customers | Avg Orders | Avg Basket Size | Reorder Ratio | Avg Days Between Orders |
|---|---:|---:|---:|---:|---:|
| Frequent Small-Basket Customer | 21,256 | 38.66 | 5.36 | 62.85% | 8.71 |
| High-Value Loyal Customer | 22,624 | 42.53 | 14.03 | 72.39% | 8.43 |
| Low-Reorder Customer | 13,577 | 10.66 | 7.84 | 22.15% | 14.89 |
| Occasional Customer | 73,591 | 5.27 | 9.02 | 28.53% | 15.58 |
| Regular Customer | 75,161 | 14.70 | 10.31 | 50.41% | 13.90 |

### Segment Insights

High-Value Loyal Customers showed the strongest engagement with high order frequency, larger basket sizes, and high reorder ratios.

Occasional Customers represent a large reactivation opportunity because they form a large customer group but have low order frequency and low reorder behavior.

Frequent Small-Basket Customers order often but buy fewer items per order, making them a good target for basket-building offers.

---

## Power BI Dashboard

A 3-page Power BI dashboard was created.

### Page 1: Executive Overview

![Executive Overview](images/executive_overview_dashboard.png)

![Executive Overview](images/executive_overview_dashboard1.png)

This page shows high-level KPIs, order trends, department performance, and time-based order behavior.

### Page 2: Product and Market Basket Analysis

![Product and Market Basket Analysis](images/product_basket_analysis_dashboard.png)

This page shows top products, reordered products, frequent product pairs, and strongest product associations.

### Page 3: Customer Segmentation

![Customer Segmentation](images/customer_segmentation_dashboard.png)

This page shows customer segment distribution, segment KPIs, reorder behavior, and favorite departments by segment.

---

## Business Recommendations

1. Use frequently bought-together products for cart recommendations.
2. Create bundle offers using strong product associations.
3. Use high-reorder products for personalized reorder reminders.
4. Improve inventory planning for produce and other high-volume departments.
5. Target occasional customers with reactivation campaigns.
6. Encourage frequent small-basket customers to increase basket size using bundle offers or free-delivery thresholds.
7. Convert regular customers into loyal customers through personalized offers and loyalty programs.

---

## Final Conclusion

This project shows how large-scale grocery transaction data can be transformed into useful business insights.

Using Python, SQL, and Power BI, the analysis identified customer shopping patterns, product performance trends, reorder behavior, frequent product combinations, and customer segments.

The findings can help improve product recommendations, increase basket size, support cross-selling, improve inventory planning, and strengthen customer retention strategies.

---

