-- Team-level efficiency summary

SELECT
    e.team,
    COUNT(s.shift_id)           AS total_shifts,
    ROUND(SUM(s.planned_hours)::numeric, 2) AS total_planned_hrs,
    ROUND(SUM(s.actual_hours)::numeric,  2) AS total_actual_hrs,
    ROUND(SUM(s.overtime_hours)::numeric, 2) AS total_overtime_hrs,
    ROUND(SUM(s.idle_hours)::numeric,     2) AS total_idle_hrs,
    ROUND(SUM(s.overtime_cost)::numeric,  2) AS overtime_cost,
    ROUND(SUM(s.idle_cost)::numeric,      2) AS idle_cost,
    ROUND(SUM(s.leakage_cost)::numeric,   2) AS total_leakage,
    ROUND(SUM(s.total_cost)::numeric,     2) AS total_cost,
    ROUND(SUM(s.leakage_cost) / NULLIF(SUM(s.total_cost), 0) * 100, 1) AS leakage_pct
FROM ops.fact_shifts_enriched s
JOIN ops.dim_employee e ON s.employee_id = e.employee_id
GROUP BY e.team
ORDER BY total_leakage DESC;
