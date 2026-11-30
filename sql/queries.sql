-- Blinkit Sales Dashboard
-- SQL version of the analysis in src/analysis.py
-- Scaffold generated from the Master Resume by the local Job Agent. Run it against your own copy of the dataset to reproduce the charts.

-- 1. Revenue and orders per outlet
SELECT outlet,
       SUM(quantity * price) AS revenue,
       COUNT(DISTINCT order_id) AS orders
FROM   orders
GROUP  BY outlet
ORDER  BY revenue DESC;

-- 2. Item performance per outlet (for the drill-through page)
SELECT outlet, item, category,
       SUM(quantity * price) AS revenue,
       SUM(quantity)          AS units
FROM   orders
GROUP  BY outlet, item, category
ORDER  BY outlet, revenue DESC;

-- 3. Hourly demand pattern
SELECT HOUR(order_date) AS hour_of_day,
       COUNT(DISTINCT order_id) AS orders
FROM   orders
GROUP  BY hour_of_day
ORDER  BY hour_of_day;
