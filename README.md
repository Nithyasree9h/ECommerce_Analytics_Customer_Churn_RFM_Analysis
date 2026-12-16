# Happy Customer Analytics – Customer Churn & RFM Analysis

**An End-to-End Data Analytics Project using SQL Server, Python, and Power BI**

## 1. Business Problem

The business (Happy Gifting) wants to identify its most valuable customers and reduce churn among customers at risk of leaving. Leadership currently lacks a structured view of customer value, making retention efforts reactive rather than targeted.

This project develops a data-driven approach to customer segmentation, revenue analysis, and churn identification to support better business decisions.

## 2. Business Questions

- Who are our most valuable customers, and how much revenue do they contribute?
- Which customers have become inactive and are at risk of churning?
- How do customer value and retention trends change across months, quarters, and years?
- How do customer value and churn vary across geographic markets?
- What targeted business actions can improve retention for each customer segment?

## 3. Key Business Findings

| Metric | Finding |
|---|---|
| Champion Customers | Approximately 22% of customers |
| Champion Revenue Contribution | Approximately 68% of total revenue |
| Overall Churn Rate | 50.86% |
| Churn Definition | 90 days of inactivity |
| Total Analyzed Customers | 5,881 |
| Duplicate Records Removed | 32,907 |

### Key Insights

- **Revenue Concentration:** Champions account for approximately 22% of customers but contribute close to 68% of total revenue.
- **Customer Retention Risk:** The overall churn rate is 50.86%, highlighting the importance of proactive retention strategies.
- **Customer Value Differences:** Average customer value varies considerably across segments.
- **Seasonality:** Revenue demonstrates noticeable seasonal spikes during Q4, consistent with the gifting-focused nature of the business.

## 4. Data Source

The Dataset of the online retail for the period December 2009 - December 2011 was taken from UCI Machine Leaarning.

## 5. Tools & Technologies

| Technology | Purpose |
|---|---|
| SQL Server / SSMS | Data import, cleaning, deduplication, and exploration |
| Python | RFM calculation, customer scoring, segmentation, and churn flagging |
| Pandas | Data manipulation and analysis |
| Jupyter Notebook | Interactive Python development |
| Power BI Desktop | Interactive dashboard development |
| DAX | Customer, revenue, churn, and average customer value measures |

## 6. Core Analytical Concepts

- **RFM Analysis:** Scoring customers using Recency, Frequency, and Monetary value.
- **Customer Segmentation:** Classifying customers into Champions, Loyal, At Risk, New, Needs Attention, and Lost.
- **Churn Analysis:** Identifying customers using a fixed 90-day inactivity threshold.
- **Data Quality Handling:** Resolving mixed date formats, invalid conversions, and duplicates using SQL window functions.
- **Dimensional Modeling:** Preparing a unified analysis-ready dataset.
- **Interactive BI Design:** Implementing slicers, bookmark-based toggles, and multi-page navigation.

## 7. Project Workflow

### Step 1 – Business Requirements Document

Defined project scope, business questions, key definitions, and success criteria.

### Step 2 – SQL Data Cleaning and Exploration

- Imported both raw sheets into SQL Server.
- Combined the datasets.
- Corrected data types and resolved mixed date formats.
- Removed 32,907 exact duplicate rows.
- Validated row counts throughout the cleaning process.

### Step 3 – Python RFM Analysis

- Loaded the cleaned dataset into Pandas.
- Calculated Recency, Frequency, and Monetary values per customer.
- Assigned customer scores from 1 to 5 for each RFM dimension.
- Classified 5,881 customers into six segments.
- Created a 90-day inactivity-based churn flag.

### Step 4 – Power BI Dashboard Development

- Integrated customer segmentation results with transaction-level data.
- Created a unified analysis-ready table.
- Developed a three-page interactive report using DAX, slicers, bookmarks, and navigation buttons.

## 8. Power BI Dashboard Structure

