# Healthcare Operations Analysis

**End-to-end data pipeline**: Kaggle dataset → Cleaned & explored in Pandas → MySQL database → Power BI analytics dashboard

---

## Project Overview

This project analyzes a synthetic hospital operations dataset containing 500 records and 21 features to identify revenue patterns, patient complexity, provider workload, payer concentration, and operational performance.

**Dataset Source**: [Kaggle - Hospital Operations Dataset](https://www.kaggle.com/datasets/amitbakde/hospital-operations-dataset)

**Dataset Size:** 500 records | 498 unique case numbers | 12 months (Jan–Dec 2025) | 21 features | $8.52M total revenue

---

## Key Findings

### Revenue Drivers

- **Surgical cases generated 42.6% higher average revenue** than medical cases ($20,766 vs $14,567 per record).
- Medical cases generated slightly higher total revenue ($4.37M) than surgical cases ($4.15M) because of their higher volume.
- **Consultants generated the highest average revenue** among doctor types at $19,137 per record.
- **General Surgery generated the highest total specialty revenue** at $1.36M, followed by Orthopaedics at $1.33M.
- **Nephrology recorded the highest average specialty revenue** at $20,645 per record.
- **PureWin Insurance contributed 41.2% of total revenue** through 211 records, while TotalHealth generated the highest average revenue at $21,342 per record.

### Patient Complexity Patterns

- Consultants and GPs handled records with similar average CMI values of approximately 1.04 despite a large difference in workload.
- **Dr. Omar Khalid** handled 27 records and had the highest average CMI at approximately 1.06.
- **Family Medicine** had the highest average specialty CMI at approximately 1.06.
- **Self-Pay Corporate** had the highest average payer-level CMI at approximately 1.06, compared with 1.02 for Nextcare Insurance.
- CMI and revenue had a modest positive correlation of approximately 0.24.

### Length of Stay and Severity

- LOS and revenue had a strong positive correlation of approximately **0.77** in this dataset.
- Average revenue generally increased from short-stay to longer-stay records, although the pattern was not perfectly linear across every LOS value.
- Revenue and severity had almost no linear correlation at approximately **0.02**.
- Average LOS ranged from approximately **1.11 to 1.49 days** across severity levels when all case types were included.
- Case type strongly influenced LOS: outpatient records had zero LOS, day-care records had one-day LOS, and inpatient records had longer stays.

### Discharge Timing

- Discharge-time information was available for 262 of the 500 records.
- Of those records, **121 (46.2%)** were marked as discharged before noon and **141 (53.8%)** were marked as not discharged before noon.
- Discharge-time records were present across inpatient, day-care, and outpatient cases.

---

## Dashboard

<img width="1311" height="735" alt="Healthcare Operations Analysis Dashboard" src="https://github.com/user-attachments/assets/526ced53-6cd7-4fb4-9317-0eb2f3157c59" />

> **Note:** The notebook and Power BI template were built using an earlier version of the dataset containing `Date` and `BirthYear` columns. The current Kaggle version uses `Month` and `DOB`, so the source columns must be aligned before rerunning the complete workflow.

---

## Technical Stack

| Layer | Tool | Purpose |
|-------|------|---------|
| **Data Exploration** | Python, Pandas | Data inspection, cleaning, transformation, and correlation analysis |
| **Data Pipeline** | SQLAlchemy, PyMySQL | Transferring the prepared dataframe into MySQL |
| **Database** | MySQL | Storing and querying the healthcare data |
| **Analytics** | SQL | Aggregation and analysis across operational dimensions |
| **Visualization** | Power BI | Interactive dashboard and stakeholder reporting |

---

## Insights

### Revenue and Services

1. Surgical records generated considerably higher average revenue, while medical records generated slightly higher total revenue because of their larger volume.
2. General Surgery and Orthopaedics were the largest specialties by total revenue.
3. Nephrology had the highest average revenue per record.
4. PureWin represented the largest revenue concentration among insurance payers.

### Provider and Patient Complexity

1. Provider workload did not necessarily correspond with average patient complexity.
2. Family Medicine and Dr. Omar Khalid had the highest average CMI, although both were based on relatively small record counts.
3. Severity had little direct relationship with revenue in this generated dataset.

### Length of Stay

1. LOS and revenue were strongly associated, but this relationship was heavily influenced by case type.
2. The available data cannot establish whether longer stays caused higher revenue.
3. Cost and outcome information would be required to evaluate whether longer stays were operationally beneficial or inefficient.

---

### Data Limitations

- The dataset is synthetically generated and does not represent a real hospital.
- The analysis contains 500 records but only 498 unique case numbers.
- No separate patient identifier is available.
- Revenue is provided without cost data, preventing profitability analysis.
- Clinical outcomes, complications, readmissions, staffing, and occupancy data are unavailable.
- Discharge-time completeness varies across case types.
- Relationships in the data should not be interpreted as causal.

---

## Skills Demonstrated

- Python and Pandas for data exploration and cleaning
- MySQL and SQL for operational analysis
- Power BI for dashboard development
- Revenue, CMI, LOS, payer, provider, and specialty analysis
- Data validation and interpretation
- Identifying limitations and avoiding causal overclaims
