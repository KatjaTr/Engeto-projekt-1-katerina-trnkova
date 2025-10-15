/*
 * Select pro otázku tři
 */

SELECT
    category_name,
    ROUND(AVG(CASE WHEN year = 2006 THEN price_value END)::numeric, 2) AS avg_price_2006,
    ROUND(AVG(CASE WHEN year = 2018 THEN price_value END)::numeric, 2) AS avg_price_2018,
    ROUND(
        ((AVG(CASE WHEN year = 2018 THEN price_value END) -
          AVG(CASE WHEN year = 2006 THEN price_value END)) /
          AVG(CASE WHEN year = 2006 THEN price_value END) * 100)::numeric, 2
    ) AS price_growth_percent
FROM t_katerina_trnkova_project_sql_primary_final 
GROUP BY category_name
ORDER BY price_growth_percent
LIMIT 1;