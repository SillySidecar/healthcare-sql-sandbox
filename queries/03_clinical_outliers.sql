SELECT epic_csn, encounter_type, (discharge_dt::DATE - admit_dt::DATE) AS length_of_stay_days
FROM stc_clinical_encounters
WHERE discharge_dt IS NOT NULL
AND encounter_type = 'Inpatient'
AND discharge_dt::DATE - admit_dt::DATE > 7