### Page 1 – Home

- Project introduction: Happy Customer Analytics.
- Navigation to Business Overview and RFM Analysis.
- Key Metrics Glossary explaining Churned %, Recency, Frequency, Monetary, and Customer Value.

### Page 2 – Business Overview

Presents customer performance and revenue trends through two interactive views.

**Key Performance Indicators:**
- Total Customers
- Total Revenue
- Churned %
- Average Customer Value

**Bookmark-Based Toggle: Customer / Revenue**

Implemented **Power BI bookmarks** and buttons to switch between Customer and Revenue views without navigating away from the page.

**Customer View:**
- Total Customers by Segment.
- Customer Retention by Segment.
- Total Customers by Month.
- Total Customers by Quarter.
- Total Customers by Year.

**Revenue View:**
- Total Revenue by Segment.
- Revenue Distribution by Segment.
- Total Revenue by Month.
- Total Revenue by Quarter.
- Total Revenue by Year.

**Interactive Filters:** Month, Quarter, Year, Country, Segment, and Churn Status.

### Page 3 – RFM Analysis

Provides deeper insights into customer value, segment performance, geographic contribution, and churn trends.

**Bookmark-Based Toggle: Segment / Country**

Implemented Power BI bookmarks and buttons to switch between Segment and Country analytical views within the same page.

**Segment View:**
- Segment Performance Summary showing customer count, total revenue, and average RFM scores.
- Average Customer Value by Segment.
- Churn % by Month.
- Churn % by Quarter.
- Churn % and Total Revenue by Year.

**Country View:**
- Country Performance Summary showing customer count, total revenue, and average RFM scores across geographic markets.
- Average Customer Value by Country.
- Churn % by Month.
- Churn % by Quarter.
- Churn % and Total Revenue by Year.

**Interactive Filters:** Month, Quarter, Year, Country, Segment, and Churn Status.

**Power BI Features Demonstrated:**
- Bookmark-based view switching using buttons.
- Interactive slicers and filters.
- KPI cards and DAX measures.
- Dynamic customer and revenue analysis.
- Segment-level and country-level comparisons.
- Multi-page report navigation.

## 9. Business Recommendations

| Customer Segment | Recommended Action |
|---|---|
| Champions | Reward loyalty, provide exclusive offers, and encourage referrals. |
| Loyal | Introduce loyalty programs and personalized recommendations. |
| At Risk | Launch targeted win-back campaigns and personalized incentives. |
| New | Improve onboarding and encourage a second purchase. |
| Needs Attention | Re-engage through relevant offers and product recommendations. |
| Lost | Test cost-effective reactivation campaigns. |

## 10. Project Structure

```text
ECommer_Customer_Churn_RFM_Analysis/
│
├── SQL/
│   ├── data_cleaning.sql
│   ├── queries.sql
│   └── RetailCleaned.csv
│
├── Python/
│   ├── HappyCustomerRFMSegmentaion.ipynb
│   └── ECommerceDashboardData.xlsx
│
├── Dashboard/
│   ├── ECommerceRFMAnalysis.pbix
│   └── PowerBI_Dashboard_Screenshots.png
│
└── README.md
```


## 11. Skills Demonstrated

- Business Requirements Analysis
- SQL Data Cleaning and Transformation
- SQL Queries and Window Functions
- Python Data Analysis using Pandas
- Exploratory Data Analysis
- RFM Customer Segmentation
- Customer Churn Analysis
- Power BI Dashboard Development
- DAX Measures and Interactive Reporting
- Business Intelligence and Data Storytelling

## 12. Conclusion

This project demonstrates an end-to-end data analytics workflow, transforming over one million raw retail transaction records into actionable customer insights.

By combining SQL-based data preparation, Python-driven RFM segmentation, churn analysis, and interactive Power BI dashboards, the project provides a structured approach to understanding customer value and supporting targeted retention decisions.
