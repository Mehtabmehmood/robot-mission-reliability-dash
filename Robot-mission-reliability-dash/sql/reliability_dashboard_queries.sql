-- Robot Mission Reliability Dashboard
-- SQL queries used during analysis and Power BI dashboard development

------------------------------------------------------------
-- PAGE 1: Reliability Overview
------------------------------------------------------------

-- Query 1: Overall mission execution KPI summary
SELECT
    COUNT(*) AS total_executions,
    SUM(CASE WHEN status_group = 'succeeded' THEN 1 ELSE 0 END) AS succeeded_executions,
    SUM(CASE WHEN status_group = 'failed' THEN 1 ELSE 0 END) AS failed_executions,
    ROUND(
        100.0 * SUM(CASE WHEN status_group = 'succeeded' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS success_rate_pct,
    ROUND(
        100.0 * SUM(CASE WHEN status_group = 'failed' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS failure_rate_pct,
    ROUND(AVG(duration_sec_clean), 2) AS avg_duration_sec
FROM executions_clean;

-- Query 2: Execution status breakdown
SELECT
    status_group,
    COUNT(*) AS execution_count,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM executions_clean), 2) AS pct_of_total
FROM executions_clean
GROUP BY status_group
ORDER BY execution_count DESC;

-- Query 3: Mission-level reliability summary
SELECT
    mission_name,
    execution_count,
    succeeded_count,
    failed_count,
    success_rate_pct,
    avg_duration_sec,
    failed_tasks
FROM mission_reliability_summary
ORDER BY failed_count DESC, execution_count DESC;

------------------------------------------------------------
-- PAGE 2: Failure Root Cause Analysis
------------------------------------------------------------

-- Query 4: Failure event type breakdown
SELECT
    log_type_normalized,
    COUNT(*) AS log_count
FROM execution_logs_clean
WHERE log_type_normalized IN ('nav_fail', 'disconnect', 'task_fail', 'mission_fail')
GROUP BY log_type_normalized
ORDER BY log_count DESC;

-- Query 5: Failure drivers by mission
SELECT
    mission_name,
    SUM(nav_fail_count) AS nav_fail_count,
    SUM(disconnect_count) AS disconnect_count,
    SUM(task_fail_count) AS task_fail_count,
    SUM(mission_fail_count) AS mission_fail_count
FROM execution_analysis_wide
GROUP BY mission_name
ORDER BY mission_fail_count DESC, nav_fail_count DESC;

------------------------------------------------------------
-- PAGE 3: Failed Task Analysis
------------------------------------------------------------

-- Query 6: Failed task frequency and duration analysis
SELECT
    task_id,
    status_group,
    COUNT(*) AS task_count,
    ROUND(AVG(duration_sec_clean), 2) AS avg_task_duration_sec,
    MAX(duration_sec_clean) AS max_task_duration_sec
FROM execution_tasks_clean
GROUP BY task_id, status_group
ORDER BY task_count DESC, avg_task_duration_sec DESC;