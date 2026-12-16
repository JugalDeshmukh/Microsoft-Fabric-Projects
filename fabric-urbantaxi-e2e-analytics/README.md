# Urban Taxi End-to-End Analytics in Microsoft Fabric

An end-to-end **Data Engineering and Business Intelligence** solution built on **Microsoft Fabric** using a **Medallion Architecture** (Landing Lakehouse → Staging Warehouse → Presentation Warehouse → Semantic Model → Power BI Report) to ingest, validate, transform, and visualize monthly urban taxi trip records.

---

## Dataset Download
- **Source Data (Parquet Trip Files & Zone Lookup CSV):** [Download Urban Taxi Dataset from Google Drive](https://drive.google.com/drive/folders/1NVGa9DcZCVUCs6AOPZi91tMq1mz-Qocd?usp=drive_link)
- **Files Included:** Monthly trip records (`yellow_tripdata_YYYY-MM.parquet`) and taxi zone reference table (`taxi_zone_lookup.csv`).

---

## Architecture Overview

```text
[OneLake Landing Zone] ──(Copy Activity)──▶ [Staging Warehouse (stg)] ──(Dataflow Gen2 / T-SQL SP)──▶ [Presentation Warehouse (dbo)] ──(Semantic Model)──▶ [Power BI Executive Report]
   Parquet & CSV Files                        Outlier Removal & Audit Logs                            Star-Ready Curated Table                        KPI Measures & Slicers
```
## Architecture Diagram

![System Architecture](./architecture-diagram.jpg)

---

## Key Layers

- **Landing Layer (`ProjectLakehouse`):** Stores raw monthly trip Parquet files (`urbantaxi_yellow/`) and zone lookup reference data (`urbantaxi_lookup_zones/taxi_zone_lookup.csv`) in OneLake.
- **Staging Layer (`ProjectWarehouse` — `stg` & `metadata` schemas):**
  - Dynamically ingests monthly files using pipeline variables (`@concat('yellow_tripdata_', variables('v_date'), '.parquet')`).
  - Cleanses out-of-range pickup timestamps automatically via parameterized stored procedure `stg.data_cleaning_stg`.
  - Logs pipeline run IDs, row counts, and max processed dates into `metadata.processing_log`.
- **Presentation Layer (`ProjectWarehouse` — `dbo` schema):**
  - Enriches trip records by mapping vendor codes, payment types, and pickup/dropoff borough & zone names (`dbo.urbantaxi_yellow`).
  - Supports both low-code **Dataflow Gen2** (`df_pres_processing_urbantaxi`) and a high-performance **T-SQL Stored Procedure** (`dbo.process_presentation`) optimization path.
- **Orchestration (`pl_orchestrate_urbantaxi`):** Automates incremental monthly ingestion, staging validation, presentation transformation, and semantic model refresh in a single end-to-end run.
- **Semantic Model & Reporting (`urbantaxi_model` & `Urban Taxi Report`):** Delivers interactive KPI tracking (Total Revenue, Number of Trips, Total Passengers), Daily Revenue by Payment Method, and Borough-level route analysis.

---

## Tech Stack

- **Platform:** Microsoft Fabric (OneLake, Lakehouse, Data Warehouse)
- **Ingestion & Orchestration:** Fabric Data Factory Pipelines (Copy Data, Script, Set Variable, Stored Procedure, Invoke Pipeline, Semantic Model Refresh)
- **Transformation:** Power Query Online (Dataflows Gen2) & T-SQL Stored Procedures
- **BI & Modeling:** Power BI Semantic Model, DAX, Interactive Reporting

---

## Repository Structure

```text
├── docs/          # Full step-by-step technical implementation guide (Urban_Taxi_Project_Guide.pdf) and architecture diagram
├── sql/           # T-SQL DDL/DML scripts for staging cleanup, metadata audit logging, and presentation layer stored procedures
├── screenshots/   # End-to-end execution proofs covering pipelines, Dataflows Gen2, semantic model, and the final Power BI dashboard
└── README.md      # Project documentation
```

---

## Performance Optimizations Implemented

- **Metadata-Driven Incremental Loading:** Queries `metadata.processing_log` at runtime to automatically determine and ingest the next chronological month without manual parameter edits.
- **T-SQL Set-Based Presentation Load:** Replaced row-by-row Dataflow Gen2 transformations with the `dbo.process_presentation` stored procedure for faster warehouse-to-warehouse processing.
- **Automated Semantic Model Refresh:** Chained a semantic model refresh activity at the end of `pl_orchestrate_urbantaxi` so Power BI reports reflect newly ingested monthly data immediately.

## Project Screenshots

Link : https://github.com/JugalDeshmukh/Microsoft-Fabric-Projects/tree/4011908b798481034b513c9e5a44b869ba3d3df6/fabric-urbantaxi-e2e-analytics/screenshots

## Author

**Jugal Deshmukh**

Data & AI Professional \| Microsoft Fabric \| Power BI \| Python \| SQL
\| Generative AI
