# Healthcare Systems Integration Sandbox (Epic EHR & Workday ERP)

This repository contains a PostgreSQL analytics sandbox designed to simulate cross-system data reconciliation for regional health networks like UK St. Claire. 

## Project Architecture
* `/schema/01_ddl_tables.sql`: Database table structures utilizing explicit primary/foreign keys and custom ENUM validation rules.
* `/data/02_dml_mock_data.sql`: Regional dataset tracking mock patient profiles and cross-system ledger accounts.

## Operational Audits Delivered
1. **Clinical Outlier Tracking (`/queries/03_clinical_outliers.sql`)**
   * Uses explicit date subtraction math to flag completed inpatient stays exceeding a 7-day threshold.
   * Cross-references accrued charge schemas to isolate high-cost resource utilization for Case Management reviews.

2. **Revenue Leakage Prevention (`/queries/04_financial_leakage.sql`)**
   * Implements a robust `LEFT JOIN` strategy to audit discharged encounters against lagging billing tables.
   * Utilizes explicit `IS NULL` filters to capture missing financial records before general ledger period close.
