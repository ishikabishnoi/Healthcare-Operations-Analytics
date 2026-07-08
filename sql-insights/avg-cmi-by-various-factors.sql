-- which docs, doc type and speciality are handling high cmi patients?

select doctorname, count(distinct case_no) as total_cases, round(avg(cmi_value),2) as avg_cmi, max(cmi_value)
from healthcareoperations group by doctorname order by avg_cmi desc;

-- insights
-- Dr. Omar Khalid dealt with least number of patients having highest avg cmi.

-- *************************************************************************************************************************************************************
select doctor_type, count(distinct case_no) as total_cases, round(avg(cmi_value),2) as avg_cmi
 from healthcareoperations group by doctor_type order by avg_cmi desc;
 
 -- insights
 -- there's a much big gap in the number of patients handles by consultants (204) and GPs (58), yet their avg cmi is same, 1.04
 -- suggesting they managed patients of similar overall complexity despite the difference in workload.
 -- Specialist dealing with larger number of patients then consultants and GPs, have avg cmi less then both
 -- though the difference is not that big, its very similar, 1.04 and 1.03
 
 -- ****************************************************************************************************************************
select specialty, count(distinct case_no) as total_cases, round(avg(cmi_value),2) as avg_cmi 
from healthcareoperations group by specialty order by avg_cmi desc;

-- insights
-- Family Medicine specialty dealing with the least num of patients- 27, have highest avg cmi.

-- ****************************************************************************************************************************

