# India Air Quality Intelligence & Decision Support System

## Project Overview
An end-to-end data analytics project focused on analysing air pollutant concentrations across India using Python, MySQL, and Power BI.

The project transforms raw air-quality monitoring data into actionable insights by identifying pollution hotspots, comparing pollutant concentrations across states and cities, examining reference-limit exceedances, and highlighting missing monitoring readings.

## Business Problem
Air-quality data is collected across multiple monitoring stations, but understanding regional pollution differences and identifying locations requiring further investigation can be challenging.

This project addresses that challenge through structured data analysis and an interactive Power BI dashboard.

## Project Objectives
- Analyse concentrations of major air pollutants across India.
- Compare pollution levels across states and cities.
- Identify stations exceeding selected pollutant reference limits.
- Examine missing pollutant readings.
- Present findings through an interactive dashboard.

## Dataset Information
- Monitoring stations: 577
- Cities: 293
- States/UTs: 31
- Pollutants: 7
- Records: 4,039

**Pollutants analysed:** PM2.5, PM10, NO2, SO2, CO, OZONE and NH3.

**Data source:** Open Government Data (OGD) Platform India / CPCB air-quality dataset.

**Data limitation:** The dataset represents a single-time snapshot dated 24 November 2026, not a historical time series or a live AQI feed.

## Tools & Technologies
- Python – Data cleaning and exploratory data analysis
- MySQL – Data storage, SQL queries and analytical views
- Power BI – Interactive dashboard development
- DAX – Measures and analytical calculations

## Dashboard Pages

### 1. Air Quality Overview
Overall monitoring coverage, pollutant comparison and geographical pollution overview.

### 2. Pollutant Analysis
Comparison of pollutant concentrations, PM2.5 versus PM10 relationship, and PM2.5 concentration-band distribution.

### 3. State & City Rankings
Comparative analysis of states and cities based on average PM2.5 concentrations.

### 4. Pollution Compliance & Station Details
Reference-limit exceedance analysis, missing readings and
## Project Structure


India_Air_Quality_Intelligence/
│
├── Data/
│   ├── Raw/
│   │   └── air_quality_raw.csv
│   │
│   └── Processed/
│       ├── air_quality.db
│       ├── air_quality_cleaned.csv
│       └── air_quality_wide.csv
│
├── Notebook/
│   └── 01_data_inspection.ipynb
│
├── SQL/
│
├── Dashboard/
│   ├── India_Air_Quality.pbix
│   ├── Page_1_Overview.png
│   ├── Page_2_Pollutant_Analysis.png
│   ├── Page_3_State_City_Rankings.png
│   └── Page_4_Pollution_Compliance.png
│
└── README.md
```