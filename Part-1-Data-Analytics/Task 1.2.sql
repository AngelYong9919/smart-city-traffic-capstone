--Task 1.2 Annual Traffic record
SELECT 
    strftime('%Y', date_time) AS "Year",
	COUNT(DISTINCT strftime('%m', date_time)) AS "Total Months Recorded",
	COUNT(*) AS "Total Hours Recorded",
    SUM(traffic_volume) AS "Annual Traffic Volume"

FROM(
SELECT DISTINCT date_time, traffic_volume
FROM Metro_Interstate_Traffic_Volume)
WHERE "Year" BETWEEN '2012' AND '2017'
GROUP BY "Year"
ORDER BY "Year";

-- Observations for Task 1.2
/*
•	Identify years with increases or decreases. 
The annual recorded traffic volume increased significantly from
approximately 6.79 million vehicles in 2012 to 24.14 million
vehicles in 2013.
This was followed by two consecutive years of decline, with
recorded traffic volume decreasing to 14.72 million vehicles
in 2014 and 11.71 million vehicles in 2015.
In 2016, the recorded traffic volume rebounded significantly
to 25.03 million vehicles and continued its upward trend in
2017, reaching a peak of 29.42 million vehicles.

•	Calculate the change between years where appropriate. 
Considering that both 2016 and 2017 contain traffic records
across all 12 months, these two consecutive years were selected
for further comparison.

The recorded annual traffic volume increased from approximately
25.03 million vehicles in 2016 to 29.42 million vehicles in 2017,
representing an increase of approximately 4.39 million vehicles
or 17.53%.

•	Explain at least two meaningful observations about traffic volume trends
a) Observation 1 – Incomplete data affects annual traffic trends
The drastic changes in annual traffic volume are contributed by the incomplete data coverage. 
Nine consecutive months of data are missing between September 2014 and May 2015.
The incomplete dataset are observed as such that only 3 months of records in 2012, 
8 months in 2014 and 7 months in 2015.


b) Observation 2 – Increased traffic volume and improved data coverage in 2017
The total recorded traffic volume increased by 17.53%, from 25.03 million vehicles in 2016 to 29.42 million vehicles in 2017.
Besides, the number of recorded hours has an increasing percentage of 11.16%, 
from 7,838 hours in 2016 to 8,713 hours in 2017. This indicates that improved data coverage contributed significantly 
to the increase in annual traffic volume.

*/


