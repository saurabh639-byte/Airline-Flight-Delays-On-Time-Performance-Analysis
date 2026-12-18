# ✈️ Airline Flight Delays & On-Time Performance Analysis

An end-to-end Data Analytics project using **Python, SQL, MySQL and Power BI** to analyze airline flight delays, on-time performance, delay causes and airport efficiency.

## 📌 Project Overview

Flight delays affect airline operations, airport efficiency and passenger experience. This project analyzes historical airline flight statistics to identify delay patterns, evaluate airport performance and understand the major contributors to flight delays.

The project follows a complete data analytics workflow, from data cleaning and exploratory analysis to SQL-based business analysis and interactive Power BI dashboards.

## 🎯 Project Objectives

- Analyze total, delayed, on-time and diverted flights.
- Calculate on-time performance and delay percentages.
- Identify the major causes of flight delays.
- Analyze monthly and yearly flight trends.
- Compare airport-wise operational performance.
- Build interactive dashboards for business insights.
- Provide data-driven recommendations.

## 🛠️ Tools & Technologies

| Technology | Purpose |
|---|---|
| Python | Data analysis and preprocessing |
| Pandas | Data manipulation and cleaning |
| NumPy | Numerical operations |
| Matplotlib | Data visualization |
| Seaborn | Statistical visualization |
| MySQL | Database management |
| SQL | Business data analysis |
| MySQL Workbench | SQL query execution |
| Power BI | Interactive dashboards |
| DAX | KPI calculations |

## 📂 Project Structure

```text
Airline-Flight-Delays-Analysis/
│
├── Dataset/
│   └── Airline_Delay_Cleaned.csv
│
├── Python/
│   ├── 01_Data_Cleaning.ipynb
│   └── 02_Exploratory_Data_Analysis.ipynb
│
├── SQL/
│   ├── 01_Database_Setup.sql
│   ├── 02_Data_Exploration.sql
│   ├── 03_Business_Questions.sql
│   ├── 04_Advanced_Analysis.sql
│   └── 05_Views.sql
│
├── PowerBI/
│   └── Airline_Delay_Dashboard.pbix
│
├── Screenshots/
│   ├── Executive_Overview.png
│   ├── Delay_Analysis.png
│   └── Airport_Performance.png
│
├── Report/
│   └── Final_Project_Report.pdf
│
└── README.md
```

## 🔄 Project Workflow

### 1. Data Collection
Collected historical airline flight statistics containing airport, time, flight performance and delay information.

### 2. Data Cleaning & Preprocessing
- Checked missing values and duplicate records.
- Reviewed column names and data types.
- Validated numerical fields.
- Prepared a cleaned dataset for further analysis.

### 3. Exploratory Data Analysis (EDA)
Performed exploratory analysis using Python to understand:
- Flight distribution across airports.
- Monthly and yearly flight trends.
- Delay distribution and causes.
- On-time and delayed flight patterns.
- Airport performance differences.

### 4. SQL Analysis

Imported the cleaned dataset into MySQL and performed business analysis using SQL.

Key techniques:
- SELECT, WHERE and ORDER BY
- GROUP BY and HAVING
- Aggregate functions
- Subqueries and CTEs
- Window functions
- RANK and DENSE_RANK
- LAG for year-over-year analysis
- Views for reporting

### 5. Power BI Dashboards

Developed three interactive dashboard pages.

**Dashboard 1: Executive Overview**
- Total Flights
- Delayed Flights
- On-Time Percentage
- Diverted Flights
- Yearly Flight Performance
- Airport Delay Comparison

**Dashboard 2: Delay Analysis**
- Carrier Delay
- Late Aircraft Delay
- National Aviation System Delay
- Security Delay
- Weather Delay
- Delay Minutes Analysis
- Monthly Delay Trends

**Dashboard 3: Airport Performance**
- Airport-wise Delay Percentage
- Best and Worst Performing Airports
- Airport Rankings
- On-Time Performance Comparison
- Year-wise Airport Trends

## 📊 Key Performance Indicators (KPIs)

| KPI | Calculation |
|---|---|
| Total Flights | Sum of total flights |
| Delayed Flights | Sum of delayed flights |
| On-Time Percentage | On-Time Flights / Total Flights × 100 |
| Delay Percentage | Delayed Flights / Total Flights × 100 |
| Diversion Percentage | Diverted Flights / Total Flights × 100 |
| Average Delay Minutes | Total Delay Minutes / Delayed Flights |

## 💡 Business Insights

The analysis focuses on identifying:

1. Airports experiencing relatively high delay percentages.
2. Major contributors to flight delays.
3. Monthly and yearly changes in flight performance.
4. Differences in airport operational efficiency.
5. Opportunities to improve on-time performance.

**Note:** Add your actual numerical findings and airport names from your SQL outputs and Power BI dashboards here. Do not use assumed results.

## 📌 Business Recommendations

- Improve operational planning at airports with consistently high delay rates.
- Review airline scheduling and aircraft turnaround processes.
- Improve crew and aircraft scheduling where late aircraft delays are significant.
- Strengthen weather-related contingency planning.
- Monitor operational KPIs through interactive dashboards.
- Use historical trends to support better resource allocation.

## 🚀 Future Enhancements

- Flight delay prediction using Machine Learning.
- Automated dashboard refresh.
- Real-time flight performance monitoring.
- Delay risk classification.
- Predictive operational analytics.

## 📁 Project Deliverables

- Cleaned CSV dataset.
- Python data cleaning and EDA notebooks.
- MySQL database and SQL queries.
- Interactive Power BI dashboard.
- Final project report.

## 👨‍💻 Author

**Saurabh Kushwaha**

B.Tech – Computer Science Engineering  
Specialization: Artificial Intelligence & Machine Learning

**Skills:** Python | SQL | MySQL | Power BI | Excel | Pandas | NumPy | Data Analytics

- LinkedIn: [Connect with me](https://www.linkedin.com/in/saurabh-kushwaha-8b7a56293)
- GitHub: [Visit my GitHub Profile](https://github.com/saurabh639-byte)

---

⭐ If you find this project useful, consider giving the repository a star!

*This project was developed for educational and portfolio purposes.*
