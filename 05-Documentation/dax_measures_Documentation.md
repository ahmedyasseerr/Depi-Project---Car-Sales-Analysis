DAX Measures Documentation

Car Sales Analysis Project

Department: Data Calculation & Analysis (SQL & DAX)
Tools: Power BI Desktop – DAX
Database: car_sales_dw

⸻

1. Total Revenue KPI

Formula:

Total Revenue KPI =
SUM(fact_sales[selling_price])

Description: Calculates the total revenue generated from all vehicle sales.

2. Average Price KPI

Formula:

Average Price KPI =
AVERAGE(fact_sales[selling_price])

Description: Calculates the average selling price of all vehicles.

3. MoM Growth KPI

Formula:

MoM Growth KPI =
VAR CurrentRevenue = [Total Revenue KPI]
VAR PreviousRevenue =
    CALCULATE(
        [Total Revenue KPI],
        PREVIOUSMONTH(dim_date[full_date])
    )
RETURN
    DIVIDE(
        CurrentRevenue - PreviousRevenue,
        PreviousRevenue,
        0
    )

Description: Calculates the month-over-month percentage change in total revenue.

4. Value Retention KPI

Formula:

Value Retention KPI =
DIVIDE(
    AVERAGE(fact_sales[selling_price]),
    AVERAGE(fact_sales[mmr]),
    0
)

Description: Measures the relationship between average selling price and average MMR value.

⸻

Formatting

* Total Revenue: Decimal Number.
* Average Price: Decimal Number (2 decimal places).
* MoM Growth: Percentage (2 decimal places).
* Value Retention: Percentage (2 decimal places).

Project: Car Sales Dashboard