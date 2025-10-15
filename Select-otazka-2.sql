/*
 * Select pro otázku dvě
 */

-- select pro zjištění názvů kategorií
SELECT *
FROM t_katerina_trnkova_project_sql_primary_final tktpspf
WHERE category_name LIKE '%léko%' OR 
	category_name LIKE '%hléb%';
	

SELECT
    year,
    category_name,
    ROUND(AVG(average_wage)::numeric, 2) AS avg_wage,
    ROUND(AVG(price_value)::numeric, 2) AS avg_price,
    ROUND((AVG(average_wage) / AVG(price_value))::numeric, 2) AS amount_can_buy
FROM t_katerina_trnkova_project_SQL_primary_final
WHERE category_name IN ('Chléb konzumní kmínový', 'Mléko polotučné pasterované')
    AND year IN (2006, 2018)
GROUP BY year, category_name
ORDER BY category_name, year;