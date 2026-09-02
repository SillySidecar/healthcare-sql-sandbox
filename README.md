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
