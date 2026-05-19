-- Calculate overtime, idle hours, and cost leakage per shift

CREATE TABLE ops.fact_shifts_enriched AS
SELECT
    s.*,
    GREATEST(s.actual_hours - s.planned_hours, 0)  AS overtime_hours,
    GREATEST(s.planned_hours - s.actual_hours, 0)  AS idle_hours,
    LEAST(s.actual_hours, s.planned_hours) * e.hourly_cost AS regular_cost,
    GREATEST(s.actual_hours - s.planned_hours, 0) * e.hourly_cost * 1.5 AS overtime_cost,
    GREATEST(s.planned_hours - s.actual_hours, 0) * e.hourly_cost       AS idle_cost,
    (LEAST(s.actual_hours, s.planned_hours) * e.hourly_cost)
        + (GREATEST(s.actual_hours - s.planned_hours, 0) * e.hourly_cost * 1.5) AS total_cost,
    (GREATEST(s.actual_hours - s.planned_hours, 0) * e.hourly_cost * 1.5)
        + (GREATEST(s.planned_hours - s.actual_hours, 0) * e.hourly_cost) AS leakage_cost
FROM ops.fact_shifts s
JOIN ops.dim_employee e ON s.employee_id = e.employee_id;
