# Restaurant Analytics Project

## Project Overview

This is an end-to-end Restaurant Analytics project completed using Excel, SQL, and Python.

The project uses restaurant, customer, order, and review data to understand restaurant performance, customer engagement, ordering behavior, delivery performance, and business opportunities.

The analysis was performed using:
- Microsoft Excel
- SQL
- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- Jupyter Notebook

---

## Business Objective

The main objective of this project is to convert raw restaurant data into useful business insights.

The analysis focuses on questions such as:

- Which cities have the most restaurants?
- Which restaurants have high ratings?
- Which restaurants are most popular based on votes?
- Which cuisines and restaurant types are most common?
- How does delivery time vary?
- Which restaurants have high operational risk?
- Which restaurants provide better value for customers?
- How available are online ordering and table booking?
- What is the order delivery and cancellation performance?
- How do customer types and restaurant performance relate to order value?

---

## Datasets

The project contains four main datasets.

### 1. Restaurant Dataset

The main restaurant dataset contains 10,000 records and includes information such as:

- Restaurant_ID
- Restaurant_Name
- Location
- City
- Restaurant_Type
- Cuisine
- Online_Order
- Table_Booking
- Rating
- Votes
- Approx_Cost_for_Two
- Service_Type
- Delivery_Time_Min
- Reviews

### 2. Customers Dataset

The customers dataset contains 2,000 customer records and is used to analyse customer-level information and customer types.

### 3. Orders Dataset

The orders dataset contains 30,000 order records and is used to analyse:

- Order value
- Order status
- Delivery performance
- Monthly order trends
- Restaurant revenue
- Customer spending

### 4. Reviews Dataset

The reviews dataset contains 15,000 review records and is used for review-related analysis.

---

## Project Workflow

The project follows this general workflow:

1. Data collection
2. Data loading
3. Data understanding
4. Data quality checking
5. Data cleaning and transformation
6. Exploratory Data Analysis
7. Feature creation
8. Business analysis
9. SQL analysis
10. Excel analysis and reporting
11. Data visualization
12. Business insights and conclusions

---

## Data Quality Checks

Before performing the analysis, I checked:

- Dataset shape
- Column names
- Data types
- Missing values
- Duplicate records
- Basic statistical information

The main datasets were checked for missing values and duplicate records before analysis.

---

# Python Analysis

## Python Libraries Used

```python
import numpy as np
import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns
```

## Pandas and NumPy

I used Pandas and NumPy for:

- Reading Excel and CSV files
- Filtering data
- Sorting data
- GroupBy analysis
- Aggregation
- Pivot tables
- Merging datasets
- Creating new columns
- Conditional classification
- Statistical analysis
- Ranking restaurants

## Feature Engineering

I created additional business-oriented columns from the original data.

### Cost Category

Restaurants were classified into:

- Low: <= 300
- Medium: 301-700
- High: > 700

### Rating Category

Restaurants were classified into:

- Poor: Rating < 3
- Average: 3 to 4
- Excellent: > 4

### Delivery Performance

Restaurants were classified into:

- Fast: <= 30 minutes
- Average: 31-45 minutes
- Slow: > 45 minutes

### Operational Risk

A restaurant was classified as High Risk when:

- Rating < 3.5
- Delivery time > 45 minutes

Otherwise it was classified as Normal.

### Restaurant Segment

A restaurant was classified as Premium when:

- Rating >= 4.5
- Votes >= 1000
- Cost for two > 1000

Otherwise it was classified as Standard.

### Value Score

I created a value score using rating and cost to identify restaurants that provide relatively good ratings for their cost.

### Engagement Score

I created an engagement score using:

Rating × Votes

This was used to combine customer rating and customer engagement.

---

# Exploratory Data Analysis

I analysed the restaurant data by:

- City
- Restaurant type
- Cuisine
- Rating
- Votes
- Cost
- Delivery time
- Online ordering
- Table booking
- Reviews

I also identified highly rated and highly popular restaurants.

---

# City-Level Analysis

The project covers six cities:

- Bangalore
- Chennai
- Delhi
- Hyderabad
- Mumbai
- Pune

A city-level summary was created using:

- Restaurant count
- Average rating
- Average cost
- Average delivery time
- Total votes

### Important City Findings

- Pune has the highest number of restaurants in the dataset with 1,740.
- Pune, Chennai, and Delhi have an average rating of approximately 3.76.
- Hyderabad has the lowest average rating among the six cities at approximately 3.72.
- Mumbai has the highest online-order availability at approximately 52.55%.
- Pune has the highest table-booking availability at approximately 52.36%.

---

# Restaurant and Cuisine Analysis

The project compares restaurant types and cuisines to understand the composition of the restaurant market.

### Restaurant Type Finding

Quick Bites is the most common restaurant type in the dataset.

### Cuisine Finding

North Indian is the most represented cuisine in the dataset.

---

# Delivery Performance Analysis

The overall average delivery time is approximately 52.46 minutes, with a median of approximately 53 minutes.

The analysis classified delivery performance into Fast, Average, and Slow categories.

### Key Finding

Approximately 59.18% of restaurants fall into the Slow category, based on the project definition of delivery time above 45 minutes.

