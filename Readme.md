# 📊 Regional Sales & Profitability Analysis Dashboard

An end-to-end Business Intelligence project focused on analyzing regional sales performance, customer profitability, product efficiency, channel contribution, and geographic sales trends using **Python, MySQL, SQL, and Power BI**.

---

# 📑 Table of Contents

- [Project Overview](#-project-overview)
- [Business Problem](#-business-problem)
- [Project Objectives](#-project-objectives)
- [Tools & Technologies](#️-tools--technologies)
- [Project Structure](#-project-structure)
- [Dataset Information](#-dataset-information)
- [Data Cleaning & Preprocessing](#-data-cleaning--preprocessing)
- [SQL Analysis](#-sql-analysis)
- [Dashboard Pages](#-dashboard-pages)
- [Key Business Insights](#-key-business-insights)
- [Business Impact](#-business-impact)
- [Strategic Recommendations](#-strategic-recommendations)
- [Dashboard Preview](#-dashboard-preview)
- [How to Use](#-how-to-use)
- [Author](#-author)

---

# 🚀 Project Overview

This project analyzes regional sales data to uncover:

- Revenue drivers
- Profitability trends
- Customer efficiency
- Product performance
- Channel contribution
- Geographic sales concentration

The dashboard was designed to move beyond basic revenue reporting and help businesses understand:

> Which areas actually generate profitable growth.

The complete workflow includes:

- Data Cleaning using Python
- SQL-based business analysis
- Data modeling in Power BI
- Interactive dashboard creation
- Business insight generation

---

# 🎯 Business Problem

Businesses often focus heavily on revenue growth while ignoring profitability efficiency.

High sales volume does not always mean:

- high profit
- strong margins
- operational efficiency
- sustainable growth

This project was built to solve questions such as:

- Which customers generate the most revenue?
- Which customers are actually most profitable?
- Are high-revenue customers efficient?
- Which products should be scaled, optimized, or eliminated?
- Which sales channels drive the best profitability?
- Which states contribute the highest revenue and profit?

---

# 📌 Project Objectives

- Analyze regional sales performance
- Identify top revenue and profit drivers
- Evaluate customer profitability efficiency
- Compare sales channels by revenue and margin
- Analyze geographic contribution by state
- Build an interactive business dashboard
- Generate actionable business recommendations

---

# 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning & preprocessing |
| SQL | Data analysis & business querying |
| MySQL | Database management |
| Power BI | Dashboard development & visualization |

---

# 📂 Project Structure

```bash
Regional-Sales-Analysis/
│
├── Dashboard/
│   └── Regional_Sales_Analysis.pbix
│
├── Dataset/
│   ├── Regional_Sales_Dataset.xlsx
│   └── regional_sales_clean.csv
│
├── Images/
│   ├── Executive Sales Overview.png
│   ├── Product & Channel Performance.png
│   └── Customer & Geographic Insights.png
│
├── Notebooks/
│   └── Regional_Sales_Analysis.ipynb
│
├── Report/
│   └── Regional_Sales_Analysis_Report.pdf
│
├── Sql/
│   └── Sql_queries.sql
│
└── README.md
```

---

# 📊 Dataset Information

The dataset contains transactional regional sales records across multiple dimensions.

### Dataset Includes

| Category | Description |
|---|---|
| Customers | Company-level customer transactions |
| Products | Product sales and profitability |
| Channels | Wholesale, Distributor, Export |
| Geography | State-wise performance |
| Orders | Revenue, quantity, cost, profit |
| Dates | Monthly trend analysis |

---

# 🧹 Data Cleaning & Preprocessing

The raw sales data was cleaned and validated before dashboard development.

### Cleaning Steps Performed

- Removed duplicate records
- Handled missing values
- Standardized data types
- Verified revenue & profit calculations
- Cleaned inconsistent formatting
- Validated transactional integrity

Python libraries such as **Pandas** and **NumPy** were used for preprocessing.

---

# 🧠 SQL Analysis

Analytical SQL queries were written in MySQL to compute business KPIs and insights.

### SQL Analysis Included

- Revenue trend analysis
- Profitability analysis
- Customer ranking
- Product contribution analysis
- Channel performance analysis
- State-wise revenue analysis
- Margin calculations
- Monthly growth analysis

---

# 📈 Dashboard Pages

---

# 1️⃣ Executive Sales Overview

This page provides a high-level business summary.

### KPIs Included

- Total Revenue → **$298.41M**
- Total Profit → **$111.90M**
- Profit Margin → **37.50%**
- Total Orders → **15,473**
- Average Order Value → **19.29K**

### Visuals Included

- Monthly Revenue Trend
- Monthly Profit Trend
- Revenue Growth %
- Orders vs Average Order Value

### Key Insight

Revenue growth during later months was driven more by higher Average Order Value rather than increased order volume.

---

# 2️⃣ Product & Channel Performance

This page focuses on product efficiency and channel profitability.

### Visuals Included

- Top Revenue Products
- Top Profitability Products
- Product Performance Matrix
- Channel Revenue Contribution
- Channel Profit Contribution

### Key Insights

- Product 26 generated highest revenue → **$117.29M**
- Wholesale contributed highest revenue share
- Export channel showed stronger profitability efficiency
- Several high-revenue products operated at lower margins

### Business Insight

High revenue does not automatically indicate operational efficiency.

Some products generated large sales volume while contributing weaker profitability.

---

# 3️⃣ Customer & Geographic Insights

This page analyzes customer value and geographic performance.

### Visuals Included

- Top Customers by Revenue
- Top Customers by Profit Margin
- Top Customers by Total Profit
- Top States by Revenue
- Total Profit by State

### Key Insights

| Insight | Value |
|---|---|
| Top Revenue Customer | Aibox Company |
| Highest Customer Margin | State Ltd |
| Top State by Revenue | California ($229M) |
| Top State by Profit | California ($86M) |

### Business Insight

The analysis revealed that:

- revenue leaders
- profit leaders
- efficiency leaders

are not always the same entities.

This prevents businesses from evaluating customer value using revenue alone.

---

# 📌 Key Business Insights

## 1️⃣ Revenue ≠ Profitability

The highest revenue-generating customers were not always the highest-margin customers.

This highlighted the importance of evaluating:

- scale
- efficiency
- profitability

separately.

---

## 2️⃣ Wholesale Dominates Revenue

Wholesale generated the highest overall revenue contribution.

However, margin efficiency was stronger in Export channels.

---

## 3️⃣ California Drives Business Performance

California contributed:

- highest revenue
- highest profit

creating strong geographic concentration.

---

## 4️⃣ Average Order Value Drives Growth

Revenue growth in later months was driven primarily by higher transaction value rather than increased order volume.

---

## 5️⃣ Product Optimization Opportunities Exist

Several high-volume products operated below optimal profitability levels.

This indicates:

- pricing inefficiencies
- operational cost pressure
- margin optimization opportunities

---

# 💼 Business Impact

The dashboard enables businesses to:

✅ Identify profitable customers  
✅ Detect inefficient products  
✅ Improve pricing decisions  
✅ Optimize sales channels  
✅ Reduce geographic dependency  
✅ Focus on profitable growth instead of only revenue growth  

---

# 📌 Strategic Recommendations

## Customer Strategy

Prioritize customers based on:

- Revenue
- Profit
- Profit Margin

instead of sales volume alone.

---

## Product Optimization

Review pricing and operational costs for:

- high-volume
- low-margin

products.

---

## Geographic Expansion

Reduce overdependence on California by improving sales penetration in mid-performing states.

---

## Channel Optimization

Improve operational efficiency in Wholesale while scaling high-margin Export opportunities.

---

# 🖼️ Dashboard Preview

## Executive Sales Overview

![Executive Sales Overview](Images/Executive%20Sales%20Overview.png)

---

## Product & Channel Performance

![Product & Channel Performance](Images/Product%20%26%20Channel%20Performance.png)

---

## Customer & Geographic Insights

![Customer & Geographic Insights](Images/Customer%20%26%20Geographic%20Insights.png)

---

# ▶️ How to Use

1. Download the repository
2. Open the `.pbix` file in Power BI Desktop
3. Explore dashboard pages interactively
4. Run SQL queries from `/Sql`
5. Review notebook for preprocessing workflow

---

# 👨‍💻 Author

## Adesh Bhosale

### 🔗 LinkedIn
https://www.linkedin.com/in/adeshbhosale/

---