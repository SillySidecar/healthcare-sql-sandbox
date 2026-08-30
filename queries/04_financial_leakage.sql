SELECT e.encounter_id, b.bill_state
FROM stc_clinical_encounters e
LEFT JOIN stc_billing_ledger b
ON e.encounter_id = b.encounter_id
WHERE (b.bill_state != 'Paid' 
OR b.bill_state IS NULL)
AND e.discharge_dt IS NOT NULL
