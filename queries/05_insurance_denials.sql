SELECT e.epic_csn, b.charge_amount, b.bill_state
FROM stc_clinical_encounters e
JOIN stc_billing_ledger b 
ON e.encounter_id = b.encounter_id
WHERE e.encounter_type = 'Outpatient'
AND e.discharge_dt IS NOT NULL
AND b.bill_state = 'Denied'
