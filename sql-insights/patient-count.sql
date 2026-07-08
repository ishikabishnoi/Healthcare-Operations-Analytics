-- no. of patients /day?

select date, count(*) as total_patients from healthcareoperations group by date order by total_patients desc;

-- insights
-- The highest patient volume was recorded on 2025-02-01 with 56 registrations.
-- The lowest patient volume was recorded on 2025-11-01 with 30 registrations.
-- On average, approximately 42 patients were registered per day.

SELECT AVG(daily_patients) AS avg_daily_patients FROM 
(SELECT date, COUNT(*) AS daily_patients FROM healthcareoperations GROUP BY date
) AS daily_counts;