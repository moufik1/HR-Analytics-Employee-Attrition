# HR Analytics: Employee Attrition Analysis

## Overview

Employee attrition is a critical challenge for organizations as it increases recruitment costs, impacts productivity, and disrupts team performance.

This project analyzes employee data to identify the key factors associated with employee turnover and provide actionable recommendations that can help improve employee retention.

The analysis was performed using SQL Server, Python, and Power BI.

---

## Business Problem

Organizations need to understand why employees leave and which factors contribute most to attrition.

The objective of this project is to:

* Measure the overall attrition rate.
* Identify departments and job roles with the highest turnover.
* Analyze the impact of overtime on attrition.
* Investigate the relationship between salary, work-life balance, job satisfaction, and employee retention.
* Provide business recommendations to reduce employee turnover.

---

## Dataset

**Dataset:** IBM HR Analytics Employee Attrition Dataset

### Dataset Summary

* 1,470 Employees
* 35 Features
* No Missing Values
* No Duplicate Employee Records

### Key Features

* Age
* Department
* JobRole
* MonthlyIncome
* OverTime
* JobSatisfaction
* WorkLifeBalance
* YearsAtCompany
* TotalWorkingYears
* Attrition

---

## Tools & Technologies

### SQL Server

Used for:

* Data Understanding
* Data Quality Checks
* Exploratory Data Analysis
* Business Question Analysis

### Python

Libraries:

* Pandas
* NumPy
* Matplotlib
* Seaborn

Used for:

* Data Exploration
* Visualization
* Correlation Analysis

### Power BI

Used for:

* Interactive Dashboard Development
* KPI Monitoring
* Business Reporting

---

## Project Workflow

### 1. Data Understanding

Performed initial exploration using SQL:

* Row count
* Column count
* Data types
* Missing value analysis
* Duplicate detection

### 2. Exploratory Data Analysis (SQL)

Business questions answered:

* What is the overall attrition rate?
* Which departments have the highest attrition?
* Which job roles experience the highest turnover?
* Does overtime increase attrition?
* Does salary affect attrition?
* Does work-life balance affect attrition?
* Does job satisfaction affect attrition?
* Which age groups are more likely to leave?
* Does employee tenure affect attrition?

### 3. Exploratory Data Analysis (Python)

Visualizations created:

* Attrition Distribution
* Attrition Rate by Department
* Attrition Rate by Job Role
* Attrition Rate by Overtime
* Attrition Rate by Income Group
* Attrition Rate by Work-Life Balance
* Attrition Rate by Job Satisfaction
* Correlation Heatmap

### 4. Dashboard Development

An interactive Power BI dashboard was developed to monitor employee attrition and support decision-making.

---

## Key Findings

### Overall Attrition Rate

* Total Employees: 1,470
* Employees Left: 237
* Attrition Rate: 16.12%

### Overtime Is the Strongest Driver

Employees working overtime show an attrition rate of approximately 30%, compared to around 10% for employees who do not work overtime.

### Sales Representatives Have the Highest Attrition

Sales Representatives exhibit the highest turnover rate among all job roles, reaching nearly 40%.

### Income Impacts Employee Retention

Employees in lower income brackets are significantly more likely to leave the organization compared to higher-income employees.

### Work-Life Balance Matters

Employees reporting poor work-life balance demonstrate substantially higher attrition rates than those with better work-life balance scores.

### Job Satisfaction Influences Attrition

Lower job satisfaction levels are associated with increased employee turnover.

### Younger and Less Experienced Employees Are More Likely to Leave

Analysis indicates that younger employees and employees with fewer years of experience are more likely to leave the company.

---

## Correlation Analysis

Key correlations with attrition include:

| Variable                 | Correlation with Attrition |
| ------------------------ | -------------------------- |
| Total Working Years      | -0.17                      |
| Monthly Income           | -0.16                      |
| Age                      | -0.16                      |
| Job Satisfaction         | -0.10                      |
| Environment Satisfaction | -0.10                      |
| Distance From Home       | +0.08                      |

### Interpretation

* Older employees are less likely to leave.
* Higher-paid employees are more likely to stay.
* Employees with greater experience tend to have lower attrition.
* Long commuting distances are associated with higher attrition risk.
* Employee satisfaction plays an important role in retention.

---

## Dashboard Preview

### Power BI Dashboard

![Dashboard](image/dashboard_overview.png)

---

## Business Recommendations

### Reduce Excessive Overtime

Overtime is strongly associated with attrition. Reviewing workload allocation and staffing levels may help reduce employee turnover.

### Improve Work-Life Balance

Implement initiatives that support employee well-being and work-life balance.

### Review Compensation Strategies

Evaluate salary structures for lower-income employee groups to improve retention.

### Focus on High-Risk Roles

Develop retention programs for departments and job roles with elevated attrition rates.

### Improve Employee Satisfaction

Regular employee feedback programs can help identify dissatisfaction before it leads to turnover.

---

## Repository Structure

```text
HR-Analytics-Employee-Attrition/
│
├── data/
├── sql/
├── notebooks/
├── dashboard/
├── README.md
```

---

## Skills Demonstrated

* SQL
* Data Cleaning
* Exploratory Data Analysis
* Business Analytics
* Data Visualization
* Power BI Dashboard Design
* KPI Development
* Statistical Analysis
* Git & GitHub

---

## Author

**Mouad Fikri**

Aspiring Data Analyst

GitHub: https://github.com/moufik1

LinkedIn: https://www.linkedin.com/in/mouadfikri/
