-- Operational Efficiency & Cost Leakage Analytics
-- Schema setup

CREATE SCHEMA IF NOT EXISTS ops;

CREATE TABLE ops.dim_employee (
    employee_id             VARCHAR(10) PRIMARY KEY,
    team                    VARCHAR(20),
    role                    VARCHAR(20),
    hourly_cost             FLOAT,
    contract_hours_per_week FLOAT
);

CREATE TABLE ops.dim_date (
    date        DATE PRIMARY KEY,
    year        INT,
    month       INT,
    month_name  VARCHAR(15),
    week_num    INT,
    day         INT,
    day_name    VARCHAR(15),
    is_weekend  INT
);

CREATE TABLE ops.dim_task_type (
    task_type          VARCHAR(20) PRIMARY KEY,
    complexity_factor  FLOAT
);

CREATE TABLE ops.fact_shifts (
    shift_id      VARCHAR(15) PRIMARY KEY,
    employee_id   VARCHAR(10),
    date          DATE,
    shift_type    VARCHAR(10),
    planned_hours FLOAT,
    actual_hours  FLOAT,
    FOREIGN KEY (employee_id) REFERENCES ops.dim_employee(employee_id),
    FOREIGN KEY (date)        REFERENCES ops.dim_date(date)
);

CREATE TABLE ops.fact_tasks (
    task_id          VARCHAR(15) PRIMARY KEY,
    employee_id      VARCHAR(10),
    date             DATE,
    task_type        VARCHAR(20),
    tasks_completed  INT,
    FOREIGN KEY (employee_id) REFERENCES ops.dim_employee(employee_id),
    FOREIGN KEY (date)        REFERENCES ops.dim_date(date),
    FOREIGN KEY (task_type)   REFERENCES ops.dim_task_type(task_type)
);
