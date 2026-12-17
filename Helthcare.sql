SELECT * FROM california_hospitals.healthcare_cleaned_dataset_2_and_3;
use california_hospitals;
USE california_hospitals;

SELECT 
    `Year`, 
    `Quarter`, 
    SUM(`GRIP_TOT` + `GROP_TOT`) AS total_gross_patient_revenue
FROM 
    healthcare_cleaned_dataset_2_and_3
GROUP BY 
    `Year`, `Quarter`
ORDER BY 
    `Year`, `Quarter`;
    /* Total Net Patient Revenue */
    SELECT 
    `Year`, 
    `Quarter`, 
    SUM(`NET_TOT`) AS net_patient_revenue
FROM 
    healthcare_cleaned_dataset_2_and_3
GROUP BY 
    `Year`, `Quarter`
ORDER BY 
    `Year`, `Quarter`;
  SELECT COUNT(DISTINCT `FAC_NAME`) AS total_hospitals
FROM healthcare_cleaned_dataset_2_and_3;
SELECT 
    `Year`,
    `Quarter`,
    SUM(`DIS_TOT`) AS total_discharges
FROM 
    healthcare_cleaned_dataset_2_and_3
GROUP BY 
    `Year`, `Quarter`
ORDER BY 
    `Year`, `Quarter`;