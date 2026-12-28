# Part 2 – Python: Building a Reproducible Traffic Analytics Pipeline

## 1. Project Overview

Part 2 uses Python to turn raw traffic and weather records from westbound Interstate 94 (I-94) into one observation per recorded hour. 
The four tasks cover data cleaning, feature engineering, visualisation and an interactive command-line application. 
The analysis uses records through December 2017 and reserves the available 2018 records for testing in Part 3.

## 2. Dataset Description

- Dataset: Metro Interstate Traffic Volume
- Period: October 2012 to September 2018
- Original records: 48,204
- Distinct hourly records: 40,575
- Training records: 34,042 from October 2012 to December 2017
- Testing records: 6,533 from January to September 2018
- Congestion threshold: Traffic volume exceeding 5,500 vehicles per hour

The dataset includes traffic volume, temperature, rainfall, snowfall, cloud coverage, weather conditions, public holidays and date-time information.

## 3. Repository Structure

| Folder | Description |
|---|---|
| `part2_python` | Python scripts, the Task 4 notebook and project requirements. |
| `part2_python/pipeline.py` | Cleans the traffic data by removing duplicates, detecting outliers and correcting invalid readings. |
| `part2_python/feature_engineering.py` | Creates and selects features to prepare the dataset for machine learning. |
| `part2_python/visualisation.py` | Uses Matplotlib to plot traffic volume, congestion, weather and temperature patterns. |
| `part2_python/figures` | Stores the four charts generated in Task 3 for analysis and presentation. |
| `part2_python/CLI.py` | Provides an interactive application to look up traffic, identify peak hours, compare weekdays and weekends, and recommend quieter travel times. |
| `part2_python/logs` | Stores execution logs for Tasks 1 to 4. |
| `part2_python/README.md` | Provides an overview of Part 2 and instructions for running and reviewing all four tasks. |

## 4. Part 2 – Python: Building a Reproducible Traffic Analytics Pipeline

### Task 1 – Data Pipeline Construction (with mandatory logging)

`pipeline.py` validates the nine required columns, checks timestamps and traffic counts, removes 17 exact duplicates and combines 7,612 additional reports for repeated timestamps. This leaves one traffic count for each of the 40,575 observed hours.

The pipeline repairs 10 invalid temperature readings and one invalid rainfall reading. It retains and flags both recorded zero traffic counts for review.

### Task 2 – Feature Engineering (NumPy and Pandas)

`feature_engineering.py` creates time, weather and congestion features. It uses the training records to determine weather categories, scaling parameters and traffic quartiles.

The script retains the Part 1 congestion threshold alongside four relative traffic levels. For example, an hour with exactly 5,500 vehicles falls in the Very High category but does not exceed the congestion threshold.

### Task 3 – Visualise Traffic Patterns

`visualizations.py` produces four charts covering weekday and weekend traffic, congestion by day and hour, weather conditions and temperature.

The two weekday peaks at 07:00 and 16:00 are consistent with commuting patterns. Weekend traffic peaks at 13:00, suggesting that a single peak-hour schedule would overlook differences between weekday and weekend travel.

### Task 4 – Build a Mini Traffic Analytics Application

`cli.py` lets users look up traffic and weather for a recorded hour, identify peak hours, compare weekdays with weekends and find quieter travel periods. Users can also export the results to CSV.

For example, between 06:00 and 10:00 on Mondays, the hour starting at 09:00 averaged about 1,270 fewer vehicles than the busiest hour starting at 07:00.

## 5. Tools and Technologies

- Python 3.12
- NumPy and Pandas
- Matplotlib
- Python `logging`, `argparse` and `unittest` modules
- Jupyter Notebook and Google Colab

## 6. Dataset

The `Metro_Interstate_Traffic_Volume.csv` is the original input for Part 2. Tasks 1 and 2 generate the following files under `sample_data`.

| File | Description |
|---|---|
| `traffic_clean.csv` | Cleaned hourly observations and data quality flags |
| `traffic_features.csv` | 47 columns including the training and testing labels, traffic volume and congestion measures |
| `traffic_inputs.csv` | 32 numeric predictors for modelling, excluding traffic volume, the zero traffic flag and both congestion targets |

