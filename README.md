# Insurance Cost Analysis in R

#### Project Overview

The purpose of this analysis is to examine the factors that control insurance prices and to evaluate whether a regression model can be used to support pricing. The goal is to identify the most important cost drivers

The analysis includes data cleaning, exploratory data analysis (EDA), feature engineering, and multiple linear regression models.

#### Dataset

The dataset contains information on 1,100 customers with variables such as:

Age, sex, region, BMI,smoking status, exercise level, chronic conditions, previous accidents and claims and Insurance charges (target variable)

#### Technologies Used

-   R
-   tidyvers
-   ggplot2
-   dplyr
-   ggrepel
-   broom
-   scales
-   viridis

#### Project Structure

project/
│
├── data/
│   └── insurance_costs.csv
│
├── scripts/
│   ├── 01_load_data.R
│   ├── 02_clean_data.R
│   ├── 03_eda.R
│   └── 04_models.R
│
├── figures/
│   └── (all generated plots and visualizations)
│
├── reports/
│   └── report.qmd
│
└── README.md


#### How to run

-   Clone the repository
-   Open in RStudio
-   Run scripts in order or open report.qmd
-   Render the report

#### Workflow

The project follows these steps:

-   Data loading
-   Data cleaning and preprocessing
-   Feature engineering
-   Exploratory data analysis (EDA)
-   Regression modeling and comparison
-   Interpretation of results

#### Feature Engineering

New variables were created to improve analysis:

-   Age group (young, adult, middle_age, senior)
-   BMI category (underweight, normal, overweight, obese)
-   Risk score (combination of accidents, claims, and chronic condition)

#### Exploratory Data Analysis

EDA was performed using visualizations and summary statistics.

Key findings:

-   Insurance charges are right-skewed
-   Smokers have significantly higher costs
-   Higher BMI is associated with higher charges
-   Older individuals tend to have higher insurance costs
-   Risk score strongly correlates with charges

All plots were created using ggplot2 with a consistent viridis (plasma) color theme.

#### Regression Models

Three models were tested:

-   Model 1: Basic variables
-   Model 2: Extended demographic and behavioral variables
-   Model 3: Added Engineered features

#### Model 3 performed best with the highest R² and lowest AIC.

#### Author

Mst Anarkoli\
Individual project – R Programming for Data Analysis\
Yrkeshögskola (Data Science Program)
