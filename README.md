# India Air Quality Intelligence & Decision Support System

An End-to-End Data Analytics Project using Python, MySQL, and Power BI.

## Project Overview

India Air Quality Intelligence is an end-to-end data analytics project focused on analysing air pollutant concentrations across Indian states and cities.

The project combines data inspection, cleaning, exploratory data analysis, SQL-based analysis, and interactive Power BI visualizations to identify pollution hotspots, compare pollutant concentrations, examine reference-limit exceedances, and highlight gaps in monitoring data.

The objective is to transform raw air-quality monitoring data into meaningful insights that can support data-driven investigation and decision-making.

## Business Problem

Air-quality monitoring generates large volumes of data across multiple monitoring stations. However, identifying regional pollution patterns, comparing pollutant concentrations, and locating stations that require further investigation can be challenging.

This project addresses these challenges by organizing raw monitoring data, performing structured analysis, and presenting the findings through an interactive business intelligence dashboard.

## Project Objectives

- Analyse major air pollutants across India.
- Compare pollutant concentrations across states and cities.
- Identify monitoring stations with readings above selected pollutant reference limits.
- Examine missing pollutant readings and data completeness.
- Build an interactive Power BI dashboard for analytical decision support.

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

**Data Source:** Open Government Data (OGD) Platform India / Central Pollution Control Board (CPCB).

**Data Snapshot:** 24 November 2026, 17:00:00.

**Important:** The dataset represents a single-time snapshot. It is not a historical time series or a live AQI feed.

## Data Processing Workflow

1. **Raw Data Collection:** Preserved the original air-quality dataset.
2. **Data Inspection:** Examined the dataset structure, columns, missing values, and duplicate records using Python.
3. **Data Cleaning:** Processed and prepared the dataset for analysis.
4. **Data Transformation:** Converted pollutant records from long format to wide format for station-level analysis.
5. **Database Management:** Used MySQL for structured data management and SQL-based analysis.
6. **Exploratory Analysis:** Examined pollutant distributions, regional variations, and missing readings.
7. **Data Visualization:** Developed an interactive four-page Power BI dashboard using DAX measures.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data inspection, cleaning, and EDA |
| Pandas | Data manipulation and transformation |
| MySQL | Database management and SQL analysis |
| Power BI | Interactive dashboard development |
| DAX | Measures and analytical calculations |
| SQLite | Local database file included in the repository |

## Power BI Dashboard

The dashboard consists of four analytical pages.

### Page 1 – Air Quality Overview

- Overall monitoring coverage through key performance indicators.
- State-level pollution overview.
- Pollutant concentration comparison.
- PM2.5 concentration distribution.
- Key findings and insights.

### Page 2 – Pollutant Analysis

- Average pollutant concentration comparison.
- PM2.5 vs PM10 relationship analysis.
- PM2.5 concentration-band distribution.
- Pollutant-specific analytical indicators.

### Page 3 – State & City Rankings

- Top 10 states by average PM2.5 concentration.
- Bottom 10 states by average PM2.5 concentration.
- Top 10 cities by average PM2.5 concentration.
- State and city-level pollution summary.

### Page 4 – Pollution Compliance & Station Details

- PM2.5 and PM10 reference-limit exceedance screening.
- State-wise comparison of stations exceeding selected reference limits.
- PM2.5 reading status distribution, including missing readings.
- Detailed station-level pollution analysis to identify locations requiring further investigation.

## Key Findings

- The average PM2.5 concentration across available station-level readings is approximately **115.49 µg/m³** in the analysed snapshot.
- Pollutant concentrations vary across states and cities.
- Station-level analysis identifies locations with readings above selected pollutant reference limits.
- Missing pollutant readings highlight gaps in monitoring data completeness.

## Recommendations

- Prioritise locations with high pollutant concentrations for further investigation.
- Improve monitoring data completeness at stations with missing readings.
- Conduct regular air-quality monitoring to understand long-term pollution patterns.
- Use pollutant-specific analysis to support targeted investigation and monitoring decisions.

## Repository Files

| File | Description |
|---|---|
| `01_data_inspection.py` | Python data inspection and analysis script |
| `AQI_Dashboard.pbix` | Interactive Power BI dashboard |
| `Dashboard_Walkthrough.mp4` | Dashboard walkthrough video |
| `air_quality_analysis_queries.sql` | SQL analysis queries |
| `air_quality_raw.csv` | Original dataset |
| `air_quality_cleaned.csv` | Cleaned dataset |
| `air_quality_wide.csv` | Transformed wide-format dataset |
| `air_quality.db` | SQLite database file |
| `Page_1_Overview.png` | Dashboard Page 1 screenshot |
| `Page_2_Pollutant_Analysis.png` | Dashboard Page 2 screenshot |
| `Page_3_State_City.png` | Dashboard Page 3 screenshot |
| `Page_4_Compliance.png` | Dashboard Page 4 screenshot |

## Project Structure

```text
India-Air-Quality-Intelligence/
│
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
```

## Important Methodological Notes

- Selected pollutant reference limits are used for analytical screening only. The exceedance analysis should not be interpreted as a formal regulatory compliance assessment.
- PM2.5 concentration bands are analytical categories used for visualization and are not official AQI classifications.
- The dataset represents a single-time snapshot; therefore, this project does not claim historical trends, long-term pollution predictions, or measured pollution reduction.
- Missing pollutant readings are treated as data gaps and should not be interpreted as zero concentration.

## Author

**Himanshu Vats**

B.Tech – Computer Science Engineering (AIML)

Areas of Interest: Data Analytics | Business Intelligence | Data Science
