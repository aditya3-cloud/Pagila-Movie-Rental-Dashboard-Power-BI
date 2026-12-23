# 🎬 Pagila Movie Rental Analytics Dashboard (SQL & Power BI)

## 📊 Overview

This project analyzes movie rental revenue, customer spending behavior, film category performance, and store-level inventory utilization by connecting a local **PostgreSQL (Pagila)** database to an interactive two-page **Power BI** dashboard.

## 🔍 Key Insights

* **Total Revenue & Volume:** Generated **$227.77K** in total revenue across **32,088** rentals and **599** active paying customers
* **Top Performing Genres:** **Sports**, **Sci-Fi**, and **Animation** drive the highest rental revenue across the 1,000-film catalog
* **Balanced Store Performance:** Store 1 (**$112.97K**) and Store 2 (**$114.80K**) contribute nearly equal revenue, with **958 of 1,000** unique films rented and an average return duration of **5.0 days**

## 🛠 Tools Used

* PostgreSQL & pgAdmin 4
* SQL (Joins, CTEs, Window Functions, `DATE_TRUNC`)
* Power BI Desktop & Power Query (Star Schema Modeling)
* DAX & Custom JSON Themes

## 📌 Features

* Interactive Slicers (Month dropdown, Store & MPA Rating tile buttons)
* Page Navigator buttons for seamless switching between **Executive Overview** and **Store & Inventory**
* KPI Cards (Total Revenue, Total Rentals, Paying Customers, Avg Revenue per Rental, Revenue MoM %, Unique Films Rented, Avg Rental Duration)
* Monthly Revenue Trend & Store Comparison Line Charts
* Revenue by Film Category & Store Split Bar Charts
* Rentals by MPA Rating (Donut Chart) & Pricing Tier Breakdown
* Top 10 Customers & Top 10 Films Tables with conditional formatting data bars

## 📷 Dashboard Preview

### Page 1: Executive Overview
![Executive Overview](Page1_Executive_Overview.png)

### Page 2: Store & Inventory Performance
![Store & Inventory Performance](Page2_Store_Inventory.png)

## 📁 Files

* `Pagila_Dashboard.pbix`
* `pagila-navy-teal-theme.json`
* `pagila_queries.sql`
* `Page1_Executive_Overview.png`
* `Page2_Store_Inventory.png`

## 💡 How to Use

1. Download `Pagila_Dashboard.pbix`
2. Open in Power BI Desktop
3. Explore both dashboard pages using the top slicers and Page Navigator buttons

## 📬 Connect with Me

LinkedIn: https://www.linkedin.com/in/aditya-moharil-16ba92171/
