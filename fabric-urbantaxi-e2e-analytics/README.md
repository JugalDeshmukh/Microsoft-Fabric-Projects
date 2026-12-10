# Urban Taxi End-to-End Analytics in Microsoft Fabric

An end-to-end **Data Engineering and Business Intelligence** solution built on **Microsoft Fabric** using a **Medallion Architecture** (Landing Lakehouse → Staging Warehouse → Presentation Warehouse → Semantic Model → Power BI Report) to ingest, validate, transform, and visualize monthly urban taxi trip records.

---

## Dataset Download
* **Source Data (Parquet Trip Files & Zone Lookup CSV):** [Download Urban Taxi Dataset from Google Drive](https://drive.google.com/drive/folders/1NVGa9DcZCVUCs6AOPZi91tMq1mz-Qocd?usp=drive_link)
* **Files Included:** Monthly trip records (`yellow_tripdata_YYYY-MM.parquet`) and taxi zone reference table (`taxi_zone_lookup.csv`).

---

## Architecture Overview

```text
[OneLake Landing Zone] ──(Copy Activity)──▶ [Staging Warehouse (stg)] ──(Dataflow Gen2 / T-SQL SP)──▶ [Presentation Warehouse (dbo)] ──(Semantic Model)──▶ [Power BI Executive Report]
   Parquet & CSV Files                        Outlier Removal & Audit Logs                            Star-Ready Curated Table                        KPI Measures & Slicers
