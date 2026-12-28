# 🛒 Blinkit Grocery Sales Analysis

### End-to-End Data Analytics & Machine Learning Project

An end-to-end data analytics project focused on analyzing grocery sales data to identify business insights, understand product and outlet performance, and explore sales prediction using Machine Learning.

---

## 📌 Project Overview

This project analyzes Blinkit grocery sales data containing 8,500+ records to understand sales performance, product characteristics, customer ratings, and outlet-level business trends.

The project combines Python, SQL, Power BI, and Machine Learning to demonstrate the complete data analytics workflow, from data cleaning and exploratory analysis to dashboard development and predictive modeling.

## 🎯 Business Objectives

- Analyze overall grocery sales performance.
- Identify top-performing item categories.
- Understand the impact of outlet characteristics on sales.
- Analyze product ratings and item visibility.
- Compare sales across outlet types, sizes, and locations.
- Develop machine learning models to explore sales prediction.

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning and exploratory data analysis |
| Pandas & NumPy | Data manipulation |
| Matplotlib & Seaborn | Data visualization |
| SQL / MySQL | Business queries and data analysis |
| Power BI | Interactive dashboard development |
| DAX | Measures and KPI calculations |
| Scikit-learn | Machine Learning |
| TensorFlow / Keras | Neural network for sales prediction |
| Excel | Data inspection and validation |
| Git & GitHub | Version control and project documentation |

## 📂 Project Structure

```text
blinkit-grocery-sales-analysis/
│
├── Dataset/
│   ├── BlinkIT-Grocery-Data.csv
│   └── Blinkit_Cleaned_Data.csv
│
├── Python/
│   └── Blinkit_Sales_Analysis.ipynb
│
├── SQL/
│   └── blinkit_analysis.sql
│
├── PowerBI/
│   └── blinkit_sales_analysis_dashboard.pbix
│
├── ML/
│   ├── Blinkit_Model_Evaluation.csv
│   └── Blinkit_Sales_Prediction.ipynb
│
├── .gitignore
└── README.md
```

## 🔍 Project Workflow

### 1. Data Cleaning & Preparation
- Imported the raw grocery sales dataset.
- Inspected data types and missing values.
- Handled missing values.
- Standardized inconsistent categorical values.
- Converted numerical columns into appropriate data types.
- Prepared the cleaned dataset for analysis.

### 2. Exploratory Data Analysis (Python)
- Analyzed sales distribution.
- Explored item categories and fat content.
- Examined outlet-level sales performance.
- Studied correlations between numerical variables.
- Created visualizations to identify business trends.

### 3. SQL Analysis
Used SQL queries to explore the dataset and answer business questions, including:
- What are the top-performing item categories?
- Which outlet types generate higher sales?
- How does outlet size affect sales?
- What is the sales distribution across locations?
- Which products contribute significantly to revenue?

### 4. Power BI Dashboard

Developed an interactive Power BI dashboard to monitor important business metrics.

**Key Performance Indicators:**
- Total Sales
- Average Sales
- Items Sold
- Average Rating
- Sales Growth Percentage

**Dashboard Analysis:**
- Sales by Item Type
- Sales by Fat Content
- Sales by Outlet Type
- Sales by Outlet Size
- Sales by Outlet Location
- Outlet Establishment Trends

### 5. Machine Learning

Developed a machine learning workflow to explore grocery sales prediction.

**Models explored:**
- Linear Regression
- Random Forest Regression
- TensorFlow Neural Network

**Activities:**
- Model training and evaluation.
- Prediction on unseen item data.
- Model performance comparison.
- Evaluation results exported to CSV.

### Model Results

| Test Method | Model | MAE | RMSE | R2 Score |
|---|---|---|---|---|
| Random Split | Linear Regression | 1.415 | 4.179 | 0.996 |
| Random Split | Random Forest | 16.748 | 22.831 | 0.868 |
| Random Split | TensorFlow NN | 4.819 | 9.291 | 0.978 |
| Unseen Item Identifier Split | Linear Regression | 52.21 | 61.693 | -0.002 |
| Unseen Item Identifier Split | TensorFlow NN | 52.333 | 62.068 | -0.014 |

Random-split scores are much higher because the same item identifiers appear in both training and test data. On unseen items, the models tested did not predict sales reliably.

## 📊 Key Business Insights

The project explores the following business areas:

- Product category performance and revenue contribution.
- Differences in sales across outlet locations and sizes.
- Relationship between product characteristics and sales.
- Outlet establishment trends.
- Sales patterns that can support business decision-making.

*Refer to the analysis notebooks and Power BI dashboard for detailed findings.*

## 🚀 How to Run This Project

**Prerequisites:**
- Python 3.x
- Jupyter Notebook or Google Colab
- MySQL Workbench
- Microsoft Power BI Desktop

**Step 1: Clone the repository**

```bash
git clone https://github.com/sasi677/blinkit-grocery-sales-analysis.git
```

**Step 2: Navigate to the project folder**

```bash
cd blinkit-grocery-sales-analysis
```

**Step 3: Install Python libraries**

```bash
pip install pandas numpy matplotlib seaborn scikit-learn tensorflow jupyter
```

**Step 4: Explore the notebooks**

Open the Python and ML notebooks using Jupyter Notebook or Google Colab.

**Step 5: Run SQL queries**

Import the cleaned dataset into MySQL and execute the queries available in the SQL folder.

**Step 6: Open the Power BI dashboard**

Open `PowerBI/blinkit_sales_analysis_dashboard.pbix` using Power BI Desktop.

## 📁 Dataset

The project uses a Blinkit grocery sales dataset containing information about:

- Item identifiers
- Item types
- Item fat content
- Item visibility
- Item weight
- Sales
- Ratings
- Outlet size
- Outlet location
- Outlet type
- Outlet establishment year

## 💡 Skills Demonstrated

- Data Cleaning
- Exploratory Data Analysis
- SQL Querying
- Data Visualization
- Power BI Dashboard Development
- DAX Measures
- Business Intelligence
- Machine Learning
- Regression Analysis
- Data Interpretation

## 👩‍💻 Author

**Sowmya Katikam**

Aspiring Data Analyst | Python | SQL | Power BI | Excel | Machine Learning

GitHub: [sasi677](https://github.com/sasi677)

---

⭐ If you find this project useful, consider giving this repository a star!
