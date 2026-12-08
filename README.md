# Customer_Shopping_Behavior_and_Revenue_Analytics
An end-to-end retail data analytics project analyzing 3,900 customer transactions to uncover revenue drivers, subscription behavior, discount effectiveness, and seasonal trends using Python, PostgreSQL, and Power BI.

## 📌 Project Overview
This project transforms raw retail transaction data into actionable business insights through a structured analytics pipeline:
1. **Data Cleaning & Feature Engineering (Python):** Handled missing ratings via category medians, standardized column names to `snake_case`, engineered `age_group` and `purchase_frequency_days`, removed redundant promotion columns, and loaded the curated table into PostgreSQL.
2. **Business Querying (PostgreSQL):** Answered 10 targeted business questions covering seasonal performance, top locations, subscription spend, discount impact, top products, and customer loyalty segmentation.
3. **Interactive Reporting (Power BI):** Built an executive dashboard with KPI cards, category/demographic breakdowns, and dynamic slicers for real-time exploration.

## 🔍 Key Insights
* **Top Revenue Drivers:** Clothing and Accessories generate the largest share of total revenue and order volume.
* **Subscription Growth Opportunity:** Most customers are non-subscribers, while average order value remains consistent across both groups—highlighting strong potential to convert repeat buyers into subscribers.
* **Discount Effectiveness:** A large share of discount users still spends at or above the overall average order value, while a small set of items relies heavily on promotions to drive sales.
* **Customer Loyalty:** Returning and loyal customers account for the majority of transactions, making retention a primary revenue driver.

---

## 💡 Business Recommendations
* **Boost Subscription Conversion:** Introduce perks like free express shipping or loyalty rewards targeting repeat non-subscribed shoppers.
* **Optimize Promotions:** Reduce blanket discounts on high-demand items and focus promos on slower-moving inventory or minimum-spend bundles.
* **Align Inventory & Campaigns:** Prioritize stock and seasonal marketing around top-performing categories and high-spending age groups.

---
## 🚀 How to Run
1. **Python Preprocessing:** Open `notebooks/` in Jupyter Notebook or VS Code, install `pandas`, `sqlalchemy`, and `psycopg2-binary`, and run the notebook to clean the data and load `customer_behavior_analysis` db into PostgreSQL.
2. **SQL Analysis:** Run the queries in `sql/` inside pgAdmin or psql to reproduce the business metrics.
3. **Power BI Dashboard:** Open the `.pbix` file in `powerbi/` using Power BI Desktop and refresh the data source if needed.
