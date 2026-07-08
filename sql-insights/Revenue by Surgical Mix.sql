-- Revenue by Surgical Mix
select surgical_mix, count(*) as total_cases, sum(revenue) as total_revenue, round(avg(revenue),2) as avg_revenue
from healthcareoperations group by surgical_mix order by avg_revenue desc;

-- Insights
-- Medical cases generated the highest total revenue ($4.37M) across 300 patient cases.
-- Surgical cases generated slightly lower total revenue ($4.15M) despite handling only 200 patient cases.
-- Surgery recorded a substantially higher average revenue per case than Medical, indicating that surgical procedures are generally more revenue-intensive.