This indicates that delivery performance is an important operational area to investigate.

---

# Operational Risk Analysis

Using the project risk rule of:

Rating < 3.5 AND Delivery Time > 45 minutes

2,273 restaurants were classified as High Risk.

This represents approximately 22.73% of the restaurant dataset.

This metric can help management identify restaurants that may need improvement in both customer satisfaction and delivery operations.

---

# Rating and Popularity Analysis

I analysed the relationship between:

- Restaurant Rating
- Votes

The correlation between rating and votes was approximately -0.001, which is effectively zero.

### Finding

There is no meaningful linear relationship between the number of votes and restaurant rating in this dataset.

This means a restaurant having more votes does not necessarily mean that it has a higher rating.

---

# Order Analysis

The project also analyses 30,000 orders.

Order status results:

- Delivered: 22,500
- Cancelled: 7,500

Therefore:

- Delivery rate: 75%
- Cancellation rate: 25%

The total order value in the dataset is approximately ₹47.98 million, with an average order value of approximately ₹1,599.34.

---

# Customer Analysis

The customer and order datasets were combined using Customer_ID.

This was used to compare order value across customer types.

The project analysed:

- Premium customers
- Regular customers
- New customers

The total revenue across the three customer groups was relatively similar in this dataset, so there was no large difference in average order value between the groups.

---

# Restaurant Revenue Analysis

The restaurant and order datasets were combined using Restaurant_ID.

This allowed restaurant-level order and revenue analysis, including comparison of high-revenue restaurants and city-level restaurant performance.

---

# SQL Analysis

SQL was used to perform database-style analysis on the project data.

The SQL work includes:

- SELECT statements
- WHERE filtering
- GROUP BY
- Aggregate functions
- ORDER BY
- HAVING
- Joins
- Ranking
- Subqueries
- CTEs
- Window functions

The SQL analysis was used to answer business questions about restaurants, customers, orders, ratings, revenue, and performance.

---

# Excel Analysis

Excel was used as a reporting and analysis layer.

The Excel work includes:

- Data cleaning
- Pivot Tables
- Aggregation
- Lookup functions
- KPI calculations
- Conditional analysis
- Charts
- Power Query

Excel was used to summarize the data and present business-oriented results.

---

# Data Visualization

The Python analysis includes visualizations such as:

- Bar charts
- Line charts
- Histograms
- Pie charts
- Scatter plots
- Correlation heatmaps
- Box plots
- Count plots
- Violin plots
- Pair plots

These visualizations were used to understand distributions, comparisons, relationships, and restaurant performance.

---

# Key Business Findings

1. Pune has the highest number of restaurants with 1,740.
2. The overall average restaurant rating is approximately 3.74/5.
3. Approximately 59.18% of restaurants have delivery times above 45 minutes.
4. 2,273 restaurants, approximately 22.73%, meet the project's High Risk condition.
5. Mumbai has the highest online-order availability at approximately 52.55%.
6. Pune has the highest table-booking availability at approximately 52.36%.
7. The order delivery rate is 75%, while the cancellation rate is 25%.
8. Rating and votes have almost zero correlation in this dataset.
9. Quick Bites is the most common restaurant type.
10. North Indian is the most represented cuisine.

---

# Business Recommendations

Based on the analysis:

- Restaurants with long delivery times and low ratings should be prioritised for operational improvement.
- Delivery operations should be monitored because a large share of restaurants fall into the Slow category.
- Restaurants can use rating and customer engagement together rather than relying only on ratings.
- Online ordering and table-booking availability can be used to identify digital-service opportunities.
- City-level performance can help management decide where to focus operational improvements.
- Customer and order analysis can support customer segmentation and targeted strategies.
- Restaurant-level revenue analysis can help identify high-performing and underperforming restaurants.

---

# Project Structure

```text
Restaurant-Analytics-Project
│
├── Data
│   ├── Restaurant_Analytics_Dataset_10000.xlsx
│   ├── customers.csv
│   ├── orders.csv
│   └── reviews.csv
│
├── EXCEL Project
│   └── Excel analysis and reporting files
│
├── Python Project
│   └── restaurant_analysis_github_ready.ipynb
│
└── SQL PROJECT
    └── SQL analysis and queries
```

---

# Conclusion

This project helped me build an end-to-end understanding of the Data Analyst workflow.

I worked from raw data through data quality checks, transformation, exploratory analysis, SQL querying, Excel reporting, Python analysis, visualization, feature engineering, and business insight generation.

The main focus was not only to analyse data but also to convert the analysis into practical business findings related to restaurant performance, customer engagement, delivery operations, ordering behavior, and revenue.

---

## Skills Demonstrated

**Data Analysis:** Excel, SQL, Python

**Python:** Pandas, NumPy, Matplotlib, Seaborn

**SQL:** Filtering, Aggregation, Joins, CTEs, Subqueries, Window Functions

**Excel:** Pivot Tables, Power Query, Lookups, SUMIFS, COUNTIFS, KPI analysis

**Analytics:** Exploratory Data Analysis, Feature Engineering, Business Analysis, Data Visualization, Insight Generation