## 7. How to Review Part 2

1. **Open the project in Google Colab.** Extract the Part 2 ZIP file and open Google Colab. Upload the Python scripts to the working directory and place the original Metro_Interstate_Traffic_Volume.csv dataset in the sample_data folder within the same working directory. Maintain the original filenames and folder structure. Run Tasks 1 to 4 sequentially within the same Colab session so that the output from each preceding task is available for subsequent analysis.  

2. **Run Tasks 1 and 2 in sequence.** Run `!python pipeline.py` in a new cell. Once it finishes successfully, run `!python feature_engineering.py` in the next cell. Task 1 saves the cleaned CSV as `sample_data/traffic_clean.csv`. Task 2 uses it to generate the features for Tasks 3 and 4.

3. **Review the four charts.** Run `!python visualizations.py`. In the **Files** panel, open `part2_python/figures` to review the hourly traffic patterns, congestion heatmap, weather comparison and temperature analysis.

4. **Open the interactive traffic application.** Run the original Task 4 notebook cells in order. In Section 8 of the notebook, set `open_menu = True` and run that cell. Select a menu option and enter `0` to exit.

5. **Review the four log files.** Open the `part2_python/logs` folder and review `pipeline.log`, `feature_engineering.log`, `visualizations.log` and `CLI.log`.

### Input files for each task

The supplied ZIP already contains the raw CSV. **When you run all four tasks in the same Colab session, no separate CSV uploads are needed.** If you run a task separately, upload only the input CSV listed below. Keep the filename exactly as shown.

| Task | Input CSV | Folder within `part2_python` |
|---|---|---|
| Task 1 – Data Pipeline Construction | `Metro_Interstate_Traffic_Volume.csv` | `sample_data/` |
| Task 2 – Feature Engineering | `traffic_clean.csv` | `sample_data/` |
| Task 3 – Visualise Traffic Patterns | `traffic_features.csv` | `sample_data/` |
| Task 4 – Mini Traffic Analytics Application | `traffic_features.csv` | `sample_data/` |

### Mandatory logging

Each module uses `logging.getLogger(__name__)`. Each script configures its handlers in its entry point. Console and file records include the timestamp, log level, module name and message. The CLI uses `print()` only for answers.

- **DEBUG** records diagnostic values such as training quartiles and category counts.
- **INFO** records milestones such as loading data, completing commands and saving charts.
- **WARNING** records recoverable issues such as repaired readings or flagged zero counts.
- **ERROR** records failures such as missing files or invalid dates.

## 8. Assumptions and Limitations

- **Weather classification.** Part 1 retained the first weather report for each hour. Part 2 keeps all reported weather labels and prioritises severe weather, followed by low visibility and normal weather. This changed the primary weather condition for 2,245 hours while preserving the hourly traffic counts. Weather-specific results may therefore differ between the two parts.

  | **Priority** | **Classification** | **Weather conditions** | **Justification** |
  |---:|---|---|---|
  | 3 | Severe Weather | Thunderstorm, Snow, Squall | Conditions with the potential to cause physical damage, reduce road traction, disrupt transportation and endanger road users. |
  | 2 | Low Visibility | Fog, Mist, Haze, Smoke | Conditions that may reduce drivers' visibility and their ability to identify surrounding vehicles and obstacles. |
  | 1 | Normal Weather | Drizzle, Rain, Clouds, Clear | Common weather conditions adopted as the baseline for traffic analysis. |

- **Temperature and rainfall.** The pipeline replaced 10 invalid temperature readings with the median of valid readings from the same month and year. It replaced the single invalid rainfall reading with 1.02 mm, the median rainfall for July 2016 hours with measurable rain.
- **Zero traffic volumes.** The pipeline retained and flagged the zero counts at 18:00 and 23:00 on 23 July 2016. Every hourly count from 09:00 through 23:00 was 24 vehicles or fewer. Replacing the zeros with the monthly median traffic volume would create two artificial spikes amid otherwise low counts. A road closure or sensor fault could explain the pattern, but the data cannot confirm the cause.
- **Training and testing.** The charts and application use the 34,042 training hours. The 6,533 observations from 2018 are reserved for model evaluation in Part 3.
