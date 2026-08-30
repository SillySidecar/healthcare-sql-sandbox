-- Populate Patients (Simulating a regional distribution near Morehead and West Liberty)
INSERT INTO stc_patients (mrn, first_name, last_name, dob, zip_code) VALUES
('MRN-9021-01', 'James', 'Combs', '1965-04-12', '40351'),
('MRN-4481-02', 'Sarah', 'Ratliff', '1988-11-23', '41472'),
('MRN-3301-03', 'Bobby', 'Pennington', '1952-07-02', '40351'),
('MRN-7712-04', 'Emily', 'Adkins', '1995-01-15', '41472');

-- Populate Clinical Encounters (Tracking distinct visit events in the Epic EHR)
INSERT INTO stc_clinical_encounters (patient_id, epic_csn, encounter_type, admit_dt, discharge_dt, primary_dx_code, attending_provider) VALUES
(1, 'CSN-2026-9901', 'Inpatient', '2026-08-01 08:00:00', '2026-08-25 14:00:00', 'I50.9', 'Dr. Arnett'),
(2, 'CSN-2026-9902', 'Emergency', '2026-08-28 22:15:00', '2026-08-29 03:30:00', 'R07.9', 'Dr. Morgan'),
(3, 'CSN-2026-9903', 'Inpatient', '2026-08-10 11:00:00', NULL, 'J44.1', 'Dr. Arnett'),
(4, 'CSN-2026-9904', 'Outpatient', '2026-08-15 09:00:00', '2026-08-15 11:30:00', 'Z00.00', 'Dr. Vance');

-- Populate Billing & ERP Connections (Simulating general ledger rows pushed to Workday)
INSERT INTO stc_billing_ledger (encounter_id, charge_amount, bill_state, workday_journal_id) VALUES
(1, 84500.00, 'Workday_Synced', 'WD-GL-2026-0081'),
(2, 1250.00, 'Paid', NULL),
(4, 320.00, 'Unbilled', NULL);
