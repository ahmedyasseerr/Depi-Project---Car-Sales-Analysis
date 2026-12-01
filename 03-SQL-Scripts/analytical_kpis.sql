SELECT
    COUNT(*) AS Total_Sales,
    SUM(CAST(selling_price AS SIGNED)) AS Total_Revenue,
    AVG(CAST(selling_price AS DECIMAL(18,2))) AS Average_Price
FROM fact_sales;

SELECT
    COUNT(*) AS Total_Records,
    AVG(CAST(mmr AS DECIMAL(18,2))) AS Average_MMR,
    AVG(CAST(selling_price AS DECIMAL(18,2))) AS Average_Selling_Price,
    AVG(
        (CAST(mmr AS DECIMAL(18,2)) - selling_price)
        / NULLIF(mmr, 0) * 100
    ) AS Average_Depreciation_Rate
FROM fact_sales;

SELECT
    CASE
        WHEN selling_price > mmr THEN 'Above MMR'
        WHEN selling_price < mmr THEN 'Below MMR'
        ELSE 'Equal to MMR'
    END AS Price_Category,
    COUNT(*) AS Total_Cars,
    AVG(CAST(selling_price AS DECIMAL(18,2))) AS Avg_Selling_Price,
    AVG(CAST(mmr AS DECIMAL(18,2))) AS Avg_MMR
FROM fact_sales
GROUP BY
    CASE
        WHEN selling_price > mmr THEN 'Above MMR'
        WHEN selling_price < mmr THEN 'Below MMR'
        ELSE 'Equal to MMR'
    END;
