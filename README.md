# Healthcare Operations Analysis

**End-to-end data pipeline**: Kaggle dataset → Cleaned & explored in Pandas → MySQL database → Power BI analytics dashboard

---

## Project Overview

This project analyzes a Kaggle hospital operations dataset (500 cases, 21 dimensions) to identify revenue drivers, patient complexity patterns, and provider efficiency metrics. The analysis reveals actionable insights about how case complexity (CMI), patient type, and procedural mix influence hospital revenue and resource allocation.

**Dataset Source**: [Kaggle - Hospital Operations Dataset](https://www.kaggle.com/datasets/amitbakde/hospital-operations-dataset)

**Dataset Size:** 500 patient cases | 12 months (Feb 2025 - Nov 2025) | 21 features | ~$4.5M total revenue

---

## Key Findings

### Revenue Drivers
- **Surgical cases are 3% more revenue-dense** than medical cases despite lower volume (Surgical avg: $20,750/case vs Medical: $14,567/case)
- **Consultants generate highest avg revenue** per patient ($15,100), despite lower caseload than Specialists
- **General Surgery specialty dominates** ($1.36M total, $19,386/case), followed by Orthopedic Surgery ($19,071/case)
- **PureWin Insurance** contributes 31% of total revenue (211 cases, $3.51M), but **TotalHealth has highest per-case value** ($16,880/case)

### Patient Complexity Patterns
- **Case complexity (CMI) doesn't align with workload**: Consultants and GPs handle similar avg CMI (1.04) despite 3.5x patient volume difference (204 vs 58)
- **Dr. Omar Khalid** manages fewest patients but **highest avg CMI** (1.16)—indicator of specialized, complex caseload
- **Family Medicine specialty** (27 cases) has **highest avg CMI** (1.12), suggesting concentration of complex cases despite low volume
- **Self-Pay Corporate patients have 4% higher complexity** (avg CMI 1.06) vs Nextcare (1.02), despite smaller volume

### Length of Stay (LOS) Reality Check
- **LOS is NOT a complexity proxy**: Average LOS stays flat at ~2 days regardless of severity level
- **Outpatients have 0 LOS** even at highest severity, confirming case_type is the primary driver (IP vs OP)
- **Longer stays ≠ higher revenue**: Highest LOS categories (8+ days) show **lower avg revenue** than 2-4 day cases
  - *Implication*: Length of stay may indicate complications/inefficiency, not value

### Discharge Efficiency
- **262/500 records** have discharge timing data (only inpatients)
- **52% discharged before noon**, suggesting operational maturity in morning discharge protocols (reduces turnaround)

---

## Dashboard

<img width="1311" height="735" alt="Screenshot (311)" src="https://github.com/user-attachments/assets/526ced53-6cd7-4fb4-9317-0eb2f3157c59" />

## Technical Stack

| Layer | Tool | Purpose |
|-------|------|---------|
| **Data Ingestion** | Python (Pandas) | CSV parsing, cleaning, exploration |
| **Data Pipeline** | SQLAlchemy + PyMySQL | Secure credential handling, bulk load to MySQL |
| **Database** | MySQL | Normalized schema, indexed queries |
| **Analytics** | SQL | Dimensional analysis, aggregations, correlation |
| **Visualization** | Power BI | Interactive dashboards, stakeholder reporting |

---

## How to Use This Repository

1. **EDA & Data Cleaning**: `info-about-hospital.ipynb` — See the full data exploration, missing value handling, and feature engineering logic
2. **SQL Queries**: Review individual `.sql` files for specific analytical questions (CMI patterns, revenue drivers, LOS correlation, etc.) — each file contains documented insights
3. **Database Schema**: `healthcareOperations.sql` — Reference schema for normalization and indexing strategy
4. **Dashboard**: `healthcare_op_dashboard.pbix` — Open in Power BI for interactive exploration by doctor, specialty, payer, and date range
5. **Key Findings**: See "Key Findings" section above for high-level takeaways and business implications

---

## Insights & Recommendations

### For Hospital Operations
1. **Prioritize Surgical Services**: Higher revenue per case justifies investment. Consider capacity expansion.
2. **Monitor LOS Outliers**: 8+ day stays correlate with lower revenue—investigate root causes (complications, billing delays, discharge planning gaps).
3. **Consultant Utilization**: Consultants drive highest avg revenue but handle fewest cases—consider referral pathways to increase volume.
4. **Family Medicine & Nephrology**: Both show high CMI/complexity but lower total revenue—opportunity for premium pricing or case bundling.

### For Revenue Cycle Management
1. **Insurance Payer Negotiation**: PureWin dominates volume; TotalHealth dominates per-case value. Differentiate contracts by payer mix.
2. **Self-Pay Strategy**: Self-Pay Corporate has highest CMI (1.06) but limited volume (27 cases). Consider targeted outreach.

### For Further Analysis
- **Seasonal trends**: Explore Feb–Nov data for demand forecasting (staff scheduling)
- **Doctor performance**: Efficiency metrics (cases/month, avg revenue, complexity blend) for incentive programs
- **Discharge timing**: 52% morning discharge rate—is this by design or bottleneck? Track by specialty/doctor.

---

## Limitations & Next Steps

### Data Limitations
- **12-month snapshot**: No multi-year trend analysis for seasonality, growth, or structural changes
- **Dummy dataset**: Generated data; real hospital data would include complications, readmissions, quality metrics
- **No cost data**: Revenue without cost data limits profitability analysis

### Next Steps
1. **Predictive modeling**: Build LOS prediction model using features (severity, specialty, age, payer)
2. **Cohort analysis**: Track patient outcomes over time (readmissions within 30 days, etc.)
3. **Time-series forecasting**: Forecast revenue/demand for next quarter using historical trends
4. **Sentiment analysis**: If discharge feedback data available, correlate satisfaction with LOS/revenue

---

## Contact & Attribution

This project demonstrates:
- **Data pipeline architecture** (CSV → Pandas → MySQL → BI)
- **SQL analytics** (dimensional analysis, correlation investigation)
- **Business acumen** (recognizing revenue drivers, operational bottlenecks)
- **Communication** (documented insights, strategic recommendations)

---

## 🤝 Questions or Suggestions?

Found a better approach? Spotted an insight? Open an issue or reach out. Happy to discuss.
