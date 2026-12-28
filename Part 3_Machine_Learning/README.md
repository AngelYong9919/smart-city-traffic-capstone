# Part 3 – Machine Learning and AI: Smart City Traffic Intelligence

## 1. Project Overview

Part 3 uses the cleaned hourly records from Part 2 to study traffic on westbound Interstate 94 (I-94) near Minneapolis–Saint Paul. The first three tasks identify hours with heavy traffic and adverse weather, estimate traffic volume, explore recurring patterns and forecast the next hour.

Task 4 uses MLflow to track model settings, compare performance and link each result to its experiment. Task 5 helps travellers compare departure times. Task 6 serves the Task 3 forecast through FastAPI and demonstrates how to detect changes in the weather inputs and prediction errors.

## 2. Dataset Description

- Dataset: Metro Interstate Traffic Volume
- Period: October 2012 to September 2018
- Original records: 48,204
- Distinct hourly records after Part 2 cleaning: 40,575
- Training records: 34,042 from October 2012 to December 2017
- Testing records: 6,533 from January to September 2018
- Eligible one-hour-ahead test forecasts: 6,247
- Part 1 congestion threshold: More than 5,500 vehicles per hour

Where model selection is required, the notebooks use observations through 2016 for initial fitting and 2017 for validation. The selected models are then fitted through December 2017 and evaluated on the available 2018 observations. Task 2 uses all 40,575 hours to describe historical patterns.

## 3. Repository Structure

The `Part 3_Machine_Learning/` folder contains the Python scripts for Tasks 1 to 6, the trained Task 3 model and its fitted scaler, and the Task 7 report.

| File | Description |
|---|---|
| [README.md](README.md) | Explains the project structure, required inputs and steps for running each task. |
| [task1a_classification_logging.py](task1a_classification_logging.py) | Compares logistic regression and random forest for identifying hours with heavy traffic and adverse weather. |
| [task1b_regression_logging.py](task1b_regression_logging.py) | Compares linear regression and K-nearest neighbours (KNN) for estimating hourly traffic volume. |
| [task2a_kmeans_clustering.py](task2a_kmeans_clustering.py) | Groups hours by time of day, weather and traffic volume, then checks whether the clusters remain stable across runs. |
| [task2b_association_rule_mining.py](task2b_association_rule_mining.py) | Uses Apriori to identify combinations of day type, time and weather associated with different traffic levels. |
| [task3_input_scaler.joblib](task3_input_scaler.joblib) | Stores the feature order and scaling values fitted to the Task 3 training data. |
| [task3_lstm_lime.py](task3_lstm_lime.py) | Trains an LSTM to forecast traffic one hour ahead and uses LIME to explain individual predictions. |
| [task3_lstm_model.keras](task3_lstm_model.keras) | Stores the trained LSTM that uses the previous 24 hours to predict the next hour's traffic volume. |
| [task4_mlflow.py](task4_mlflow.py) | Records model settings, metrics and files in MLflow and evaluates the saved Task 3 model with its matching scaler. |
| [task5_traffic_recommendation_system.py](task5_traffic_recommendation_system.py) | Ranks departure windows using the selected day, weather and travel preferences, and compares the results with KNN estimates. |
| [task6_mlops.py](task6_mlops.py) | Demonstrates model versioning, FastAPI predictions, drift monitoring and PASS or ALERT decisions. |
| [task7_Responsible_AI.pdf](task7_Responsible_AI.pdf) | Reviews bias, fairness, the limits of the traffic risk proxy, model governance and sustainability. |

The Colab notebooks, Task 5 command-line utility and full Task 6 application folder used in Section 7 are separate from the files listed above.

## 4. Part 3 – Machine Learning and AI: Smart City Traffic Intelligence

### Task 1 – Supervised Learning

**Task 1A – Classification.** An hour receives the label `high_risk = 1` when traffic exceeds the training median and the hour has severe weather or low visibility. Severe weather covers thunderstorms, snow and squalls. Low visibility covers fog, mist, haze and smoke.

