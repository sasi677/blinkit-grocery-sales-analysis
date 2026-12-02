# Blinkit Grocery Sales Analysis

## Project Overview
This project analyzes Blinkit grocery sales data using Python, SQL, Power BI, and Machine Learning. It focuses on understanding sales performance, outlet characteristics, product categories, and predictive modeling.

## Business Objectives
- Analyze overall sales performance.
- Identify high-performing product categories.
- Compare outlet types, sizes, and location tiers.
- Build an interactive Power BI dashboard.
- Experiment with machine learning models to predict sales.

## Tools & Technologies
- Python
- Pandas, NumPy, Matplotlib, Seaborn
- MySQL
- Power BI
- Scikit-learn
- Google Colab

## Dataset
- Total records: 8,523
- Total columns: 12
- Target variable for ML: Sales

## Project Workflow

### 1. Python – Data Cleaning & Exploratory Data Analysis
- Handled missing values.
- Standardized item fat content categories.
- Checked duplicate records.
- Performed exploratory data analysis.
- Analyzed sales by item type, outlet type, outlet size, and location tier.

### 2. SQL – Data Analysis
Performed analytical queries using MySQL, including:
- Overall sales KPIs
- Sales by item type and outlet type
- Sales contribution percentages
- Outlet rankings using window functions
- Sales classification using CASE statements
- Sales analysis by visibility and establishment year

### 3. Power BI – Interactive Dashboard
Created a dashboard containing:
- Total Sales
- Average Sales
- Total Records
- Average Rating
- Distinct Item Identifiers
- Sales by item type
- Sales by outlet type
- Sales by location tier
- Sales by outlet size
- Sales by establishment year
- Interactive slicers

### 4. Machine Learning – Sales Prediction
Developed and evaluated:
- Linear Regression
- Random Forest Regressor

Evaluation metrics:
- Mean Absolute Error (MAE)
- Root Mean Squared Error (RMSE)
- R² Score

#### Model Evaluation Results

| Validation Method | MAE | RMSE | R² |
|---|---:|---:|---:|
| Random Train-Test Split – Linear Regression | 1.4147 | 4.1790 | 0.9956 |
| Unseen Item Identifier Split – Linear Regression | 52.2096 | 61.6928 | -0.0022 |
| Random Train-Test Split – Random Forest | 16.7530 | 22.8308 | 0.8684 |

**Important finding:** The random split produced an unusually high Linear Regression score. When evaluated on unseen item identifiers, performance dropped substantially. This indicates that the model does not currently demonstrate reliable generalization to unseen products.

## Key Business Insights
- Total sales: 1,201,681.49
- Total records: 8,523
- Average sales: 140.99
- Supermarket Type1 contributed approximately 65.54% of total sales.
- Fruits and Vegetables recorded the highest total sales by item type.
- Medium-sized outlets recorded the highest total sales by outlet size.

## Project Structure

```text
blinkit_analysis/
│
├── Dataset/
├── Python/
├── SQL/
├── PowerBI/
├── ML/
└── README.md
```

## Project Status
- [x] Python Data Cleaning & EDA
- [x] SQL Analysis
- [x] Power BI Dashboard
- [x] Machine Learning Experiments
- [x] Model Evaluation
- [ ] GitHub Publication

## Author
Sowmya Katikam

