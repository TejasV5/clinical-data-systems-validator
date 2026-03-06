# Clinical Data Systems & Management (DS&M) - eDC Quality Dashboard

**Live Dashboard:** [Looker Studio Report](https://lookerstudio.google.com/reporting/9e3af210-ca39-4383-a56e-cd93efb036df)
**Dataset:** MIMIC-IV Clinical Database Demo 2.2

## Objective
Technical development, validation, and reporting of an electronic Data Capture (eDC) system. Focuses on data integrity, automated validation, and operational reporting for clinical trial environments.

## Technical Stack
* **Cloud Infrastructure:** Google Cloud Platform (GCS, BigQuery)
* **Transformation & Edit Checks:** Standard SQL
* **Automation:** Python (`google-cloud-bigquery`)
* **Visualization:** Looker Studio

## Core Functionalities
1. **Data Cleaning & Validation:** Programmed automated edit checks to flag protocol deviations (e.g., Age > 80) and clinical outliers (e.g., Extended LOS).
2. **Automated Pipeline:** Python-based ETL for CSV extraction and BigQuery staging.
3. **Clinical Reporting:** High-fidelity visualization of enrollment trends, unit-specific outcomes, and data error distributions.

## Dashboard Preview
![Dashboard Preview](assets/dashboard_preview.png)
