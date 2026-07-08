-- Within each severity level, how do different insurance payers compare in terms of CMI and average revenue?

select insurance_payer, count(distinct case_no) as total_cases, severity, round(avg(cmi_value),2) as avg_cmi, max(cmi_value) as max_cmi, round(avg(revenue),2) as avg_revenue
 from healthcareoperations group by insurance_payer, severity order by avg_cmi desc;

-- insights-
-- Self-Pay Corporate deal with patients having avg of 1.06 cmi-value, thats the highest, dealing with low amt of patients, 28.
-- Nextcare Insurance deal with patients having avg of 1.02 cmi-value, thats the lowest, dealing with 70 patients.
