# India Air Quality Intelligence & Decision Support System

An End-to-End Data Analytics Project using Python, MySQL, and Power BI.

## Project Overview

India Air Quality Intelligence is a data analytics project designed to analyse air pollutant concentrations across Indian states and cities.

The project uses data cleaning, exploratory data analysis, SQL-based data management, and interactive Power BI visualizations to identify pollution hotspots, compare pollutant levels, examine reference-limit exceedances, and highlight missing monitoring readings.

## Business Problem

Air-quality monitoring generates large amounts of data across multiple stations. However, identifying regional pollution patterns, comparing pollutant concentrations, and locating stations requiring further investigation can be challenging.

This project addresses these challenges by transforming raw monitoring data into structured analysis and an interactive business intelligence dashboard.

## Project Objectives

- Analyse major air pollutants across India.
- Compare pollution concentrations across states and cities.
- Identify stations exceeding selected pollutant reference limits.
- Analyse missing pollutant readings.
- Develop an interactive Power BI dashboard for decision support.

## Dataset Information

| Description | Details |
|---|---:|
| Total Records | 4,039 |
| Monitoring Stations | 577 |
| Cities | 293 |
| States/UTs | 31 |
| Pollutants | 7 |

### Pollutants Analysed

- PM2.5
- PM10
- NO2
- SO2
- CO
- OZONE
- NH3

**Data Source:** Open Government Data (OGD) Platform India / CPCB air-quality dataset.

**Data Note:** The dataset represents a single-time snapshot dated 24 November 2026. It is not a historical time series or a live AQI feed.

## Data Processing Workflow

1. **Raw Data Collection:** Preserved the original air-quality dataset.
2. **Data Inspection:** Examined dataset structure, columns, missing values, and duplicate records using Python.
3. **Data Cleaning:** Prepared the cleaned dataset for analysis.
4. **Data Transformation:** Converted pollutant records from long format to wide format for station-level analysis.
5. **Database Management:** Stored and analysed structured data using MySQL.
6. **Data Visualization:** Developed an interactive four-page Power BI dashboard.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data inspection, cleaning and EDA |
| Pandas | Data manipulation and transformation |
| MySQL | Database management and SQL analysis |
| Power BI | Interactive dashboard development |
| DAX | Measures and analytical calculations |

## Power BI Dashboard

The dashboard contains four analytical pages.

### Page 1 – Air Quality Overview
- Overall monitoring coverage.
- State-level pollution overview.
- Pollutant concentration comparison.
- Key findings and insights.

### Page 2 – Pollutant Analysis
- Average pollutant concentration comparison.
- PM2.5 vs PM10 relationship.
- PM2.5 concentration-band distribution.

### Page 3 – State & City Rankings
- Top 10 states by average PM2.5.
- Bottom 10 states by average PM2.5.
- Top 10 cities by average PM2.5.
- State and city pollution summary.

### Page 4 – Pollution Compliance & Station Details
- PM2.5 and PM10 reference-limit exceedance analysis & Station-level pollution analysis to highlight locations requiring further investigation.
- State-wise exceedance comparison.
- PM2.5 reading status distribution.
- Detailed station-level analysis.

## Key Findings

- Average PM2.5 concentration is approximately 115.49 µg/m³ in the analysed snapshot.
- Pollution concentrations vary across states and cities.
- Station-level analysis identifies locations with readings above selected reference limits.
- Missing pollutant readings highlight opportunities to improve monitoring data completeness.

## Recommendations

- Prioritise high-concentration locations for further investigation.
- Strengthen monitoring coverage at locations with missing readings.
- Conduct regular air-quality monitoring to understand long-term pollution patterns.
- Use pollutant-specific analysis to support targeted interventions.

## Repository Files

| File | Description |
|---|---|
| `01_data_inspection.py` | Uploaded data inspection file |
| `AQI_Dashboard.pbix` | Power BI dashboard |
| `Dashboard_Walkthrough.mp4` | Dashboard presentation video |
| `air_quality_analysis_queries.sql` | SQL analysis queries |
| `air_quality_raw.csv` | Original dataset |
| `air_quality_cleaned.csv` | Cleaned dataset |
| `air_quality_wide.csv` | Transformed wide-format dataset |
| `air_quality.db` | SQLite database file |
| `Page_1_Overview.png` | Dashboard Page 1 screenshot |
| `Page_2_Pollutant_Analysis.png` | Dashboard Page 2 screenshot |
| `Page_3_State_City.png` | Dashboard Page 3 screenshot |
| `Page_4_Compliance.png` | Dashboard Page 4 screenshot |

## Important Methodological Note

The selected reference limits are used for analytical screening and should not be interpreted as a formal regulatory compliance assessment or official AQI classification.

The dataset is a single-time snapshot; therefore, this project does not claim historical trends, long-term pollution predictions, or measured pollution reduction.

## 📁 Project Structure

```text
India-Air-Quality-Intelligence/
├── 01_data_inspection.py
├── AQI_Dashboard.pbix
├── Dashboard_Walkthrough.mp4
├── Page_1_Overview.png
├── Page_2_Pollutant_Analysis.png
├── Page_3_State_City.png
├── Page_4_Compliance.png
├── README.md
├── air_quality.db
├── air_quality_analysis_queries.sql
├── air_quality_cleaned.csv
├── air_quality_raw.csv
└── air_quality_wide.csv
## Author

**Himanshu Vats**

B.Tech – Computer Science Engineering (AIML)

Areas of Interest: Data Analytics | Business Intelligence | Data Science