In the classification notebook, random forest identified 565 of the 717 positive test hours. It produced 710 false alarms, compared with 1,357 for logistic regression. The dataset contains no accident records, so these results describe the proxy only.

**Task 1B – Regression.** KNN with three neighbours achieved a mean absolute error (MAE) of 402.38 vehicles per hour, compared with 808.45 for linear regression. Both models use the weather recorded during the hour being estimated.

### Task 2 – Unsupervised Learning

**Task 2A – K-Means Clustering.** Five clusters describe overnight, daytime and evening conditions. The normal-weather daytime cluster contained 8,021 of the 10,142 hours above the upper traffic quartile. Heavy traffic occurred regularly in normal weather.

**Task 2B – Association Rule Mining.** Apriori identifies traffic patterns using support, confidence and lift. On weekday mornings from 06:00 to 09:59 with low visibility, 823 of 938 hours exceeded 4,952 vehicles. This corresponds to 87.74% confidence and a lift of 3.51.

### Task 3 – Deep Learning and Explainability

The long short-term memory (LSTM) model uses 24 consecutive hours of observations to forecast the next hour. Each hour contains 19 calendar and weather features plus the observed traffic count. Local Interpretable Model-Agnostic Explanations (LIME) show which parts of the input history influenced individual forecasts.

A missing observation interrupts the sequence. This excluded 286 of the 6,533 test hours. The saved 64-unit LSTM evaluated in Tasks 4 and 6 achieved an MAE of 154.98 vehicles per hour across the remaining 6,247 hours.

### Task 4 – Advanced AI Technique: MLflow Experiment Tracking

MLflow records 31 runs across five experiments covering Tasks 1A, 1B, 2A, 2B and 3. Each run links its settings and scores to a run ID. The notebook refits the Task 1 and 2 models and evaluates the saved Task 3 LSTM with its matching scaler.

### Task 5 – Traffic Recommendation System

The planner ranks up to three departure windows by default. It uses historical averages matched to the requested day and weather, with KNN available as a comparison. The 2018 evaluation covers 817 complete requests.

For a weekday journey between 07:00 and 12:00 in normal weather, the planner ranked 10:00–11:00 first. This hour averaged 4,420 vehicles, about 27.1% fewer than 07:00–08:00.

### Task 6 – MLOps and Deployment Simulation

FastAPI accepts 24 consecutive hourly observations and returns the next hour's traffic estimate, forecast time, model version and MLflow run ID. The service uses the trained Task 3 LSTM and its fitted scaler. MLflow links the deployed model version to its evaluation and monitoring records.

The dashboard reports **PASS / Normal** or **ALERT / Requires investigation**. April and May triggered temperature alerts even though forecast errors stayed within the limit. June through September passed. A separate July simulation added 300 vehicles per hour to each prediction and raised MAE from 130.23 to 329.31, triggering an error alert.

## 5. Tools and Technologies

- Python 3.12, Google Colab and Jupyter Notebook
- NumPy, Pandas, Matplotlib and SciPy
- Scikit-learn, Joblib and MLxtend
- TensorFlow, Keras and LIME
- MLflow, SQLite and SQLAlchemy
- IPywidgets, FastAPI, Pydantic, Uvicorn and HTTPX
- Python `logging`, `argparse` and `unittest` modules

## 6. Dataset

The main input is `traffic_clean.csv`, generated by the Part 2 data pipeline. The Part 3 notebooks derive their own model features from this file. Keep the original column names, timestamps, weather labels and holiday flags.

| File | Description |
|---|---|
| `traffic_clean.csv` | One record per observed hour, including traffic counts, weather conditions and data quality flags. |
| `3_output/lstm_model.keras` | Trained LSTM saved by Task 3. Task 4 expects the filename `task3_lstm_model.keras`. |
| `3_output/input_scaler.joblib` | Fitted Task 3 scaler containing the input order and scaling values. Task 4 expects `task3_input_scaler.joblib`. |
| `Task6/source/` | Contains the cleaned dataset, trained model, fitted scaler and saved Task 4 results used for the historical replay. Keep all files in this folder together. |

