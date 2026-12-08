# Smartphone-Based Human Activity Recognition and Mobility Monitoring Using Python, MySQL and Power BI

## 1. Project Overview

This project focuses on analysing smartphone-based inertial sensor data to explore human physical activity and mobility patterns within a digital healthcare context.

Developed as part of the **Data Analysis for Healthcare** module during the first semester of my MSc in Digital Health at Technological University of the Shannon (TUS), Ireland, the project demonstrates an end-to-end healthcare data analytics workflow using Python, MySQL and Microsoft Power BI.

The project involves cleaning and preparing smartphone sensor data using Python, developing a relational database in MySQL, performing analytical operations using SQL, and creating interactive dashboards in Power BI.

The analysis focuses exclusively on smartphone sensor recordings. Smartwatch recordings available in the original dataset were excluded from the scope of this project.

## 2. Project Objectives

- Analyse smartphone-based accelerometer and gyroscope measurements.
- Perform data cleaning, preparation and validation using Python.
- Design and implement a relational database using MySQL.
- Apply SQL queries to examine activity patterns and sensor measurements.
- Analyse participant characteristics and activity execution information.
- Develop interactive Power BI dashboards for visualising mobility-related data.
- Explore the application of smartphone sensor analytics in digital health research.

## 3. Dataset Description

**Dataset:** Smartphone and Smartwatch Activity Recognition Dataset

**Source:** GeoTecINIT – Zenodo

**Project Scope:** Smartphone recordings only.

The project uses smartphone inertial sensor measurements, including accelerometer and gyroscope readings, alongside participant information and activity execution metadata.

Five physical activity categories were examined:

- SEATED
- STANDING_UP
- WALKING
- TURNING
- SITTING_DOWN

The final MySQL analysis covered:

- 23 participants
- 223 activity executions
- 88,824 smartphone sensor readings
- 5 activity categories

Smartwatch recordings were not included in the analysis.

## 4. Technologies and Tools

| Technology | Purpose |
|---|---|
| Python | Dataset inspection, cleaning and preparation |
| Pandas | Data manipulation and validation |
| MySQL | Relational database development |
| SQL | Data querying and analytical operations |
| Microsoft Power BI | Interactive dashboards and visualisation |

## 5. Project Workflow

### Stage 1: Data Cleaning and Preparation Using Python

Python was used to inspect, clean and prepare the smartphone sensor datasets before database development.

Key operations included:

- Importing and inspecting CSV datasets.
- Examining dataset dimensions and column structures.
- Identifying missing values and duplicate records.
- Extracting participant identifiers from execution identifiers.
- Combining and preparing smartphone sensor recordings.
- Validating data consistency and preparing structured CSV files for MySQL import.

### Stage 2: Relational Database Development Using MySQL

A relational database named `wearable_health_analytics` was developed to organise the smartphone activity data.

Three tables were created:

1. **participants** – Stores participant-related information.
2. **executions** – Stores activity execution details and associated metadata.
3. **sensor_readings** – Stores smartphone sensor measurements and activity information.

Primary keys and foreign key relationships were implemented to establish relationships between the tables and maintain data integrity.

### Stage 3: SQL-Based Data Analysis

SQL queries were developed to perform analytical operations across the relational database.

The analysis included:

- Total participant, execution and sensor-reading counts.
- Activity-wise sensor-reading distribution.
- Percentage contribution of different activity categories.
- Average accelerometer and gyroscope measurements.
- Standard deviation analysis of sensor measurements.
- Missing-value validation.
- Participant-level activity analysis.
- Activity execution comparisons.
- Timestamp-based activity duration calculations.
- Relational joins across participants, executions and sensor readings.

More than ten SQL queries were implemented to explore different aspects of the dataset.

### Stage 4: Interactive Dashboard Development Using Power BI

Two interactive dashboard pages were developed to present the analytical findings.

#### Dashboard 1: Smartphone Activity Monitoring

This dashboard focuses on smartphone sensor measurements and activity patterns.

