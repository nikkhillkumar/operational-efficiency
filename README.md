# Operational Efficiency & Cost Leakage Analytics

Identifies where time and money leak in daily operations through overtime,
underutilised capacity, and productivity gaps across 5 workforce teams.

---

## Project Structure

```
operational-efficiency/
├── notebooks/
│   ├── 1_data_generation.ipynb          # generate synthetic workforce data
│   ├── 2_cost_efficiency_analysis.ipynb # overtime, idle time, cost leakage, productivity
│   └── 3_variance_benchmarking.ipynb    # benchmarking vs average, regression on overtime drivers
├── data_processed/
│   ├── DimEmployee.csv
│   ├── DimDate.csv
│   ├── DimTaskType.csv
│   ├── FactShifts.csv
│   ├── FactTasks.csv
│   ├── FactShiftsEnriched.csv       # output of notebook 2
│   ├── TeamEfficiencySummary.csv    # output of notebook 2
│   ├── EmployeeLeakage.csv          # output of notebook 2
│   └── DailyProductivity.csv        # output of notebook 2
├── sql/
│   ├── 01_schema.sql
│   ├── 02_cost_metrics.sql
│   ├── 03_team_summary.sql
│   └── 04_productivity.sql
├── reports/
│   └── executive_summary.md
└── requirements.txt
```

---

## What This Project Does

**1. Data Generation (Notebook 1)**

Generates a realistic 3-month workforce dataset (Oct–Dec 2025) with 80 employees
across 5 teams. Shifts include planned vs actual hours with realistic overtime patterns
— Fulfilment gets month-end spikes, weekends generate more overtime, and there's
occasional early leave/absence noise.

**2. Cost & Efficiency Analysis (Notebook 2)**

The core analysis notebook:
- Calculates overtime hours, idle hours, and the cost of each per shift
- Summarises leakage by team and by month
- Builds a daily productivity table (complexity-weighted tasks per hour)
- Produces charts showing leakage breakdown and productivity by team
- Identifies the top employees by leakage cost

**3. Variance Analysis & Benchmarking (Notebook 3)**

- Compares each team's leakage % against the company average
- Breaks down overtime by day of week and shift type
- Runs a linear regression to identify which factors predict overtime
- Provides a summary of key findings and recommendations

---

## How to Run

1. Install dependencies: `pip install -r requirements.txt`
2. Open Jupyter: `jupyter notebook`
3. Run notebooks in order: 1 → 2 → 3
   - Notebook 1 regenerates the data (or skip it — the CSVs are already in `data_processed/`)
   - Notebook 2 requires the outputs of notebook 1
   - Notebook 3 requires the outputs of notebook 2

---

## Tech Stack

| Area | Tools |
|---|---|
| Data generation & analysis | Python, Pandas, NumPy |
| Machine learning | Scikit-learn (Linear Regression) |
| Visualisation | Matplotlib, Seaborn |
| Dashboard | Power BI |
| Schema | SQL |
