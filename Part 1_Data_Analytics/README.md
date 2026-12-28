# Smart City Traffic Intelligence

## NUS AI, Machine Learning and Data Science Capstone

## 1. Project Overview

This project investigates traffic patterns and congestion
along Interstate 94 between Minneapolis and Saint Paul.

The project explores the relationship between traffic
volume, weather conditions, temperature, time and
public holidays.

### 2. Dataset Description

- Dataset: Metro Interstate Traffic Volume
- Period: October 2012 to September 2018
- Original records: 48,204
- Distinct hourly records: 40,575
- Congestion threshold: Traffic volume exceeding 5,500 vehicles per hour

The dataset includes traffic volume, temperature, rainfall,
snowfall, cloud coverage, weather conditions, holidays and
date-time information.

## 3. Repository Structure

| Folder | Description |
|---|---|
| part1_data_analytics | SQL, statistics Power BI |

## 4. Part 1 – Data Analytics

### Task 1 – SQL Analysis
Exploratory analysis of historical traffic volume,
annual traffic trends and public holidays.

### Task 2 – Statistical Analysis
Descriptive statistics and correlation analysis
between traffic volume and temperature.

### Task 3 – Probability Analysis
Basic and conditional probability analysis.

Congestion is defined as traffic volume exceeding
5,500 vehicles per hour.

### Task 4 – Data Visualisation
Interactive Power BI dashboard and analytical
insights report.

## 5. Tools and Technologies

- SQL
- Microsoft Excel
- Microsoft Power BI

## 6. Dataset

Metro Interstate Traffic Volume Dataset.

## 7. How to Review Part 1

1. Open the part1_data_analytics folder.
2. Review the SQL scripts.
3. Download the Excel workbooks to review calculations.
4. Open the PBIX file using Power BI Desktop.
5. Review the data analytics insights report.

## 8. Assumptions and Limitations

- The original dataset contained 48,204 records, comprising 40,575 distinct hourly timestamps.
A total of 7,629 repeated records were removed to prevent double-counting of hourly traffic volumes.
Where multiple weather conditions were recorded within the same timestamp,
the first recorded observation in the original dataset was retained to maintain a consistent
and reproducible selection method across Part 1.
As repeated timestamps contained identical traffic volumes,
this approach preserved the hourly traffic volume measurements.
- The weather selection methodology adopted in Part 1 does not prioritise weather conditions according to severity.
Consequently, severe weather conditions occurring alongside other weather conditions within the same hour
may be underrepresented. A severity-based weather classification approach will be evaluated during
Part 2 to determine whether prioritising adverse weather conditions improves the representation of
weather-related traffic patterns and supports subsequent predictive modelling.
- Part 1 retains the original holiday values without forward-filling them.
As a result, some hours on a public holiday may be unlabelled.
Part 2 will address this during data preparation.



