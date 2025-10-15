/*
 * Select pro otázku pět
 */

SELECT
    year,
    ROUND(AVG(gdp)::numeric, 2) AS avg_gdp,
    ROUND(AVG(average_wage)::numeric, 2) AS avg_wage,
    ROUND(AVG(price_value)::numeric, 2) AS avg_price
FROM t_katerina_trnkova_project_sql_secondary_final
GROUP BY year
ORDER BY year;