CREATE TABLE dbo.urbantaxi_yellow 
( 
vendor varchar(50), 
tpep_pickup_datetime date, 
tpep_dropoff_datetime date, 
pu_borough varchar(100), 
pu_zone varchar(100), 
do_borough varchar(100), 
do_zone varchar(100), 
payment_method varchar(50),
passenger_count int, 
trip_distance FLOAT, 
total_amount FLOAT 
);

select count(*) from dbo.urbantaxi_yellow;

DROP PROCEDURE IF EXISTS metadata.insert_presentation_metadata;

CREATE PROCEDURE metadata.insert_presentation_metadata 
@pipeline_run_id VARCHAR(255), 
@table_name VARCHAR(255), 
@processed_date DATETIME2 
AS 
INSERT INTO metadata.processing_log (pipeline_run_id, table_processed, 
rows_processed, latest_processed_pickup, processed_datetime) 
SELECT @pipeline_run_id AS pipeline_id, 
@table_name AS table_processed, 
COUNT(*) AS rows_processed, 
MAX(tpep_pickup_datetime) AS latest_processed_pickup, 
@processed_date AS processed_datetime 
FROM dbo.urbantaxi_yellow;