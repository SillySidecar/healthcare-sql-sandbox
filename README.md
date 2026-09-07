# Healthcare Systems Integration Analytics Sandbox (Epic EHR & Workday ERP)

This repository contains a PostgreSQL analytics sandbox designed to simulate cross-system data reconciliation between an **Epic EHR** (clinical operations) and a **Workday ERP** (financial ledger) environment, modeled after regional health networks like UK St. Claire.

## Project Architecture
* `/schema/01_ddl_tables.sql`: Database table structures utilizing explicit primary/foreign keys and custom ENUM validation types to preserve data integrity.
* `/data/02_dml_mock_data.sql`: Regional dataset tracking mock patient profiles, clinical timestamps, and corresponding general ledger accounts.

## Operational Audits Delivered

### 1. Clinical Outlier Tracking (`/queries/03_clinical_outliers.sql`)
* **Operational Goal:** Identifies high-cost resource utilization for Case Management reviews.
* **Technical Execution:** Implements explicit date subtraction math (`discharge_dt::DATE - admit_dt::DATE`) to filter completed inpatient stays exceeding a strict 7-day alert threshold.

### 2. Revenue Leakage Prevention (`/queries/04_financial_leakage.sql`)
* **Operational Goal:** Exposes missing or delayed financial charges post-discharge to protect hospital revenue streams.
* **Technical Execution:** Utilizes a strategic `LEFT JOIN` and grouped parentheses logic (`WHERE b.bill_state != 'Paid' OR b.bill_state IS NULL`) to ensure missing financial folders are not skipped by standard math operators.

### 3. Insurance Denial Recovery Audit (`/queries/05_insurance_denials.sql`)
* **Operational Goal:** Equips billing auditors with a high-priority worklist of rejected claims to fast-track financial appeals.
* **Technical Execution:** Deploys an optimized `INNER JOIN` data bridge, cross-referencing completed outpatient clinical events against active `'Denied'` financial ledger states using explicit table aliasing.

### 4. Multi-Table Encounter Mapping (/queries/06_encounter_join_layer.sql)
* **Operational Goal:** Multi-table relational mapping architecture that pairs patient encounters with attending staff.
* **Technical Execution:** Uses robust `LEFT JOIN` layers to prevent undocumented emergency admissions with missing provider IDs from being dropped from hospital operational reports.

### 5. Automated System Performance Watchdog (/scripts/07_long_query_alert.py)
- **Operational Goal:** Automates background database monitoring to protect system uptime and identify unoptimized queries before they lock critical healthcare tables.
- **Technical Execution:** Establishes a stateful database driver connection to poll the active system view (`pg_stat_activity`). Isolates stuck queries using time-subtraction logic (`> INTERVAL '5 seconds'`) and filters out idle sockets, while utilizing explicit backend process filtering (`pid <> pg_backend_pid()`) to eliminate self-alerting loops.

### 6. HL7 Interface Input Stream Validator (/scripts/08_hl7_filter.py)
- **Operational Goal:** Validates incoming clinical message streams to ensure vital demographic and operational data elements are present before ingestion into the data layer.
- **Technical Execution:** Captures raw transmission strings and isolates Patient Visit (`PV1`) lines using exact index pattern matching. Splits the text stream across the standard pipe (`|`) delimiter and runs an explicit list-length validation check against a strict 45-field baseline threshold to guarantee downstream tracking of `PV1-44` (Admit Time) and `PV1-45` (Discharge Time).

## Prerequisites & Installation
To run this sandbox locally, you need:
1. **PostgreSQL** (v12+ recommended) installed and running.
2. **Python 3.x** installed.
3. The PostgreSQL database driver for Python:
   ```bash
   pip install psycopg2
   ```

## How to Execute the Scripts

### Run the Performance Watchdog
```bash
python scripts/07_long_query_alert.py
```

### Run the HL7 Stream Filter
```bash
python scripts/08_hl7_filter.py
```