**To reproduce the reported results**, use the original cleaned dataset and the matching Task 3 model and scaler. To evaluate a newly trained model in MLflow, copy both files from the same training run into a separate `inputs/` folder and name them `task3_lstm_model.keras` and `task3_input_scaler.joblib`. Keep the original files for Task 6, which verifies their fingerprints and compares the forecasts with the saved Task 4 predictions.

## 7. How to Review Part 3

1. **Open the notebooks in Google Colab.** Select **File → Upload notebook** and choose the relevant `.ipynb` file. Saved tables and charts can be reviewed immediately. To rerun Tasks 1 to 3, place `traffic_clean.csv` in the working folder or `sample_data/`, or select it when prompted.

2. **Run Tasks 1A and 1B.** Choose **Runtime → Run all** in each notebook. Review the confusion matrices in `Task1A_classification_output/` and the neighbour selection and prediction charts in `Task1B_regression_output/`.

3. **Run Tasks 2A and 2B.** Review `2a_output/cluster_profiles.csv` and `2b_output/congestion_rules.csv`. If MLxtend is missing, run `%pip install mlxtend==0.23.4` in a separate cell before Task 2B.

4. **Run Task 3.** Use `Task3_LSTM_LIME.ipynb` so the LIME installation cell runs in the notebook. Run all cells in order. Review `3_output/test_results.csv` and the LIME charts. Download the model and scaler together before closing the session.

5. **Review Task 4 – MLflow experiment tracking.** Open `Task4_MLflow_Colab.ipynb` in Google Colab and run the first code cell. If prompted, restart the session, then select **Runtime → Run all**. When asked, upload `traffic_clean.csv`, `task3_lstm_model.keras` and `task3_input_scaler.joblib` together. In the latest batch folder under `task4_tracking/batches/`, open `all_runs.csv` to compare experiment settings and scores, and `decisions.png` to review the model selection charts.

6. **Try the Task 5 planner.** Open `Task5_Traffic_Recommendation_System_Revised.ipynb` in Colab. Place one copy of `traffic_clean.csv` in the working folder or `inputs/`, or upload the CSV when prompted. Choose **Runtime → Run all**. In Section 8, select the day, weather and available hours, then choose **Recommend**. Review `5_output/07_test_2018.csv` to compare the recommendations with the Part 2 baseline and KNN.

7. **Test Task 6.** Open `Task6_LSTM_FastAPI.ipynb` in a fresh Colab CPU session. Place the complete `Task6/` application folder in the working directory and confirm that `Task6/build.py` is present. Choose **Runtime → Run all**. Section 6.3 sends 24 consecutive hourly observations to the API. Sections 6.4 and 6.5 show the historical monitoring results and alert decisions.

### Inputs for each task

| Task | Required input | How to provide it |
|---|---|---|
| Tasks 1A, 1B, 2A, 2B and 3 | `traffic_clean.csv` | Working folder, `sample_data/` or Colab upload prompt |
| Task 4 – MLflow | `traffic_clean.csv`, `task3_lstm_model.keras` and `task3_input_scaler.joblib` | `inputs/` or upload all three together in Colab |
| Task 5 – Recommendation | `traffic_clean.csv` | Place the CSV in the working folder or `inputs/`, or upload it when prompted. Select the travel preferences in the planner. |
| Task 6 – Historical replay | `traffic_clean.csv`, `task3_lstm_model.keras`, `task3_input_scaler.joblib`, `task4_run.json` and `task4_predictions.csv` | Keep these files and the other registered model files together in `Task6/source/`. |
| Task 6 – API prediction | A JSON object with a `history` list of 24 consecutive hourly observations in chronological order | Use the sample from `GET /example` or submit a complete history to `POST /predict`. |

**Task 6 setup.** The current `task6_mlops.py` script looks for `build.py` in the working directory or in `Task6/`. If neither location contains it, the script asks for the application archive. The full replay also needs the supporting scripts and the files listed in `checksums.json`.

