-- is los increasing also increasing the revenue?

select los, count(*) as total_cases, round(avg(revenue),2) as avg_revenue, round(avg(cmi_value),2) as avg_cmi from healthcareoperations group by los order by los desc;

-- insights
-- Average revenue per case does not show a consistent increase as LOS increases.
-- The highest LOS category recorded one of the lowest average revenues and average CMI values.
-- In this dataset, a longer hospital stay alone does not necessarily indicate a higher-value or more complex case.
