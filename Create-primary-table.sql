/*
 * Vytvoření primární tabulky
 */

CREATE TABLE t_katerina_trnkova_project_SQL_primary_final AS
SELECT
    cpay.payroll_year AS year,
    cpib.code AS industry_branch_code,
    cpib.name AS industry_name,
    cpay.value AS average_wage,
    cpc.code AS category_code,
    cpc.name AS category_name,
    cp.value AS price_value
FROM czechia_payroll AS cpay
JOIN czechia_payroll_industry_branch AS cpib
    ON cpay.industry_branch_code = cpib.code
JOIN czechia_price AS cp
    ON date_part('year', cp.date_from) = cpay.payroll_year
JOIN czechia_price_category AS cpc
    ON cp.category_code = cpc.code
WHERE cpay.value_type_code = 5958
    AND cp.region_code IS NULL;