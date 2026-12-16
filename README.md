# Manufacturing Defect & Production Analysis

An end-to-end data analysis project exploring 3,240 manufacturing records to identify production factors associated with high defect status using Python, MySQL, and Power BI.

## Key Findings

- **Maintenance Threshold:** Records with 11+ weekly maintenance hours show a 95.6% high-defect rate, compared with 69.9% for records below 11 hours. A sharp increase occurs between 10 and 11 hours.
- **Conditional Volume Effect:** Higher production volume is associated with an increase in the high-defect rate from 61.8% to 79.3%, but only when maintenance hours are below 11 per week.
- **Limited Relationships Elsewhere:** Supplier quality, delivery delay, downtime, and energy-related variables show relatively weak relationships with defect status.

## Dashboard

### Overview
![Overview](dashboard/overview.png)

### Defect Drivers
![Defect Drivers](dashboard/defect_drivers.png)

## Tools & Technologies

- **Python:** pandas, NumPy, matplotlib, seaborn
- **Database & SQL:** MySQL 8.0, MySQL Workbench
- **Data Visualization:** Microsoft Power BI, DAX

## Dataset

**Source:** [Predicting Manufacturing Defects Dataset – Kaggle](https://www.kaggle.com/datasets/rabieelkharoua/predicting-manufacturing-defects-dataset)

- **Records:** 3,240
- **Features:** 16 input features
- **Target Variable:** `DefectStatus` (0 = Low Defect, 1 = High Defect)
- **Total Columns:** 17

The dataset covers production volume, production cost, supplier quality, maintenance hours, downtime, energy consumption, and other manufacturing metrics.

Approximately 84% of records belong to the High Defect class, indicating an imbalanced target distribution.

## Workflow

1. **Python – Data Preparation & EDA**
   - Data understanding and cleaning
   - Exploratory Data Analysis (EDA)
   - Statistical analysis and threshold investigation

2. **MySQL – Data Validation & SQL Analysis**
   - Data import and validation
   - Cross-validation of row counts and averages against Python results
   - Analysis using CASE WHEN, CTEs, and Window Functions (LAG)

3. **Power BI – Dashboard Development**
   - KPI cards and DAX measures
   - Interactive slicers
   - Heatmap matrix
   - Interactive dashboard with two report pages

4. **Business Insights**
   - Identify key production factors associated with defect status
   - Develop actionable recommendations
   - Document findings and limitations in [Business Insights & Recommendations](insights/business_insights.md)

## Business Recommendations

1. Investigate potential root causes in machines requiring more than 11 maintenance hours per week.
2. Strengthen quality monitoring during high-volume production runs, particularly when maintenance hours are below 11 per week.
3. Collect additional operational data, including machine ID, production date, shift, and defect type, to support more detailed root-cause and time-series analysis.

## Limitations

- The target variable is imbalanced, with approximately 84% of records classified as High Defect.
- Correlations are relatively weak (|r| ≤ 0.30).
- Findings represent associations, not causal relationships. High maintenance hours may be a consequence of existing machine problems rather than their cause.
- The dataset appears synthetic, so findings should be considered illustrative rather than directly representative of real-world manufacturing operations.

## Project Structure

```text
Manufacturing_Defect_Production_Analysis
│
├── data
│   ├── manufacturing_defect_dataset.csv
│   └── manufacturing_defect_clean.csv
│
├── python
│   └── manufacturing_defect_analysis.ipynb
│
├── sql
│   ├── 01_create_table.sql
│   ├── 02_validation.sql
│   └── 03_analysis.sql
│
├── powerbi
│   └── manufacturing_defect_dashboard.pbix
│
├── dashboard
│   ├── overview.png
│   └── defect_drivers.png
│
├── insights
│   └── business_insights.md
│
└── README.md
```

---

## Author

**Chanakan Angyan (MAYSA)**

Bachelor of Science in Computer Science


**Skills:** Python | SQL | Power BI 

**GitHub:** [Chanakan-Angyan](https://github.com/Chanakan-Angyan)

**LinkedIn:** [Chanakan Angyan](https://www.linkedin.com/in/chanakan-angyan/)