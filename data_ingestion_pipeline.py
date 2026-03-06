"""
Automated Clinical Data Ingestion Pipeline
Author: Clinical Data Analyst
Purpose: Automate the acquisition of vendor data into BigQuery.
"""

from google.cloud import bigquery
import os

def execute_pipeline():
    # Initialize BigQuery Client
    client = bigquery.Client()
    dataset_ref = 'mimic_iv_demo'
    
    # Define source vendor files
    source_files = ['patients.csv', 'admissions.csv', 'transfers.csv']
    
    for file in source_files:
        table_name = file.split('.')[0]
        table_ref = f"{client.project}.{dataset_ref}.{table_name}"
        
        # Configure the load job
        job_config = bigquery.LoadJobConfig(
            source_format=bigquery.SourceFormat.CSV,
            skip_leading_rows=1,
            autodetect=True,
            write_disposition=bigquery.WriteDisposition.WRITE_TRUNCATE
        )
        
        # Source URI in Cloud Storage
        storage_uri = f"gs://clinical_raw_data_storage/{file}"
        
        print(f"Starting ingestion for {table_name}...")
        
        try:
            load_job = client.load_table_from_uri(storage_uri, table_ref, job_config=job_config)
            load_job.result() # Wait for the job to complete
            print(f"Successfully loaded {table_name} to BigQuery.")
        except Exception as e:
            print(f"Error loading {table_name}: {e}")

if __name__ == "__main__":
    execute_pipeline()