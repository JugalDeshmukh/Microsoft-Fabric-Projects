# End-to-End Pharmaceutical Commercial & Sales Analytics (Microsoft Fabric)

A scalable, production-grade Medallion Architecture implementation built on **Microsoft Fabric** to ingest, transform, validate, and report on enterprise-scale pharmaceutical sales, dispensing transactions, and commercial revenue.

---

## 🏗️ Architecture Overview

The platform uses a medallion data movement strategy within Microsoft Fabric:

1. **Landing Zone (OneLake / Lakehouse)**: Ingestion point for raw monthly prescription Parquet batches and dimensional CSV lookup files.
2. **Staging Layer (Warehouse - `stg`)**: Initial ingestion layer where raw data lands before undergoing stored-procedure-driven outlier detection, data hygiene checks, and audit logging.
3. **Presentation Layer (Warehouse - `dbo`)**: Star/Snowflake-aligned fact table enriched with product classifications, therapeutic areas, distributor profiles, and normalized payer channels.
4. **Semantic Model & Reporting (Direct Lake)**: Direct Lake mode Power BI semantic model featuring dynamic DAX KPIs for executive and commercial portfolio tracking.

---

## Architecture Diagram

![System Architecture](./architecture_diagram.jpg)

## Project Objectives
- **Automate Monthly Pharmaceutical Ingestion**: Build parameterized Fabric Data Factory pipelines (`pl_stg_lookup` and `pl_stg_processing_pharma_data`) to dynamically ingest monthly Parquet prescription files (`pharma_sales_YYYY-MM.parquet`) and product lookup CSVs into OneLake and Warehouse staging layers.
- **Enforce Automated Data Hygiene & Audit Governance**: Eliminate out-of-range dispensing timestamps via parameterized T-SQL stored procedures (`stg.data_cleaning_pharma`) and record run IDs, processed row counts, and high-water marks in `metadata.processing_log`.
- **Standardize Commercial & Payer Dimensions**: Enrich raw dispensing events in the presentation layer (`dbo.pharma_sales_data`) by mapping distributor IDs (`Manufacturer Direct`, `McKesson`, `AmerisourceBergen`, `Cardinal Health`, `Specialty Direct`), payer channels (`Commercial Insurance`, `Medicare Part D`, `Medicaid`, `Out-of-Pocket / Cash`, `Government / VA`), and therapeutic classifications.
- **Deliver Low-Latency Executive Reporting**: Enable near-real-time commercial analytics through a **Direct Lake** semantic model (`pharma_sales_model`) and interactive Power BI dashboard tracking net revenue, prescription volume (TRx), units dispensed, and average revenue per script[cite: 20, 21].

## GitHub Structure
```text
Pharma Sales Intelligence E2E Fabric Project/
├── Data/                                               # Raw synthetic pharmaceutical sales Parquet files & product lookup CSV
├── SQL/                                                # T-SQL DDL/DML scripts for staging cleanup, metadata logging & presentation layer
├── Screenshots/                                        # Pipeline runs, Warehouse schemas, semantic model & Power BI dashboard visuals
├── Microsoft_Fabric_Pharma_E2E_Project_Guide.pdf       # Step-by-step architecture & technical implementation guide
├── architecture_diagram.jpg                            # End-to-end Medallion architecture diagram
├── data_dictionary_pharma_sales.pdf                    # Schema definitions, field descriptions & business rules
├── readme.md                                           # Project documentation
└── requirements.txt.txt                                # Environment setup & data generation dependencies
```

## Setup
1. **Workspace & Landing Lakehouse Configuration**:
   - Create a Fabric workspace named `Pharma_E2E_Analytics_Workspace` and provision a Lakehouse named `ProjectLakehouse`.
   - Under `Files/`, create two directories: `pharma_sales_records/` (upload monthly `pharma_sales_YYYY-MM.parquet` files) and `pharma_lookups/` (upload `pharma_product_lookup.csv`).
2. **Warehouse Schemas, Tables & Stored Procedures**:
   - Create `ProjectWarehouse` with `stg`, `metadata`, and `dbo` schemas.
   - Execute the T-SQL scripts to create `metadata.processing_log`, `dbo.pharma_sales_data`, and the three stored procedures: `stg.data_cleaning_pharma`, `metadata.insert_staging_metadata`, and `dbo.process_presentation_pharma`.
3. **Data Pipelines & Incremental Orchestration**:
   - Import or configure `pl_stg_lookup` to load `pharma_product_lookup.csv` into `stg.pharma_product_lookup`.
   - Configure `pl_stg_processing_pharma_data` using the dynamic file expression `@concat('pharma_sales_', variables('v_date'), '.parquet')` and pre-copy cleanup `DELETE FROM stg.pharma_sales_data;`, followed by the outlier-removal and metadata-logging stored procedures.
   - Connect the presentation load (`dbo.process_presentation_pharma` or Dataflow Gen2) and chain a semantic model refresh at the end of the master orchestration pipeline.
4. **Direct Lake Semantic Model & Power BI Report**:
   - Configure `pharma_sales_model` in **Direct Lake** mode pointing to `dbo.pharma_sales_data`.
   - Add the core DAX measures (`Total Prescriptions`, `Total Net Revenue`, `Total Units Dispensed`, `Avg Revenue per Rx`) and bind them to the executive dashboard visuals and slicers
     
## Skills Demonstrated

- **Microsoft Fabric Architecture**: End-to-end Medallion Architecture design across OneLake, Lakehouse, Data Warehouse, and Direct Lake semantic models.
- **Data Ingestion & Orchestration**: Parameterized Fabric Data Factory pipelines, dynamic file expressions, pre-copy scripts, lookup activities, and automated semantic model refreshes.
- **T-SQL Data Engineering**: Stored procedure development for automated date-range outlier filtering, dimensional enrichment (`CASE` mappings & `LEFT JOIN` lookups), metadata audit logging, and set-based presentation loads.
- **BI Modeling & DAX**: Direct Lake semantic modeling, KPI measure creation (`COUNTROWS`, `SUM`, `DIVIDE`), and interactive executive dashboard design with multi-level drill-downs (`Therapeutic Area → Drug Name → Market Segment`)

## Project Outcome
- **Zero-Touch Incremental Processing**: Automated chronological monthly ingestion driven by `metadata.processing_log` watermarks, eliminating manual pipeline parameter updates across 300K+ monthly prescription records.
- **High-Throughput Warehouse Transformations**: Replaced row-by-row transformations with set-based T-SQL stored procedure execution (`dbo.process_presentation_pharma`), significantly accelerating staging-to-presentation load performance.
- **Actionable Commercial & Payer Visibility**: Delivered an interactive executive Power BI report with dynamic slicers (`Dispense Date`, `Therapeutic Area`, `Vendor`, `Payment Method`), revenue share breakdowns, daily payer channel trends, and hierarchical product performance drill-downs.

## Project Screenshots

Link : https://github.com/JugalDeshmukh/Microsoft-Fabric-Projects/tree/03ccd2d9ffbf538be6fed54125f96c1926a9dc1c/Pharma%20Sales%20Intelligence%20E2E%20Fabric%20Project/Screenshots

## Author

**Jugal Deshmukh**

Data & AI Professional \| Microsoft Fabric \| Power BI \| Python \| SQL
\| Generative AI
