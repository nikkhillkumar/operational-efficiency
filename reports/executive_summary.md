# Executive Summary – Operational Efficiency & Cost Leakage Analytics

## Overview

This project analyses workforce scheduling and productivity data across 5 operational
teams (80 employees, 3 months) to identify where time and money are leaking.

Cost leakage comes from two sources: overtime (actual hours exceed planned, charged at 1.5x)
and idle time (planned hours not worked, still paid). The goal is to quantify both,
identify the worst-affected teams, and provide actionable recommendations.

---

## Data

- **80 employees** across Ops, Support, Sales Ops, Fulfilment, Back Office
- **~4,600 shifts** across Oct–Dec 2025
- **~8,500 task records** linked to shifts
- Roles: Associate, Senior Associate, Team Lead (with realistic UK hourly rates)

---

## Key Findings

### Cost Leakage Summary

| Metric | Value |
|---|---|
| Total overtime cost | ~£39,600 |
| Total idle cost | ~£25,700 |
| **Total leakage** | **~£65,300** |
| Total payroll spend | ~£350,000+ |
| Leakage as % of payroll | ~18% |

### Leakage by Team

| Team | Leakage Driver | Notes |
|---|---|---|
| Ops | Overtime | Highest absolute leakage |
| Fulfilment | Overtime (month-end spike) | Scheduling issue at period end |
| Support | Mixed | Moderate overtime and idle |
| Back Office | Idle time | Understaffed certain shifts |
| Sales Ops | Lower overall | Fewer shifts, more flexible |

### Productivity

- Senior Associates have the highest tasks-per-hour across most teams
- Night shifts are ~8% less productive than Morning shifts
- Audits and Backlog Cleanup are the most time-intensive task types

### Overtime Drivers (Regression)

- **Planned hours** is the strongest predictor — longer planned shifts run over more
- **Team** (Fulfilment specifically) is the second strongest driver
- **Day of week** — weekends generate more overtime across all teams

---

## Recommendations

1. **Fulfilment month-end scheduling** — add buffer capacity in the last week of each month
   to absorb demand peaks without overtime
2. **Weekend staffing review** — weekend overtime is consistent across teams;
   consider adjusted contracts or staggered shifts
3. **Back Office idle time** — review shift patterns; some shifts appear over-planned
   relative to actual workload
4. **Target: 20% overtime reduction in Fulfilment** — estimated saving of £2,000+ per quarter

---

## Tools

Python (Pandas, NumPy, Scikit-learn, Matplotlib, Seaborn), SQL, Power BI
