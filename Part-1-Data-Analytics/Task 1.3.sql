SELECT DISTINCT
  strftime('%Y', date_time) AS "Year",
  date_time as "Timestamps",
  holiday as Holiday,
  temp as "Temperature(K)",
  round(temp-273.15,2) as "Temperature(°C)" ,
  traffic_volume as "Traffic Volume"


FROM Metro_Interstate_Traffic_Volume
WHERE date_time between '2015' and '2018' 
AND holiday IN ('New Years Day', 'Labor Day')
ORDER BY "Year";

/*Justifications: 
On New Year's Day, the temperature increased from -7°C in
2016 to -2°C in 2017, while the recorded traffic volume
decreased from 1513 to 798 vehicles. New Year's Day in 2015 is missing in 
data sheet.

Despite the increase in temperature, traffic volume declined.
This suggests that higher temperatures do not necessarily
correspond to higher traffic volumes.

Similarly, no substantial differences in temperature or
traffic volume were observed across the Labor Day records in both 2016 and 2017.
In 2015, Labour day recorded traffic volume of 973 with temperature at 21.87°C.
*/