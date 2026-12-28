# Part 3 – Machine Learning and AI: Smart City Traffic Intelligence

## 1. Project Overview

Part 3 uses the cleaned hourly records from Part 2 to study traffic on westbound Interstate 94 (I-94) near Minneapolis–Saint Paul. The first three tasks identify hours with heavy traffic and adverse weather, estimate traffic volume, explore recurring patterns and forecast the next hour.

Task 4 records the experiments in MLflow and tests whether smaller model files preserve forecast accuracy. Task 5 helps travellers compare departure times. Task 6 serves the Task 3 forecast through FastAPI and demonstrates how to detect changes in the weather inputs and prediction errors.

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

Place this README in `part3_machine_learning/` alongside the notebooks and packages below. Extract each ZIP into a separate folder to keep its inputs and results together.

| File or folder | Description |
|---|---|
| `Task1A_Classification_Final.ipynb` | Compares logistic regression and random forest using a traffic and weather proxy. |
| `Task1B_Regression_Final.ipynb` | Compares linear regression and K-nearest neighbours (KNN) for hourly traffic volume. |
| `Task2A_KMeans_Clustering.ipynb` | Groups similar hours and checks the stability of the clusters. |
| `Task2B_Association_Rule_Mining.ipynb` | Identifies combinations of time, day type and weather associated with traffic levels. |
| `Task3_LSTM_LIME.ipynb` | Trains the one-hour-ahead forecasting model and explains individual predictions. |
| `Task4_MLflow_Colab_Package.zip` | Contains the MLflow notebook, input files, tracking database and saved experiment results. |
| `Task4_Model_Quantisation_Logging_Package.zip` | Contains the quantisation notebook, original model, scaler and TensorFlow Lite comparisons. |
| `Task5_Traffic_Recommendation_Package_Revised.zip` | Contains the revised planner notebook, command-line application, input data, tests and results. |
| `Task6_LSTM_FastAPI.zip` | Contains the deployment notebook, FastAPI service, dashboard, model files, MLflow records and tests. |
| `logs/` | Stores the logs for Tasks 1 to 3 and Task 5 within their respective working folders. See Section 7 for all log locations. |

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

### Task 4 – Advanced AI Techniques

**MLflow experiment tracking.** MLflow records 31 runs across five experiments covering Tasks 1A, 1B, 2A, 2B and 3. Each run links its settings and scores to a run ID. The notebook refits the Task 1 and 2 models and evaluates the saved Task 3 LSTM with its matching scaler.

**Model quantisation.** The companion notebook compares TensorFlow Lite models using different numerical precisions. With the same recurrent layout, FP16 reduced the model file size from 105,024 to 58,592 bytes, a 44.2% saving. MAE changed from 154.98 to 154.96 vehicles per hour.

### Task 5 – Traffic Recommendation System

The planner ranks up to three departure windows by default. It uses historical averages matched to the requested day and weather, with KNN available as a comparison. The 2018 evaluation covers 817 complete requests.

For a weekday journey between 07:00 and 12:00 in normal weather, the planner ranked 10:00–11:00 first. This hour averaged 4,420 vehicles, about 27.1% fewer than 07:00–08:00.

### Task 6 – MLOps and Deployment Simulation

FastAPI accepts 24 consecutive hourly observations and returns the next hour's traffic estimate, forecast time, model version and MLflow run ID. The registry contains the original Keras LSTM and two TensorFlow Lite versions of the same trained model. The service uses the original Keras version. Two MLflow experiments track the three model versions and seven monitoring runs.

The dashboard reports **PASS / Normal** or **ALERT / Requires investigation**. April and May triggered temperature alerts even though forecast errors stayed within the limit. June through September passed. A separate July simulation added 300 vehicles per hour to each prediction and raised MAE from 130.23 to 329.31, triggering an error alert.

## 5. Tools and Technologies

- Python 3.12, Google Colab and Jupyter Notebook
- NumPy, Pandas, Matplotlib and SciPy
- Scikit-learn, Joblib and MLxtend
- TensorFlow, Keras, TensorFlow Lite and LIME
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
| `Task6/source/` | Fixed copies of the cleaned data, model, scaler, Lite files and Task 4 records used for the deployment replay. |

**To reproduce the reported results**, use the matching files supplied in each package. To evaluate a newly trained Task 3 model in MLflow, copy both Task 3 files, rename the copies as shown above and keep them together. The quantisation notebook checks the original reference MAE. Task 6 checks the supplied file fingerprints and saved predictions.

## 7. How to Review Part 3

1. **Open the notebooks in Google Colab.** Select **File → Upload notebook** and choose the relevant `.ipynb` file. Saved tables and charts can be reviewed immediately. To rerun Tasks 1 to 3, place `traffic_clean.csv` in the working folder or `sample_data/`, or select it when prompted.

2. **Run Tasks 1A and 1B.** Choose **Runtime → Run all** in each notebook. Review the confusion matrices in `Task1A_classification_output/` and the neighbour selection and prediction charts in `Task1B_regression_output/`.

3. **Run Tasks 2A and 2B.** Review `2a_output/cluster_profiles.csv` and `2b_output/congestion_rules.csv`. If MLxtend is missing, run `%pip install mlxtend==0.23.4` in a separate cell before Task 2B.

4. **Run Task 3.** Use `Task3_LSTM_LIME.ipynb` so the LIME installation cell runs in the notebook. Run all cells in order. Review `3_output/test_results.csv` and the LIME charts. Download the model and scaler together before closing the session.

