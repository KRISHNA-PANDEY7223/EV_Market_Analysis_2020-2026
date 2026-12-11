# ⚡ EV Market Intelligence Dashboard & Price Prediction Analysis

## 📌 Project Overview

This project focuses on analyzing 20,000 rows and 24 columns of Electric Vehicle (EV) market data to uncover trends in vehicle pricing, performance specifications, customer satisfaction, brand performance, and market segmentation.

The primary objective of this project is to perform comprehensive Exploratory Data Analysis (EDA) and develop an interactive Power BI dashboard that provides actionable insights into the EV market. The project also includes a Linear Regression model as an introductory predictive analytics exercise to estimate EV prices based on vehicle specifications.

The analysis combines business intelligence techniques with statistical exploration to better understand factors influencing EV performance, customer preferences, and market trends.

---

## 📊 Dataset Description

The dataset contains information on electric vehicles from multiple manufacturers, including technical specifications, performance metrics, pricing information, customer ratings, and sales-related attributes.

### Key Features

- **brand** – EV manufacturer
- **model** – Vehicle model name
- **year** – Manufacturing year
- **variant** – Vehicle variant
- **price_usd** – Vehicle price in USD
- **battery_capacity_kwh** – Battery capacity
- **range_miles** – Driving range
- **charging_speed_kw** – Charging speed
- **acceleration_0_60_mph** – Acceleration performance
- **top_speed_mph** – Maximum speed
- **horsepower** – Vehicle power output
- **torque_nm** – Torque output
- **drive_type** – FWD, RWD, AWD, etc.
- **seating_capacity** – Number of seats
- **body_type** – Vehicle category
- **cargo_volume_cubic_ft** – Storage capacity
- **weight_kg** – Vehicle weight
- **safety_rating** – Safety assessment score
- **autopilot_level** – Autonomous driving capability level
- **country_of_origin** – Manufacturing country
- **customer_rating** – Customer satisfaction score
- **warranty_years** – Warranty coverage period

---

## 🎯 Project Objectives

- Analyze EV market trends and vehicle characteristics.
- Compare pricing across brands, segments, and drive types.
- Identify top-performing EV brands and models.
- Evaluate customer satisfaction across manufacturers.
- Explore relationships between technical specifications and market performance.
- Build an interactive Power BI dashboard for business insights.
- Develop a Linear Regression model for EV price prediction.

---

## 🧹 Data Preparation

The dataset was prepared for analysis through:

- Validation of missing values and data consistency.
- Verification of data types across numerical and categorical features.
- Removal of unnecessary formatting issues.
- Preparation of data for visualization and dashboard reporting.
- Correlation analysis preparation for numerical variables.

---

## 🔍 Exploratory Data Analysis (EDA)

### 1. Brand Performance Analysis

- Brand vs Price (USD)
- Overall Top Performing Brands
- Annual Sales by Brand
- Annual Sales of Brands by Year
- Brand vs Warranty Years
- Safety Ratings by Brand
- Customer Ratings by Brand

### 2. Vehicle Pricing Analysis

- Price Distribution Across Brands
- Price by Market Segment
- Price vs Drive Type
- Seating Capacity vs Price
- Variant-wise Pricing Analysis

### 3. Sales & Market Trend Analysis

- Annual Sales by Year
- Brand Sales Trend Over Time
- Market Segment Performance
- Country-wise EV Performance Analysis

### 4. Customer Satisfaction Analysis

- Customer Ratings by Brand
- Battery Charging Speed vs Customer Ratings
- Customer Satisfaction Across Vehicle Categories
- Feature Impact on Customer Ratings

### 5. Vehicle Specification Analysis

- Range Analysis (Miles)
- Battery Capacity Analysis
- Charging Speed Analysis
- Autopilot Level Analysis

### 6. Product Category Analysis

- Body Type Distribution
- Drive Type Distribution
- Variant Analysis
- Seating Capacity Analysis

### 7. Geographic Analysis

- Country-wise Top Performing Models
- Top Performing Models Across Countries
- Country of Origin Analysis

### 8. Correlation Analysis

A correlation heatmap was created to identify relationships between numerical variables such as:

- Price
- Battery Capacity
- Range
- Charging Speed
- Customer Rating
- Safety Rating

---

## 🗄️ SQL Analysis

In addition to Python-based Exploratory Data Analysis, SQL was used to perform the same type of analytical queries directly on the EV market dataset. This added a database-level analysis workflow and helped explore the dataset using SQL.

