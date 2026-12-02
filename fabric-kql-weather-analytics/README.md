# Real-Time Weather Event Analytics with KQL in Microsoft Fabric

An end-to-end **Kusto Query Language (KQL)** analytics project built inside **Microsoft Fabric Real-Time Intelligence (Eventhouse)** to analyze storm severity, agricultural crop loss, and casualty trends across 59,000+ weather event logs.

## Problem Statement
Raw telemetry and weather event logs contain tens of thousands of records across dozens of event categories, making it difficult for operations teams to quickly isolate high-severity storms and prioritize relief resources.

## KQL Pipeline & Approach
1. **Top Damage Drivers:** Filtered positive crop-damage logs (`where DamageCrops > 0`) and aggregated losses by `EventType` (`summarize`, `top 5`) to identify primary financial risk categories.
2. **Time-Series Casualty Analysis:** Created a calculated `TotalCasualties` metric using `extend` and bucketed events into 1-day intervals with `bin(StartTime, 1d)`.
3. **Reusable Query Encapsulation:** Built a parameterized Stored Function (`GetStormImpact`) so analysts can query any storm category dynamically without rewriting aggregation logic.
4. **Live Visualization:** Pinned the KQL summary directly to a Fabric Real-Time Dashboard (`Weather_Damage_Story`) as a bar chart.

## Key Findings
* **Thunderstorm Wind** and **Wildfire** account for the highest total crop damage across the dataset.
* Applying early filtering (`where` before `summarize`) keeps KQL query execution sub-second over 59K+ records.

## Future Improvements
* Configure **Data Activator (Reflex)** alerts on the dashboard to trigger instant notifications when crop damage or casualty counts cross threshold limits.
* Create a **Materialized View** for precomputed daily storm summaries to optimize continuous streaming ingestion.
