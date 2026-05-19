-- Productivity: complexity-weighted tasks per actual hour worked

SELECT
    e.team,
    e.role,
    s.employee_id,
    ROUND(SUM(t.tasks_completed * tt.complexity_factor) /
          NULLIF(SUM(sh.actual_hours), 0), 2) AS weighted_tasks_per_hour,
    SUM(t.tasks_completed) AS total_tasks
FROM ops.fact_tasks t
JOIN ops.dim_task_type tt   ON t.task_type   = tt.task_type
JOIN ops.fact_shifts sh     ON t.employee_id = sh.employee_id AND t.date = sh.date
JOIN ops.dim_employee e     ON t.employee_id = e.employee_id
GROUP BY e.team, e.role, s.employee_id
ORDER BY weighted_tasks_per_hour DESC;
