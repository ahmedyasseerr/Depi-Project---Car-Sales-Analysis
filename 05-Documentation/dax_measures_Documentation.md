DAX Measures Documentation

Car Sales Analysis Project

Department: Data Calculation & Analysis (SQL & DAX)
Tools: Power BI Desktop – DAX
Database: car_sales_dw

⸻

1. Total Revenue

Formula:

Total Revenue =
SUM(fact_sales[selling_price])

Description: Calculates the total revenue generated from all vehicle sales.

2. Average Price

Formula:

Average Price =
AVERAGE(fact_sales[selling_price])

Description: Calculates the average selling price of all vehicles.

3. MoM Growth

Formula:

MoM Growth =
VAR CurrentRevenue = [Total Revenue]
VAR PreviousRevenue =
    CALCULATE(
        [Total Revenue],
        PREVIOUSMONTH(dim_date[full_date])
    )
RETURN
    DIVIDE(
        CurrentRevenue - PreviousRevenue,
        PreviousRevenue,
        0
    )

Description: Calculates the month-over-month percentage change in total revenue.

4. Value Retention

Formula:

Value Retention =
DIVIDE(
    AVERAGE(fact_sales[selling_price]),
    AVERAGE(fact_sales[mmr]),
    0
)

Description: Measures the relationship between average selling price and average MMR value.

5. Total Cars Sold

Formula:

Total Cars Sold =
COUNTROWS(fact_sales)

Description: Counts the number of vehicles sold.

6. Average Odometer

Formula:

Average Odometer =
AVERAGE(fact_sales[odometer])

Description: Calculates the average mileage of the vehicles sold.

⸻

Formatting

* Total Revenue: Currency, 0 decimal places.
* Average Price: Currency, 0 decimal places.
* MoM Growth: Percentage, 1 decimal place.
* Value Retention: Percentage, 1 decimal place.
* Total Cars Sold: Whole number with thousands separator.
* Average Odometer: Whole number with thousands separator.

Project: Car Sales Dashboard