Visualisations and features include:

- Total sensor-reading KPI.
- Participant and execution KPI cards.
- Activity-wise sensor-reading distribution.
- Accelerometer and gyroscope summary table.
- Doughnut chart for activity distribution.
- Horizontal bar chart for activity comparisons.
- Clustered column chart for average acceleration across sensor axes.
- Line chart comparing average acceleration magnitude.
- Interactive slicers for gender, activity category, participant ID and smartphone orientation.

#### Dashboard 2: Participant and Execution Overview

This dashboard focuses on participant characteristics and activity execution metadata.

Visualisations and features include:

- Average age, height and weight KPI cards.
- Total execution KPI.
- Smartphone orientation distribution.
- Age distribution analysis.
- Participant execution comparison.
- Turn-direction analysis.
- Average age comparison by gender and smartphone orientation.
- Participant height versus weight scatter plot.
- Activity execution distribution using a treemap.

## 6. Key Analytical Findings

The final MySQL analysis produced the following results:

| Metric | Result |
|---|---:|
| Participants | 23 |
| Activity executions | 223 |
| Smartphone sensor readings | 88,824 |
| Activity categories | 5 |
| WALKING readings | 37,145 |
| TURNING readings | 18,034 |
| SITTING_DOWN readings | 11,914 |
| SEATED readings | 11,882 |
| STANDING_UP readings | 9,849 |

WALKING accounted for the highest proportion of smartphone sensor readings, representing approximately 41.82% of the analysed records.

The analysis also examined variations in accelerometer and gyroscope measurements across different activity categories.

## 7. Power BI Dashboard Screenshots

### Smartphone Activity Monitoring Dashboard

![Smartphone Activity Monitoring Dashboard](screenshots/smartphone-activity-dashboard.png)

### Participant and Execution Overview Dashboard

![Participant and Execution Overview](screenshots/participant-execution-dashboard.png)

### Complete Dashboard View

![Power BI Dashboard Overview](screenshots/dashboard-overview.png)

## 8. Project Limitations

This project focuses exclusively on smartphone inertial sensor recordings and does not include smartwatch measurements.

The analysis is descriptive and explores patterns within the available dataset. It does not implement a validated machine learning model for human activity recognition, clinical anomaly detection or medical diagnosis.

The relatively small participant sample also limits the generalisability of the findings to wider populations and clinical settings.

## 9. Learning Outcomes

Through this project, I developed practical experience in:

- Python-based healthcare dataset cleaning and preparation.
- Sensor data inspection and validation.
- Relational database design and implementation.
- SQL queries, aggregation and multi-table joins.
- Timestamp-based data analysis.
- Accelerometer and gyroscope data exploration.
- Power BI dashboard development.
- Translating healthcare-related sensor data into meaningful visual insights.

The project strengthened my understanding of how programming, database management and business intelligence tools can work together to support healthcare data analytics.

## 10. Dataset Reference

GeoTecINIT (2023). *Smartphone and smartwatch activity recognition dataset*. GitHub.

https://github.com/GeoTecINIT/sp-sw-har-dataset

Matey-Sanz, M. (2023). *Smartphone and smartwatch inertial measurements from heterogeneous subjects for human activity recognition*. Zenodo.

https://doi.org/10.5281/zenodo.8398688


## Project Files

### Power BI Dashboard

The Power BI dashboard developed for this project includes interactive visualisations and analytical insights into smartphone-based human activity and mobility patterns.

[Download Power BI Dashboard (.pbix)](powerbi/project-2-dhc.pbix)

### SQL Operations

SQL was used for database creation, relational table management, data validation, aggregation and analytical queries.

The SQL scripts used in this project are available below:

1. [Database Creation and Table Design](sql/database-creation-magesh.sql)
2. [Data Analysis Operations and SQL Queries](sql/data-analysis-operations.sql)


---

**Academic Project | Data Analysis for Healthcare | MSc Digital Health | Technological University of the Shannon, Ireland**
