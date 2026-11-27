# Olist E-Commerce Operations & Customer Satisfaction Analytics

An end-to-end Data Analytics & Business Intelligence project analyzing **96,478+ delivered orders** from the Brazilian E-Commerce Public Dataset (Olist) using **Google BigQuery (SQL)**, **Microsoft Excel**, and **Power BI**.

## Business Problem & Objectives
E-commerce marketplaces face severe customer churn when shipping delays go unmonitored. This analysis evaluates:
1. **Revenue & Regional Growth:** Monthly revenue trajectory, top-performing product categories, and gross sales concentration across Brazilian states.
2. **Logistics Bottlenecks & Churn Risk:** How delivery delays impact customer review scores and trigger 1-star complaint spikes.

## Tech Stack
- **Cloud Data Warehouse & SQL:** Google BigQuery (Multi-table Joins, CTEs, `DATE_DIFF`, Conditional Aggregations)
- **Data Visualization:** Power BI Desktop (2-Page Interactive Executive Dashboard) & Microsoft Excel
- **Version Control:** GitHub

## Key Insights & Recommendations
- **Delivery Delay Impact:** On-time/early deliveries (`89,443` orders) maintain high customer satisfaction, whereas orders delayed by **7+ days** cause average ratings to drop sharply and 1-star reviews to spike.
- **Regional Bottlenecks:** São Paulo (`SP`) leads total gross revenue (`13.22M` overall), while high-delay states require courier SLA optimization to lift overall customer retention.

## Dashboard Previews
### Power BI — Page 1: Sales & Regional Overview
![Sales & Regional Overview](page1.png)

### Power BI — Page 2: Delivery Operations & Customer Satisfaction
![Delivery Operations & Customer Satisfaction](page2.png)

### Excel Exploratory Dashboard
![Excel Dashboard](excel.png)
