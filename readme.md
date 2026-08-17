# E-commerce Sales & Customer Segmentation

![Dashboard](dashboard.png)

An end-to-end **E-commerce Sales & Customer Segmentation** project focused on analyzing sales performance, customer behavior, and customer value using **Python, SQL, and Power BI**.

---

## Project Overview

This project analyzes an online retail dataset containing transactional sales data from **December 2010 to December 2011**.

The project covers the complete analytics workflow:

- Data cleaning and preprocessing
- Exploratory Data Analysis (EDA)
- Sales and revenue analysis
- Product and country analysis
- Customer behavior analysis
- RFM (Recency, Frequency, Monetary) analysis
- Customer segmentation
- SQL-based business analysis
- Interactive Power BI dashboard

---

## Key Business Metrics

| Metric | Value |
|---|---:|
| Total Revenue | **£8.89M** |
| Total Orders | **18,532** |
| Unique Customers | **4,338** |
| Unique Products | **3,665** |
| Total Units Sold | **5.15M** |
| Average Order Value | **£479.56** |

### Analysis Period

**December 2010 – December 2011**

---

## Tools & Technologies

- **Python**
- **Pandas**
- **Jupyter Notebook**
- **SQLite**
- **SQL**
- **Power BI**
- **Git & GitHub**

---

## Project Workflow

```text
Raw E-commerce Dataset
        ↓
Data Cleaning & Preprocessing
        ↓
Exploratory Data Analysis
        ↓
Sales & Revenue Analysis
        ↓
RFM Analysis
        ↓
Customer Segmentation
        ↓
SQLite Database
        ↓
SQL Business Analysis
        ↓
Power BI Dashboard
        ↓
Business Insights
```

---

## Data Cleaning

The original dataset contained **541,909 transaction records**.

The data cleaning process included:

- Removing invalid transactions
- Removing negative quantities
- Removing negative unit prices
- Handling missing customer information
- Converting invoice dates into datetime format
- Creating a Revenue column

### Revenue Calculation

```python
Revenue = Quantity × UnitPrice
```

### Final Cleaned Dataset

```text
Rows: 392,692
Columns: 9
Missing Values: 0
Negative Quantity: 0
Negative Unit Price: 0
```

### Final Dataset Columns

```text
InvoiceNo
StockCode
Description
Quantity
InvoiceDate
UnitPrice
CustomerID
Country
Revenue
```

---

## Exploratory Data Analysis

The cleaned dataset was analyzed to understand:

- Revenue trends over time
- Top-performing products
- Revenue by country
- Customer purchasing behavior
- Order and product performance

### Monthly Revenue

| Month | Revenue |
|---|---:|
| Dec 2010 | £570,422.73 |
| Jan 2011 | £568,101.31 |
| Feb 2011 | £446,084.92 |
| Mar 2011 | £594,081.76 |
| Apr 2011 | £468,374.33 |
| May 2011 | £677,355.15 |
| Jun 2011 | £660,046.05 |
| Jul 2011 | £598,962.90 |
| Aug 2011 | £644,051.04 |
| Sep 2011 | £950,690.20 |
| Oct 2011 | £1,035,642.45 |
| Nov 2011 | £1,156,205.61 |
| Dec 2011 | £517,190.44 |

Revenue reached its highest recorded monthly value in **November 2011**.

---

## Top Products by Revenue

The top products by revenue were:

| Rank | Product | Revenue |
|---:|---|---:|
| 1 | PAPER CRAFT , LITTLE BIRDIE | £168,469.60 |
| 2 | REGENCY CAKESTAND 3 TIER | £142,264.75 |
| 3 | WHITE HANGING HEART T-LIGHT HOLDER | £100,392.10 |
| 4 | JUMBO BAG RED RETROSPOT | £85,040.54 |
| 5 | MEDIUM CERAMIC TOP STORAGE JAR | £81,416.73 |
| 6 | POSTAGE | £77,803.96 |
| 7 | PARTY BUNTING | £68,785.23 |
| 8 | ASSORTED COLOUR BIRD ORNAMENT | £56,413.03 |
| 9 | Manual | £53,419.93 |
| 10 | RABBIT NIGHT LIGHT | £51,251.24 |

---

## Revenue by Country

The United Kingdom generated the majority of the revenue.

| Rank | Country | Revenue |
|---:|---|---:|
| 1 | United Kingdom | £7,285,024.64 |
| 2 | Netherlands | £285,446.34 |
| 3 | EIRE | £265,262.46 |
| 4 | Germany | £228,678.40 |
| 5 | France | £208,934.31 |
| 6 | Australia | £138,453.81 |
| 7 | Spain | £61,558.56 |
| 8 | Switzerland | £56,443.95 |
| 9 | Belgium | £41,196.34 |
| 10 | Sweden | £38,367.83 |

---

# RFM Customer Analysis

RFM analysis was used to understand customer purchasing behavior.

### RFM Metrics

**Recency**