### Analysis Performed Using SQL

- **Basic Data Exploration** – Checked the total number of records, unique brands, models, variants, body types, countries, and market segments.
- **Highest & Lowest Values** – Retrieved the top and bottom EVs based on price, annual sales, and driving range.
- **Brand-wise Analysis** – Compared average prices, customer ratings, safety ratings, and total annual sales across brands.
- **Variant-wise Analysis** – Examined the number of EVs and average safety and customer ratings for each variant.
- **Market Segment Analysis** – Compared average prices, sales, safety ratings, and customer ratings across market segments.
- **Drive Type Analysis** – Analysed EV counts and average prices by drive type, including drive type and market segment combinations.
- **Year-wise Analysis** – Calculated total and average annual sales for each year.
- **Price & Range Analysis** – Created price and driving-range categories using `CASE WHEN` and compared the results across categories and market segments.
- **Charging Speed Analysis** – Grouped EVs by charging speed and compared average customer ratings.
- **Country-wise Analysis** – Compared total sales by country and identified the highest-selling EVs and highest customer-rated EVs in each country.
- **Body Type & Autopilot Analysis** – Compared sales, prices, vehicle counts, and average customer ratings across body types and autopilot levels.
- **Model Analysis** – Compared the number of models under each brand and identified the highest-selling model for each brand.

### SQL Concepts Used

- `SELECT`, `WHERE`, and `DISTINCT`
- Aggregate Functions – `COUNT()`, `SUM()`, `AVG()`, `MAX()`, and `MIN()`
- `GROUP BY` and `ORDER BY`
- `CASE WHEN` for creating categories
- `INNER JOIN` for comparing grouped results with the original records
- Subqueries for identifying the highest-selling models and vehicles
- `LIMIT` for retrieving top and bottom records

The SQL queries were written using a straightforward basic-to-intermediate SQL approach, without using Common Table Expressions (CTEs) or window functions.

The complete SQL analysis is available in **`EV_market_2026_analysis.sql`**. The queries are written for a table named `ev_market_2026`.

---

## 📈 Visualizations Used

The analysis was performed using multiple visualization techniques:

### Bar Charts

- Brand vs Price
- Customer Ratings by Brand
- Safety Ratings by Brand
- Warranty Years by Brand
- Top Performing Brands

### Line Charts

- Annual Sales by Year
- Annual Brand Performance Trends

### Count Plots

- Drive Type Distribution
- Body Type Distribution
- Variant Distribution
- Autopilot Level Distribution

### Box Plots & Boxen Plots

- Price Distribution Across Brands
- Price by Drive Type
- Price by Market Segment
- Seating Capacity vs Price

### Heatmaps

- Correlation Analysis of Numerical Features

---

## 📊 Power BI Dashboard

The Power BI dashboard was developed to transform analytical findings into an interactive business intelligence solution.

### Dashboard Features

- Executive Summary View
- Brand Performance Analysis
- Sales Trend Monitoring
- Pricing Insights
- Customer Satisfaction Analysis
- Vehicle Specification Comparison
- Country-wise Performance Tracking
- Interactive Filters and Slicers

### Key KPIs

- Total Brands
- Total Models
- Average Vehicle Price
- Average Customer Rating
- Average Vehicle Range
- Average Battery Capacity
- Top Performing Brand
- Best Selling Model

---

## 💡 Key Insights

- Significant price variation exists among EV manufacturers and market segments.
- Customer ratings differ across brands, highlighting differences in user satisfaction.
- Certain brands consistently outperform competitors in annual sales.
- Battery capacity and driving range show strong positive relationships.
- Vehicle specifications such as range and charging speed influence market positioning.
- Drive type and seating capacity contribute to pricing differences across models.
- Country-specific preferences influence model performance and brand popularity.
- Safety ratings and warranty offerings vary considerably among manufacturers.

---

## 🤖 Machine Learning Extension – EV Price Prediction

As an extension of the analytical project, a Linear Regression model was developed to predict EV prices based on vehicle specifications.

### Features Considered

- Battery Capacity
- Range
- Charging Speed
- Vehicle Weight
- Seating Capacity
- Safety Rating
- Autopilot Level
- Drive Type
- Body Type
- Brand

### Data Preprocessing

To prepare categorical variables for machine learning, **One-Hot Encoding** was applied to relevant categorical features before training the model.

