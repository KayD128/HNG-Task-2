-- Compare quarterly revenue between 2021, 2022, 2023, and 2024. 
-- Which quarter had the biggest YoY growth?

WITH quarterly_revenue AS (
  SELECT
    EXTRACT(YEAR FROM paid_date) AS year,
    EXTRACT(QUARTER FROM paid_date) AS quarter,
    SUM(amount) AS total_revenue
  FROM payments_cleaned
  WHERE paid_date BETWEEN '2021-06-01' AND '2024-12-31'
  and payments_cleaned.amount > 0
  GROUP BY year, quarter
),
-- select * from quarterly_revenue

yoy_growth AS (
  SELECT
    curr.year,
    curr.quarter,
    curr.total_revenue,
    prev.total_revenue AS prev_year_revenue,
    ROUND(
      (((curr.total_revenue - prev.total_revenue) / NULLIF(prev.total_revenue, 0)) * 100)::numeric,
      2
    ) AS yoy_growth_rate
  FROM quarterly_revenue curr
  LEFT JOIN quarterly_revenue prev
    ON curr.quarter = prev.quarter
   AND curr.year = prev.year + 1
)
SELECT *
FROM yoy_growth
ORDER BY yoy_growth_rate DESC
LIMIT 5;