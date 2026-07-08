-- los and case_type based on severity 

select round(avg(los),2) as avg_los, severity from healthcareoperations group by severity order by severity desc;

-- insights
-- The average LOS remained close to 2 days across all severity levels
-- suggesting patient stay duration does not vary substantially with severity in this dataset.

-- ******************************************************************************************************************************************

select severity, case_type, COUNT(*) AS total_cases, round(avg(los),2) as avg_los from healthcareoperations group by case_type, severity order by severity desc;

-- insights
-- outpatients are not staying at all, even after having highest severity.
-- inpatients having highest severity have highest avg LOS.


