# Module 3: Data Storytelling

> Transform data into compelling visualizations and insights with Seaborn

![Difficulty](https://img.shields.io/badge/Difficulty-Intermediate-yellow)
![Notebooks](https://img.shields.io/badge/Notebooks-16-blue)

## Learning Objectives

- Conduct thorough exploratory data analysis (EDA)
- Clean real-world messy datasets
- Work with datetime data effectively
- Use GroupBy for aggregated insights
- Assess and improve data quality
- Create meaningful categories from continuous data
- Build publication-ready visualizations with Seaborn

## Prerequisites

- Module 2: Pandas (essential)
- Basic statistics understanding

## Notebooks

### Core Challenges (`1_notebooks/`)

| # | Notebook | Description | Type |
|---|----------|-------------|------|
| 1 | `1_data_exploration_challenges.ipynb` | EDA techniques and patterns | Exercise |
| 2 | `2_data_cleaning_with_pandas_challenges.ipynb` | Handling messy real-world data | Exercise |
| 3 | `3_datetime_challenges.ipynb` | Working with dates and times | Exercise |
| 4 | `4_groupby_challenges.ipynb` | Aggregation and grouped analysis | Exercise |
| 5 | `5_quality_assessment_challenge.ipynb` | Evaluating data quality | Exercise |
| 6 | `6_category_creation_challenge.ipynb` | Binning and categorization | Exercise |

### Additional Challenges (`3_additional_challenges/`)

| Notebook | Dataset |
|----------|---------|
| `1_data_cleaning_books.ipynb` | Books dataset |
| `2_data_cleaning_universities.ipynb` | Universities dataset |

### Solutions (`2_solutions/`)

| Notebook | Covers |
|----------|--------|
| `1_data_exploration_solutions.ipynb` | Data exploration |
| `2_data_cleaning_with_pandas_solutions.ipynb` | Data cleaning |
| `3_datetime_solutions.ipynb` | DateTime handling |
| `4_groupby_solutions.ipynb` | GroupBy operations |
| `5_quality_assessment_sample_solution.ipynb` | Quality assessment |
| `6_category_creation_solutions.ipynb` | Category creation |
| `7_seaborn_solutions.ipynb` | Seaborn visualization |

## Key Concepts Covered

- **Exploratory Data Analysis**: Distribution analysis, outlier detection
- **Data Cleaning**: Missing values, duplicates, inconsistent formatting
- **DateTime Operations**: Parsing, extraction, time-based grouping
- **GroupBy Analysis**: Multi-level aggregation, transform, apply
- **Data Quality**: Completeness, accuracy, consistency metrics
- **Visualization**: Seaborn plots, customization, storytelling

## Data Storytelling Process

```mermaid
flowchart TB
    A[Raw Data] --> B[Explore]
    B --> C[Clean]
    C --> D[Transform]
    D --> E[Analyze]
    E --> F[Visualize]
    F --> G[Tell the Story]

    B -.- B1[Shape, types, distributions]
    C -.- C1[Missing, duplicates, errors]
    D -.- D1[Create categories, features]
    E -.- E1[GroupBy, aggregations]
    F -.- F1[Seaborn charts]
    G -.- G1[Insights + recommendations]
```

## Seaborn Plot Types

| Plot | Use Case |
|------|----------|
| `histplot` | Distribution of single variable |
| `boxplot` | Distribution + outliers across categories |
| `countplot` | Counts of categorical variable |
| `scatterplot` | Relationship between two continuous variables |
| `heatmap` | Correlation matrix, grouped counts |
| `barplot` | Aggregated values by category |
| `lineplot` | Trends over time |

## Next Steps

Continue to [Module 4: A/B Testing](../4.%20A_B%20Testing/) to learn statistical hypothesis testing.
