SELECT UPPER(p.patient_name), UPPER(d.provider_name)
FROM stc_patients p
LEFT JOIN visits v
ON p.patient_id = v.patient_id
LEFT JOIN provider_directory d
ON v.provider_id = d.provider_id
