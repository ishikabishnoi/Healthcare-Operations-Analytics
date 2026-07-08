select count(case_no) from healthcareoperations;

-- *****************************************************************************************

SELECT
    case_no,
    COUNT(*) AS occurrences
FROM healthcareoperations
GROUP BY case_no
HAVING COUNT(*) > 1;

-- *****************************************************************************************

select * from healthcareoperations where case_no in (123517868, 123919014);

-- *****************************************************************************************

SELECT
    nationality,
    COUNT(*) AS occurrences
FROM healthcareoperations
GROUP BY nationality
HAVING COUNT(*) > 1 order by occurrences desc;

-- *****************************************************************************************

select count(*) FROM healthcareoperations where surgical_mix = 'Medical'