5. **Review Task 4 in separate sessions.** Extract the two Task 4 packages separately. In `Task4_MLflow_Colab.ipynb`, run the first code cell and restart the session if prompted. Then choose **Run all** and upload the three files from `inputs/` together. Review `all_runs.csv` and `decisions.png` in the batch folder. Open `Task4_Model_Quantisation_Logging.ipynb` in a fresh session and use the same three inputs. Review `Task4_results/metrics.csv` and `comparison.png`.

6. **Try the Task 5 planner.** Open `Task5_Traffic_Recommendation_System_Revised.ipynb`, choose **Run all** and upload the revised Task 5 ZIP or the cleaned CSV when prompted. In Section 8, select the day, weather and available hours, then choose **Recommend**. Review `5_output/07_test_2018.csv` for the comparison with the Part 2 baseline and KNN.

7. **Test Task 6.** Open `Task6_LSTM_FastAPI.ipynb` in a fresh Colab CPU session. Choose **Run all** and upload the intact `Task6_LSTM_FastAPI.zip` when prompted. Section 6.3 sends a sample request to the local API. Sections 6.4 and 6.5 show the monitoring charts and alert decisions. The final cell exports the evidence, including `versions.csv`, `monitoring.csv`, `http_tests.json` and `mlflow.db`.

### Input files for each task

| Task | Required input | Location or upload |
|---|---|---|
| Tasks 1A, 1B, 2A, 2B and 3 | `traffic_clean.csv` | Working folder, `sample_data/` or Colab upload prompt |
| Task 4 – Both notebooks | `traffic_clean.csv`, `task3_lstm_model.keras` and `task3_input_scaler.joblib` | Each package's `inputs/` folder or upload all three together |
| Task 5 – Recommendation | `traffic_clean.csv` or `Task5_Traffic_Recommendation_Package_Revised.zip` | Upload either file when prompted |
| Task 6 – Deployment | `Task6_LSTM_FastAPI.zip` | Upload the intact ZIP in Colab or extract it for Windows |

### Run Tasks 5 and 6 on Windows

**Task 5.** Open PowerShell in the extracted folder containing `traffic_recommender.py`. The following commands reproduce the weekday example.

```powershell
py -3.12 -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
.\.venv\Scripts\python.exe traffic_recommender.py recommend --day weekday --weather "Normal Weather" --start 7 --end 12 --top 3
```

**Task 6.** Extract the ZIP and double-click `Task6/Start_Task6.cmd` with Python 3.12 installed. Keep the terminal open. Once Uvicorn starts, open the [dashboard](http://127.0.0.1:8000/) and select **Run forecast**. To test the API directly, open the [API documentation](http://127.0.0.1:8000/docs), select **POST /predict → Try it out → Execute** and use the prefilled request. The July example returns approximately 5,586 vehicles per hour for 10 July 2018 at 08:00. Press **Ctrl+C** in the terminal to stop the service.

### Mandatory logging

The notebooks and scripts use Python's `logging` module to record their execution. Paths below are relative to the working folder for each task. In Colab, download the logs and results before the session ends.

| Task | Log file |
|---|---|
| Task 1A | `logs/task1a_classification.log` |
| Task 1B | `logs/task1b_regression.log` |
| Task 2A | `logs/task2a_kmeans_clustering.log` |
| Task 2B | `logs/task2b_association_rule_mining.log` |
| Task 3 | `logs/task3_lstm_lime.log` |
| Task 4 – MLflow | `task4_tracking/batches/<batch_id>/tracking.log` and `setup.log` in the same folder |
| Task 4 – Quantisation | `Task4_results/task4_quantisation.log` |
| Task 5 | `logs/task5.log` |
| Task 6 | `runs/<batch_id>/pipeline.log`. The active folder is recorded in `current.txt`. |

- **DEBUG** records diagnostic details such as model settings, thresholds and ranking calculations.
- **INFO** records milestones such as loading observations, fitting models and saving results.
- **WARNING** records issues that allow processing to continue, including incomplete histories and drift alerts.
- **ERROR** records failures such as invalid requests, missing files or unsuccessful processing steps.

Tasks 1 to 3, 5 and 6 record detailed diagnostics in the log files. The Task 4 notebooks start at INFO level. The MLflow export stores a copy of the batch logs under `Task4_results/batches/<batch_id>/`. The Task 6 tests intentionally send invalid requests to check that the API rejects them with HTTP 422.

## 8. Assumptions and Limitations

- **Traffic thresholds.** Part 1 and the planner define congestion as more than 5,500 vehicles per hour. Task 1A uses the training median of 3,408.5 vehicles per hour together with adverse weather. Task 2 uses the full dataset's upper quartile of 4,952 to define the Severe traffic category.
- **Weather and traffic.** The three weather groups are Normal Weather, Low Visibility and Severe Weather. Normal Weather can include rain and drizzle. The historical patterns alone cannot establish whether weather caused a change in volume.
- **Prediction timing.** Task 1B estimates volume using same-hour weather. Task 3 forecasts the next hour using only past observations. Their error scores cover different inputs and eligible hours.
- **Travel recommendations.** Lower recorded volume does not guarantee a shorter journey. The dataset contains vehicle counts at one location and has no direct measures of journey time or accident probability.
- **Monitoring.** Task 6 uses the January–March 2018 MAE as its reference. The illustrative 25% allowance gives an alert threshold of 213.42 vehicles per hour. A weather alert requires a Kolmogorov–Smirnov statistic above 0.25 and a p-value below 0.01 against the corresponding pre-2018 calendar month. The dashboard replays historical observations. New API requests do not update the monitoring history.

