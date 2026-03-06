# Clinical Data Systems & Management (DS&M) | End-to-End eDC Validation Pipeline

**Live Interactive Dashboard:** [Looker Studio Report](https://lookerstudio.google.com/reporting/9e3af210-ca39-4383-a56e-cd93efb036df)  
**Data Source:** MIMIC-IV Clinical Database Demo 2.2 (De-identified)

## 📌 Executive Summary
This project demonstrates a production-ready clinical data pipeline designed to meet the rigorous standards of Clinical Data Systems & Management (DS&M). It automates the ingestion, cleaning, and validation of vendor-sourced clinical data, transforming raw electronic Data Capture (eDC) inputs into actionable, high-fidelity insights for clinical trial monitors and data managers.

[Image of a clinical data pipeline architecture showing raw CSV data from Cloud Storage, ingestion via Python, processing in BigQuery, and visualization in Looker Studio]

## 🏗️ System Architecture
1. **Data Acquisition:** Raw clinical datasets (Patients, Admissions, Transfers) staged in Google Cloud Storage.
2. **Automated ETL:** Python-based pipeline handles schema auto-detection and loads data into Google BigQuery.
3. **eDC Validation Logic:** Custom SQL Master View applies clinical edit checks and protocol deviation logic.
4. **Operational Intelligence:** Looker Studio provides a real-time interface for tracking enrollment, outcomes, and data quality metrics.

## 🛠️ Technical Implementation

### 1. Automated Ingestion (Python)
The script `python/data_ingestion_pipeline.py` automates the transfer from raw storage to the data warehouse.
* **Feature:** Uses `LoadJobConfig` for atomic loads, ensuring data integrity during ingestion.

### 2. Clinical Data Validation (SQL)
The `sql/dsm_master_view.sql` mimics eDC Edit Checks by flagging clinical outliers:
* **Protocol Deviations:** Flags patients exceeding age limits (>80).
* **Clinical Outliers:** Identifies Length of Stay (LOS) exceeding 15 days for medical review.
* **Logic Checks:** Validates temporal integrity (Discharge vs. Admission).
* **Audit Trail:** Records appended with processing timestamps and SOP-DM-01 validation protocols.

### 3. Reporting & Trend Analysis (Looker Studio)
* **Quality Zone:** "Discrepancy Log" for manual query management.
* **Clinical Zone:** Enrollment trends and hospital outcomes to monitor site performance.
* **Operational Zone:** System-health heartbeat via automated refresh timestamps.

## 📊 Key Data Observations
* **Temporal De-identification:** All dates are shifted into the 22nd century for HIPAA compliance; pipeline validates that LOS intervals remain mathematically accurate.
* **Handling Data Sparsity:** Identified NULL values in the demo dataset; implemented filtering and annotations to flag missing vendor data for after-action reviews.

## 🚀 How to Replicate
1. **Clone the Repo:** `git clone https://github.com/your-username/clinical-data-systems-validator.git`
2. **Configure GCP:** Set up a BigQuery dataset named `mimic_iv_demo`.
3. **Run Pipeline:** Execute `python python/data_ingestion_pipeline.py`.
4. **Deploy View:** Execute `sql/dsm_master_view.sql` in the BigQuery console.

---
## 📄 Compliance Statement
Project aligned with Standard Operating Procedures (SOPs) for Clinical Data Management focusing on Accuracy, Completeness, and Timeliness.
