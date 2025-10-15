/*
 * Select pro otázku jedna
 */

SELECT
    industry_name,
    year,
    ROUND(AVG(average_wage), 2) AS avg_annual_wage
FROM t_katerina_trnkova_project_SQL_primary_final
WHERE YEAR IN (2006,2018)
GROUP BY industry_name, year
ORDER BY industry_name, year;