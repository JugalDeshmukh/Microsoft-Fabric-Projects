
select count(*) from stg.urbantaxi_yellow;

SELECT MAX(tpep_pickup_datetime), MIN(tpep_pickup_datetime) from stg.urbantaxi_yellow

delete from stg.urbantaxi_yellow where tpep_pickup_datetime < '2025-01-01' or tpep_pickup_datetime > '2025-02-01';

DROP PROCEDURE IF EXISTS stg.data_cleaning_stg;

-- stored procedure // to clean the outlier data
create procedure stg.data_cleaning_stg 
@end_date datetime2, 
@start_date datetime2 
as delete from stg.urbantaxi_yellow where tpep_pickup_datetime < @start_date 
or tpep_pickup_datetime > @end_date;

create schema metadata; 
GO create table metadata.processing_log 
( 
pipeline_run_id varchar(255), 
table_processed varchar(255), 
rows_processed INT, 
latest_processed_pickup datetime2(6),
processed_datetime datetime2(6) 
);

CREATE PROCEDURE metadata.insert_staging_metadata 
@pipeline_run_id VARCHAR(255), 
@table_name VARCHAR(255), 
@processed_date DATETIME2 
AS 
INSERT INTO metadata.processing_log (pipeline_run_id, table_processed, 
rows_processed, latest_processed_pickup, processed_datetime) 
SELECT 
@pipeline_run_id AS pipeline_id, 
@table_name AS table_processed, 
COUNT(*) AS rows_processed, 
MAX(tpep_pickup_datetime) AS latest_processed_pickup, 
@processed_date AS processed_datetime 
FROM stg.urbantaxi_yellow;

select * from metadata.processing_log

select top 1
latest_processed_pickup
from metadata.processing_log
where table_processed = 'stg.urbantaxi_yellow'
order by latest_processed_pickup desc;