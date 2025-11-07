

## 🧠 Customer Behavior Analytics Project

### 📁 Project Overview

This project analyzes **customer shopping behavior** using a combination of **SQL**, **Python**, and **Power BI**.
The workflow demonstrates how raw customer data can be cleaned, analyzed, and visualized to derive **data-driven insights** about purchasing patterns, subscription behavior, and category performance.

---

## 🧩 Project Components

| File                                                        | Description                                                                                |
| ----------------------------------------------------------- | ------------------------------------------------------------------------------------------ |
| **`csta.sql`**                                              | Contains SQL queries for data exploration, aggregation, and behavioral analysis.           |
| **`csta.ipynb`**                                            | Jupyter Notebook for Python-based data cleaning, statistical analysis, and transformation. |
|**`Customer Behavior Dashboard.pbix`**| An interactive Power BI dashboard that visualizes insights from the dataset.               |

---

## 🗂 Dataset Overview

The dataset used is **`customer_shopping_behavior_cleaned`**, which includes columns like:

* `customer_id`
* `gender`
* `age_group`
* `category`
* `item_purchased`
* `purchase_amount`
* `review_rating`
* `subscription_status`
* `shipping_type`
* `previous_purchases`
* `discount_applied`

---

## 🧾 1. SQL Analysis (`csta.sql`)

### 🔍 Key Queries

1. **Retrieve all customer shopping records** – for overview and validation.
2. **Total purchase by gender** – to identify spending patterns.
3. **High-value discounted purchases** – customers who used discounts but spent above average.
4. **Top 5 items by review rating** – product quality insights.
5. **Compare average purchase by shipping type** – operational performance.
6. **Subscription analysis** – impact of subscriptions on sales.
7. **Top 5 discounted purchases** – promotional effectiveness.
8. **Customer segmentation** – classify as New, Returning, or Loyal.
9. **Top 3 purchased items per category** – product popularity.
10. **Repeat buyers by subscription** – customer retention metric.
11. **Revenue by age group** – key demographic contributors.

These queries form the analytical foundation for both Python exploration and Power BI visualization.

---

## 🐍 2. Python Analysis (`csta.ipynb`)

### 🧹 Data Preparation

* Import CSV into Pandas DataFrame.
* Clean missing or inconsistent values.
* Convert categorical columns into readable formats.
* Derive new columns such as **`age_group`** and **`purchase_frequency_days`**.


### 🧠 Libraries Used

```python
import pandas as pd

```

---

## 📈 3. Power BI Dashboard

### 🎨 Dashboard Name: **Customer Behavior Dashboard**  

![Customer Behavior Dashboard](<Screenshot 2025-11-06 224840.png>)

#### 📌 Key Insights

* **Total Customers:** 3.9K
* **Average Rating:** 3.75
* **Average Purchase Amount:** $59.76
* **Top Categories:** Clothing & Accessories
* **Highest Revenue Group:** Young Adults
* **Subscription Breakdown:** Yes (27%) / No (73%)

#### 🧱 Visuals Included

| Visualization       | Description                                          |
| ------------------- | ---------------------------------------------------- |
| **Cards (KPIs)**    | Total Customers, Avg Rating, Avg Purchase            |
| **Bar Chart**       | Revenue by Category                                  |
| **Donut Chart**     | Subscription Status                                  |
| **Bar Chart**       | Sales by Category                                    |
| **Horizontal Bars** | Revenue & Customers by Age Group                     |
| **Slicers**         | Subscription Status, Gender, Category, Shipping Type |

#### 🎨 Theme

* **Style:** Dark Mode
* **Primary Color:** Bright Orange (#FFA500)
* **Font Color:** White
* **Contrast:** High contrast for visual clarity

---

## ⚙️ Setup Instructions

### 🧑‍💻 Prerequisites

* **Python 3.10+**
* **SQL Server / MySQL**
* **Power BI Desktop**
* **VS Code** (optional for SQL + Jupyter)

### 🪜 Steps to Reproduce

1. **Run SQL scripts** (`csta.sql`) in your SQL Server to explore or export data.
2. **Clean & Analyze in Python** using `csta.ipynb`.
3. **Import Cleaned CSV into Power BI**.
4. **Build visuals as shown in Power BI**

---

## 📊 Insights Summary

* **Young Adults** contribute the highest revenue and customer count.
* **Clothing** is the most popular and profitable category.
* **Subscription users** show a **higher average purchase** than non-subscribers.
* **Discounts** positively influence spending when strategically applied.
* **Express shipping** leads in purchase value compared to standard.

---

## 🏁 Conclusion

This end-to-end data project demonstrates how **SQL, Python, and Power BI** integrate seamlessly to transform raw data into actionable business insights.
It highlights **data cleaning, analysis, visualization, and storytelling** — essential skills for any data analyst.

---


