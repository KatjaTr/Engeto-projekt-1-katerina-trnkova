/*
 * Select pro otázku čtyři 
 */

--nejdříve vytvoříme dočasnou tabulku s průměrnou cenou za rok 
WITH yearly_prices AS (
    SELECT
        year,
        ROUND(AVG(price_value)::numeric, 2) AS avg_price
    FROM t_katerina_trnkova_project_sql_primary_final
    GROUP BY year
),

-- vytvoření dočasné tabulky s průměrnou mzdou za rok
yearly_wage AS (
    SELECT
        year,
        ROUND(AVG(average_wage)::numeric, 2) AS avg_year_wage
    FROM t_katerina_trnkova_project_sql_primary_final
    GROUP BY year
),

-- spojení dočasných tabulek kde máme tedy za každý rok průměrnou cenu a průměrnou mzdu
year_price_wage AS (
	SELECT
	wage."year", price.avg_price, wage.avg_year_wage
	FROM yearly_prices price JOIN
	yearly_wage wage ON wage.year = price.year 
)

-- následně vytvoříme další dočasnou tabulku, která je spojení tabulky aktuálního a následujícího roku a zjistíme meziroční růst v procentech
SELECT
    ypw1.year AS year_from,
    ypw2.year AS year_to,
    ypw1.avg_price AS price_from,
    ypw2.avg_price AS price_to,
    ypw1.avg_year_wage AS wage_from,
    ypw2.avg_year_wage AS wage_to,
    ROUND((ypw2.avg_price - ypw1.avg_price) / ypw1.avg_price * 100, 2) AS growth_price_percent,
    ROUND((ypw2.avg_year_wage - ypw1.avg_year_wage) / ypw1.avg_year_wage * 100, 2) AS growth_wage_percent,
    -- Case pro odpověď jestli je nárůst vyší než minulý rok
    CASE
    	WHEN ((ypw2.avg_price - ypw1.avg_price) / ypw1.avg_price * 100) > 
    		 ((ypw2.avg_year_wage - ypw1.avg_year_wage) / ypw1.avg_year_wage * 100) + 10
			THEN 'ANO'
		ELSE 'NE'
    END AS price_grew_wage_ten_percent
FROM year_price_wage ypw1
JOIN year_price_wage ypw2
    ON ypw2.year = ypw1.year + 1;