-- Average revenue per company
SELECT company, AVG(revenue_usd_m) AS avg_revenue_m
FROM revenue
GROUP BY company
ORDER BY avg_revenue_m DESC;

-- YoY change using window function (SQLite supports window funcs in modern versions)
SELECT company, year, revenue_usd_m,
  revenue_usd_m - LAG(revenue_usd_m) OVER (PARTITION BY company ORDER BY year) AS yoy_change_m
FROM revenue
ORDER BY company, year;
