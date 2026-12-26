/*Task 1.1 Load the Dataset*/
SELECT 
count(*) as "Total Records"
FROM Metro_Interstate_Traffic_Volume;


SELECT 
COUNT(DISTINCT date_time) AS Unique_Timestamps
FROM Metro_Interstate_Traffic_Volume;


/*Observations : 
1. The dataset contains 48,204 records.
2. There are 40,575 unique hourly timestamps. 
3. There are 7,629 additional records sharing timestamps.*/