/*
 * Vytvoření druhé tabulky 
 */

SELECT e.country ,
	   e.gdp,
	   e."year"
FROM economies e
WHERE e.country ='Czech Republic';

--vybrany roky pro porovnání od r 2014 do r 2017

CREATE TABLE t_katerina_trnkova_project_SQL_secondary_final AS
SELECT
	e.country,
	e."year",
	e.gdp,
    t.price_value, 
    t.average_wage
FROM economies e 
LEFT JOIN t_katerina_trnkova_project_sql_primary_final t ON t."year" = e."year"
WHERE country = 'Czech Republic' AND e."year" BETWEEN 2014 AND 2017;