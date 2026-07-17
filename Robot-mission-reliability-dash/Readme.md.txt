# Robot Mission Reliability Dashboard
### SQL + Power BI Operational Analytics Project

## Project Overview
This project analyses robot mission execution data to identify mission reliability issues, failure patterns, and task-level execution problems using SQL and Power BI.

The aim of the project was to transform raw mission execution data into a structured dashboard that answers questions such as:

- How reliable are robot mission executions overall?
- Which missions fail most frequently?
- What failure event types occur most often?
- Which tasks fail repeatedly or take the longest before failing?
- What operational insights can be derived to improve mission performance?

This project was built as a portfolio case study to demonstrate SQL analysis, KPI development, dashboard design, and analytical storytelling using robotics / mission execution data.

## Tools & Technologies
- SQL (SQLite)
- DB Browser for SQLite
- Power BI
- CSV / data export workflows
- DAX measures
- Data cleaning and KPI design
- Operational analytics and dashboarding

## Dataset
The project uses a cleaned robot mission execution dataset containing information on:
- mission executions
- execution status (failed, running, succeeded, canceled)
- mission names
- execution durations
- execution logs and failure events
- task execution records
- navigation / mission / task failure signals

The cleaned database used for the analysis was:

`webcontrol_cleaned.db`

## Project Objectives
### 1) Reliability Overview
Provide a high-level view of mission execution performance, including:
- total executions
- success and failure counts
- success / failure rates
- average execution duration
- status distribution
- missions with the highest failed executions

### 2) Failure Root Cause Analysis
Identify the most common failure event types and understand which missions are most affected by:
- navigation failures
- mission failures
- task failures
- disconnect events

### 3) Failed Task Analysis
Investigate which task steps fail most frequently and which failed tasks take the longest before failing.

---

# Dashboard Structure

## Page 1 – Reliability Overview
 
This page provides a high-level summary of robot mission execution performance.
![Page 1 - Reliability Overview](screenshots/Reliability%20Overview.png)

### KPIs
- Total Executions
- Succeeded Executions
- Failed Executions
- Success Rate %
- Failure Rate %
- Average Duration Sec
- Running Executions

### Visuals
- Execution Status Breakdown
- Top Missions by Failed Executions
  
## Page 2 – Failure Root Cause Analysis
This page investigates failure event types and the missions most affected by them.
![Page 2 - Failure Root Cause Analysis](screenshots/Failure%20Analysis.png)


### Visuals
- Failure Event Type Breakdown
- Failure Drivers by Mission
  
## Page 3 – Failed Tasks
This page focuses on task-level failure behaviour.
![Page 3 - Failed Tasks](screenshots/Failed%20tasks.png)

### Visuals
- Most Frequently Failed Tasks
- Longest Failed Tasks
  
# Skills Demonstrated
- SQL querying and aggregation
- KPI development and validation
- Power BI dashboard design
- DAX measure creation
- mission and task-level performance analysis
- failure trend analysis
- root-cause investigation
- analytical storytelling using operational data

# Repository Structure
```text
robot-mission-reliability-dashboard/
│
├── README.md
├── data/
├── dashboard/
├── screenshots/
└── sql/
    └── reliability_dashboard_queries.sql