**Prediction fields.** Each observation contains `date_time`, `temp` (kelvin), `rain_1h` and `snow_1h` (mm), `clouds_all` (%), `weather_labels`, `is_holiday` and `traffic_volume`. The service predicts the hour immediately following the last observation.

### Run Tasks 5 and 6 on Windows

**Task 5.** Open PowerShell in the Task 5 application folder containing `traffic_recommender.py` and `requirements.txt`. Place the cleaned CSV at `inputs/traffic_clean.csv`. The following commands reproduce the weekday example.

```powershell
py -3.12 -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
.\.venv\Scripts\python.exe traffic_recommender.py recommend --day weekday --weather "Normal Weather" --start 7 --end 12 --top 3
```

**Task 6.** With Python 3.12 installed, double-click `Start_Task6.cmd` in the complete `Task6/` application folder. Keep the terminal open. Once Uvicorn starts, open the [dashboard](http://127.0.0.1:8000/) and select **Run forecast**. To test the API directly, open the [API documentation](http://127.0.0.1:8000/docs), select **POST /predict → Try it out → Execute** and use the prefilled request. The July example returns approximately 5,586 vehicles per hour for 10 July 2018 at 08:00. Press **Ctrl+C** in the terminal to stop the service.

## 8. Assumptions and Limitations

- **Traffic thresholds.** Part 1 and the Task 5 planner define congestion as more than 5,500 vehicles per hour. Task 1A flags an hour when traffic exceeds the training median and severe weather or low visibility occurs. The median was 3,339 vehicles per hour for the 2017 validation and 3,408.5 for the 2018 test. Tasks 2A and 2B classify traffic volume as Severe when it exceeds the full dataset’s upper quartile of 4,952 vehicles per hour.

- **Weather classification.** The three weather groups are Normal Weather, Low Visibility and Severe Weather. Rain and drizzle fall under Normal Weather unless a higher-priority condition occurs during the same hour. The observed relationships between weather and traffic volume cannot establish whether weather caused a change in traffic.

- **Training and testing.** For model selection, the initial training period ends in December 2016 and validation covers 2017. The selected models are then fitted using data through December 2017 and tested on the available records from January to September 2018. Tasks 2A and 2B use all 40,575 recorded hours to describe historical patterns. Gaps in the record limit comparisons across years.

- **Prediction timing.** Task 1B estimates traffic volume using weather observed during the same hour. Task 3 uses the preceding 24 consecutive hours to forecast the next hour. Incomplete histories excluded 286 of the 6,533 test hours, leaving 6,247 eligible forecasts. The two tasks use different inputs and sets of test hours, so their error scores are not directly comparable.

- **Risk classification.** Task 1A uses a proxy label based on traffic volume and adverse weather. The dataset contains no accident records, so the classification scores measure how well the model identifies the defined conditions. They cannot establish the probability of an accident.

- **Travel recommendations.** Task 5 ranks departure windows using historical traffic patterns and the traveller’s preferences. During backtesting, the planner uses the previous completed hour’s weather as the assumed condition for the travel window. Weather may change during that period. Lower recorded volume does not guarantee a shorter journey because the dataset measures vehicle counts at one location and contains no direct measurements of speed, travel time or road incidents.

- **Model monitoring.** Task 6 uses 1,957 forecasts from January to March 2018 to establish a reference mean absolute error (MAE) of 170.73 vehicles per hour. The illustrative 25% allowance gives a monthly alert threshold of 213.42 vehicles per hour. From April to September 2018, the simulation also compares temperature, cloud cover and rainfall with observations from the corresponding calendar month before 2018. A feature triggers an alert when both the Kolmogorov–Smirnov statistic exceeds 0.25 and the p-value falls below 0.01.

- **Deployment limitations.** FastAPI generates a new forecast for each valid request. The dashboard replays historical monitoring results, so new requests do not update its alert status. A live deployment would need to match each prediction to the actual traffic count for that hour and calibrate the alert thresholds across additional seasons.