### Workflow

1. Data Preprocessing
2. One-Hot Encoding of Categorical Features
3. Feature Selection
4. Train-Test Split
5. Linear Regression Model Training
6. Performance Evaluation

### Evaluation Metrics

- R² Score
- Mean Absolute Error (MAE)
- Root Mean Squared Error (RMSE)

### Purpose

The model serves as an introductory machine learning implementation to understand how vehicle specifications and categorical vehicle attributes contribute to EV pricing.

---

## 🛠️ Tools & Technologies Used

### Data Analysis

- Python
- Pandas
- NumPy

### Data Visualization

- Matplotlib
- Seaborn

### Database & Querying

- SQL
- PostgreSQL

### Business Intelligence

- Power BI

### Machine Learning

- Scikit-Learn
- Linear Regression
- One-Hot Encoding

### Development Environment

- Jupyter Notebook

---

## 📷 Dashboard Screenshots

### Executive Dashboard

<img width="1117" height="667" alt="स्क्रीनशॉट 2026-06-23 164127" src="https://github.com/user-attachments/assets/c0c3516d-56ed-441a-bb0c-dbf0eb3acf04" />

---


### Brand Performance Dashboard

<img width="1152" height="702" alt="स्क्रीनशॉट 2026-12-11 182910" src="https://github.com/user-attachments/assets/13251918-69c2-4d38-9752-ebd5402c4dc1" />

---


### Features And Country Wise Analysis Dashboard


<img width="1160" height="688" alt="स्क्रीनशॉट 2026-12-11 182953" src="https://github.com/user-attachments/assets/1567f792-e1d1-4e01-8ab6-45f83abde3b6" />


---

## 🚀 Future Improvements

- Advanced Regression Models (Random Forest, XGBoost)
- EV Market Forecasting
- Feature Importance Analysis
- Interactive Web Dashboard Deployment
- Automated Data Pipeline Development
- Real-Time EV Market Monitoring

---

## 🧠 Conclusion

This project combines Exploratory Data Analysis, Business Intelligence, and introductory Machine Learning to provide a comprehensive view of the Electric Vehicle market.

Through detailed EDA and Power BI dashboard development, the project highlights market trends, customer preferences, brand performance, and pricing dynamics. The additional Linear Regression model demonstrates how predictive analytics can be applied to estimate EV prices using vehicle specifications.

---

## ⭐ Skills Demonstrated

✔ SQL Querying & Data Analysis\
✔ Data Cleaning & Preparation\
✔ Exploratory Data Analysis (EDA)\
✔ Statistical Analysis\
✔ Data Visualization\
✔ Business Intelligence Reporting\
✔ Power BI Dashboard Development\
✔ Correlation Analysis\
✔ Linear Regression Modeling\
✔ One-Hot Encoding\
✔ Data Storytelling

---

## ⭐ If You Like This Project

If you found this project helpful or interesting, please consider giving the repository a **Star ⭐**. 

Model Performance Summary\
Context: The model was trained on a small dataset (\~2,000 rows). Between the first and second runs, 83 weakly correlated features were removed (dropping the column count from 122 down to 39) based on a Pandas .corr() threshold filter (removing variables with correlation scores around 0.14–0.16).\
The Metrics:\
Run 1 (122 columns): R^2 = 0.9184 | Adjusted R^2 = 0.8825\
Run 2 (39 columns): R^2 = 0.9181 | Adjusted R^2 = 0.8833\
Key Takeaways for the README:\
Successful Feature Selection: Dropping 83 columns caused a negligible drop in R^2 (-0.0003), proving the removed features were essentially noise and contributed no real predictive power.\
Improved Model Efficiency: The Adjusted R^2 increased (+0.0008), mathematically confirming that the second model is more parsimonious (simpler), less penalized for complexity, and less prone to overfitting.\
Final Verdict: The 39-column model is the superior choice as it achieves virtually identical predictive strength (R^2 > 91%) with a fraction of the features, making it lighter, faster, and more robust for generalization.\
Prompt to Copy/Paste into the other AI:\
"Act as a technical writer. Based on the summary points below, write a professional, concise 'Feature Selection & Model Performance' section for a GitHub README.md file. Use Markdown tables and clean formatting."

---

Want to know how I made the complete Project ? 
Do Read Here: https://thedatanotebookofkrishna.hashnode.dev/decoding-the-ev-revolution-market-analysis