Measures how recently a customer made a purchase.

**Frequency**

Measures how frequently a customer placed orders.

**Monetary**

Measures how much revenue a customer generated.

Each customer was assigned:

- R Score
- F Score
- M Score
- RFM Score

---

## RFM Dataset

```text
Customers: 4,338
Features: 4
```

The RFM dataset contains:

```text
CustomerID
Recency
Frequency
Monetary
```

### RFM Statistics

| Metric | Recency | Frequency | Monetary |
|---|---:|---:|---:|
| Mean | 92.54 | 4.27 | £2,048.69 |
| Median | 51 | 2 | £668.57 |
| Minimum | 1 | 1 | £3.75 |
| Maximum | 374 | 209 | £280,206.02 |

---

# Customer Segmentation

Based on RFM scores, customers were divided into five segments.

| Customer Segment | Customers | Total Revenue | Avg Revenue |
|---|---:|---:|---:|
| Champions | 933 | £6,241,545.77 | £6,689.76 |
| Loyal Customers | 1,010 | £1,403,001.63 | £1,389.11 |
| Potential Loyalists | 1,088 | £878,035.71 | £807.02 |
| At Risk | 763 | £260,496.23 | £341.41 |
| Lost Customers | 544 | £104,129.55 | £191.41 |

### Customer Segment Distribution

- **Potential Loyalists:** 1,088
- **Loyal Customers:** 1,010
- **Champions:** 933
- **At Risk:** 763
- **Lost Customers:** 544

The **Champions** segment generated the highest total revenue.

---

# SQL Analysis

The cleaned customer segmentation dataset was loaded into a **SQLite database**.

### Database

```text
data/ecommerce_analysis.db
```

### Main Table

```text
ecommerce_customer_segmentation
```

SQL analysis was used to calculate:

- Total customers
- Total orders
- Total revenue
- Revenue by customer segment
- Customer segment performance

### Example SQL Query

```sql
SELECT
    COUNT(DISTINCT CustomerID) AS Total_Customers,
    COUNT(DISTINCT InvoiceNo) AS Total_Orders,
    ROUND(SUM(Revenue), 2) AS Total_Revenue
FROM ecommerce_customer_segmentation;
```

### Result

```text
Total Customers: 4338
Total Orders: 18532
Total Revenue: £8,887,208.89
```

---

# Power BI Dashboard

The Power BI dashboard provides an interactive overview of sales performance and customer segmentation.

## KPI Cards

The dashboard includes:

1. **Total Revenue** — £8.89M
2. **Total Orders** — 18.532K
3. **Unique Customers** — 4.338K
4. **Unique Products** — 3.665K
5. **Total Quantity Sold** — 5.152M
6. **Average Order Value** — £479.56

## Dashboard Visuals

- Monthly Revenue Trend
- Revenue by Customer Segment
- Customer Distribution by Segment
- Top Products by Revenue

![Power BI Dashboard](dashboard.png)

---

# Key Business Insights

### Revenue Performance

Revenue increased significantly during the later months of 2011, reaching its highest monthly value in **November 2011**.

### Customer Value

The **Champions** segment generated approximately **£6.24M**, making it the most valuable customer segment.

### Customer Opportunity

**Potential Loyalists** represent the largest customer segment with **1,088 customers**, providing an opportunity to convert these customers into loyal customers.

### Customer Retention

The **At Risk** and **Lost Customers** segments contain a combined **1,307 customers**, highlighting an opportunity for targeted retention and re-engagement strategies.

### Product Performance

**PAPER CRAFT , LITTLE BIRDIE** generated the highest revenue among the analyzed products.

### Geographic Performance

The **United Kingdom** generated the majority of total revenue, with approximately **£7.29M**.

---

# Project Structure

```text
ecommerce-sales-customer-segmentation/
│
├── data/
│   ├── ecommerce_analysis.db
│   ├── ecommerce_customer_segmentation.csv
│   └── online_retail.csv
│
├── models/
│
├── notebooks/
│   └── ecommerce_sales_customer_segmentation.ipynb
│
├── powerbi/
│   └── ecommerce_customer_segmentation.pbix
│
├── sql/
│   └── ecommerce_analysis.sql
│
├── dashboard.png
│
└── README.md
```

---

# Project Highlights

This project demonstrates an end-to-end analytics workflow involving:

- Data cleaning
- Exploratory Data Analysis
- Data transformation
- Revenue analysis
- Customer behavior analysis
- RFM analysis
- Customer segmentation
- SQL querying
- SQLite database creation
- Power BI dashboard development
- Business insight generation

---

# Conclusion

This project combines **Python, SQL, and Power BI** to transform raw e-commerce transaction data into actionable business insights.

The analysis identifies:

- High-value customers
- Customer retention opportunities
- Top-performing products
- Revenue trends
- Geographic performance
- Customer segment performance

The resulting analysis provides a foundation for **data-driven customer retention, marketing, and business decision-making**.