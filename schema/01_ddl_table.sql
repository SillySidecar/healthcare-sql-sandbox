-- Create custom types to mirror Epic/Workday master data fields
CREATE TYPE encounter_class AS ENUM ('Inpatient', 'Outpatient', 'Emergency', 'Observation');
CREATE TYPE billing_status AS ENUM ('Unbilled', 'Pending_Ins', 'Paid', 'Denied', 'Workday_Synced');

-- Patient Demographics Table (Epic Core)
CREATE TABLE stc_patients (
    patient_id SERIAL PRIMARY KEY,
    mrn VARCHAR(12) UNIQUE NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    dob DATE NOT NULL,
    zip_code VARCHAR(10) NOT NULL
);

-- Clinical Encounters Table (Epic Care-Tracking)
CREATE TABLE stc_clinical_encounters (
    encounter_id SERIAL PRIMARY KEY,
    patient_id INT REFERENCES stc_patients(patient_id) ON DELETE RESTRICT,
    epic_csn VARCHAR(14) UNIQUE NOT NULL,
    encounter_type encounter_class NOT NULL,
    admit_dt TIMESTAMP NOT NULL,
    discharge_dt TIMESTAMP,
    primary_dx_code VARCHAR(10),
    attending_provider VARCHAR(100) NOT NULL
);

-- Billing & General Ledger Table (Epic-Workday Bridge)
CREATE TABLE stc_billing_ledger (
    tx_id SERIAL PRIMARY KEY,
    encounter_id INT REFERENCES stc_clinical_encounters(encounter_id) ON DELETE RESTRICT,
    charge_amount NUMERIC(10, 2) NOT NULL CHECK (charge_amount >= 0),
    bill_state billing_status DEFAULT 'Unbilled',
    workday_journal_id VARCHAR(20) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
