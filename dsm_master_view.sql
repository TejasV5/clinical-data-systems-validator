/*
  Clinical Data Master View
  Purpose: Transform raw vendor data and apply automated eDC edit checks.
*/

CREATE OR REPLACE VIEW `mimic_iv_demo.dsm_master_view` AS
SELECT 
    CAST(p.subject_id AS STRING) AS patient_id,
    UPPER(p.gender) AS gender,
    CAST(p.anchor_age AS INT64) AS age,
    a.admission_type,
    t.careunit AS department,
    a.admittime,
    a.dischtime,
    
    -- Clinical Data Validation Logic (Simulated Edit Checks)
    CASE 
        WHEN a.dischtime < a.admittime THEN 'CRITICAL: Negative LOS'
        WHEN CAST(p.anchor_age AS INT64) > 80 THEN 'PROTOCOL DEVIATION: Age Exceeds 80'
        WHEN TIMESTAMP_DIFF(a.dischtime, a.admittime, DAY) > 15 THEN 'QUERY: LOS Exceeds 15 Days'
        WHEN a.admission_type = 'DIRECT EMER.' THEN 'WARNING: Pending Vendor Source Data'
        ELSE 'CLEAN' 
    END AS validation_status,
    
    CURRENT_TIMESTAMP() AS record_processed_timestamp,
    'SOP-DM-VALIDATION-01' AS protocol_applied,
    ROUND(TIMESTAMP_DIFF(a.dischtime, a.admittime, HOUR) / 24.0, 2) AS length_of_stay_days,
    IF(a.hospital_expire_flag = 1, 'Deceased', 'Discharged') AS clinical_outcome,
    'CLINICAL_VENDOR_ALPHA' AS source_system_identifier

FROM `mimic_iv_demo.patients` p
JOIN `mimic_iv_demo.admissions` a ON p.subject_id = a.subject_id
LEFT JOIN `mimic_iv_demo.transfers` t ON a.hadm_id = t.hadm_id;