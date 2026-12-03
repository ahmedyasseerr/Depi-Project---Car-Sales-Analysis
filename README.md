# 🚗 Car Sales & Market Trends Analysis

[![DEPI Initiative](https://img.shields.io/badge/Initiative-DEPI-blue.svg)](https://depi.gov.eg/)
[![Track](https://img.shields.io/badge/Track-Junior%20Data%20Analyst-orange.svg)](#)
[![Tech Stack](https://img.shields.io/badge/Tools-Excel%20%7C%20MySQL%20%7C%20Power%20BI-brightgreen.svg)](#)
[![Status](https://img.shields.io/badge/Status-Completed-success.svg)](#)

---

## 📌 Project Overview
This project is an end-to-end data analysis solution developed as part of the **Digital Egypt Pioneers Initiative (DEPI)** under the **Junior Data Analyst** track. 

The primary objective is to analyze a comprehensive car sales dataset to uncover market trends, examine vehicle pricing factors, and evaluate sales performance across various states, providing actionable insights for business decision-makers.

---

## 🎯 Key Objectives
- **Top Performers:** Identify the highest-selling car brands and models.
- **Valuation & Depreciation:** Analyze the impact of vehicle age and mileage (odometer) on the selling price.
- **Market Price Comparison:** Compare actual selling prices against estimated market values (MMR) to evaluate profit margins and discounts.
- **Interactive Reporting:** Deliver an intuitive, user-friendly Power BI dashboard for stakeholders.

---

## 🛠️ Technology Stack
- **Data Collection & Auditing:** Microsoft Excel
- **Data Cleaning & Preprocessing:** Microsoft Excel & Power Query
- **Data Modeling & Storage:** MySQL
- **Data Calculation & Querying:** SQL & DAX (Power BI)
- **Data Visualization:** Microsoft Power BI
- **Version Control & Collaboration:** Git & GitHub

---

## 👥 Team Members & Roles

| Team Member | Role | Key Responsibilities |
| :--- | :--- | :--- |
| **Nourhan Mohammed Gaber** | **Data Collection & Auditing** | Understand dataset columns, document business requirements, and audit raw data quality. |
| **Mai Hamada Saber** | **Data Cleaning - Text** | Clean text variables, standardize categorical values, fix data types, and remove duplicates. |
| **Mohammed Eid Zaki** | **Data Cleaning - Numbers** | Format date fields, handle missing and incorrect numerical values, and detect price outliers. |
| **Mohammed Alaa Korani** | **Data Modeling** | Design the Schema, define keys, and create database tables in SQL. |
| **Hossam Hisham Abdelmoneim** | **Data Calculation** | Formulate complex SQL analytical queries and create DAX measures for core KPIs. |
| **Ahmed Yasser Salah** | **Data Visualization** | Architect and design interactive Power BI dashboard pages, visual layouts, and dynamic slicers. |

---

## 📅 Project Milestones

| Milestone | Deliverable | Duration | Status |
| :--- | :--- | :--- | :--- |
| **Phase 1: Planning** | Project proposal, task allocation, and documentation | Week 1 | Completed |
| **Phase 2: Data Cleaning** | Cleaned dataset without nulls or invalid values | Week 2 | Completed |
| **Phase 3: Database & SQL** | SQL tables, schema creation, and analytical queries | Week 3 | Completed |
| **Phase 4: Power BI Dashboard** | Interactive multi-page Power BI dashboard | Week 4 | Completed |
| **Phase 5: Final Review** | Data verification, presentation slides, and final delivery | Week 5 | Completed |

✅ **Project Status: Completed** — all phases are delivered.

---

## 📂 Repository Structure

```
Depi-Project---Car-Sales-Analysis/
├── 01-Datasets/
│   └── car_prices.csv
├── 02-Excel-Analysis/
│   └── Cleaned_Data.xlsx
├── 03-SQL-Scripts/
│   ├── analytical_kpis.sql
│   └── create_tables.sql
├── 04-PowerBI-Dashboard/
│   └── Car_Sales_Dashboard.pbix
├── 05-Documentation/
│   ├── Car_Sales_Final_Project.pdf
│   ├── Car_Sales_Project_Documentation.pdf
│   ├── Data Collection and Auditing Summary.pdf
│   ├── Data_Cleaning_Report.pdf
│   ├── Project_Planning_and_Management.pdf
│   ├── dax_measures_Documentation.md
│   └── schema_diagram.svg
├── .gitignore
└── README.md
```

## 📈 Power BI Dashboard
The dashboard (`04-PowerBI-Dashboard/Car_Sales_Dashboard.pbix`) connects to the `car_sales_dw` MySQL database and has a Home page plus three analysis pages:
- **Home:** project title, a short description, navigation buttons to each page, and the project team.
- **Car Sales Overview:** Total Revenue, Average Price, Value Retention and Total Cars Sold cards, monthly revenue trend, top 10 makes by revenue, and Make / Year slicers.
- **Market & Pricing Analysis:** top 10 states by cars sold, average price by model year, MoM revenue growth, and a make-level summary table.
- **Vehicle Insights:** transmission mix, top colors, value retention gauge, mileage vs price by make, and average price by condition.

## 📊 Dataset Overview
- **Dataset Title:** Vehicle Sales and Market Trends
- **Total Records:** 558,195 raw transaction records, 231,502 records after cleaning
- **Key Columns:** year, make, model, trim, body, transmission, vin, state, condition, odometer, color, interior, seller, mmr, sellingprice, saledate.

## 🧩 Data Modeling Notes
- **Condition scale fix:** In the cleaned dataset, 30,943 records store `condition` on a 1–5 scale while the rest use 11–49. During the MySQL load these values are multiplied by 10, so `condition_score` uses one 10–50 scale.
- **Continuous calendar:** `dim_date` covers every day from 2014-01-01 to 2015-07-20 (566 days), so Power BI can mark it as a date table and time-intelligence measures such as MoM Growth work correctly.
