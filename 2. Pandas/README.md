# Module 2: Pandas

> Master data manipulation and analysis with Python's most powerful data library

![Difficulty](https://img.shields.io/badge/Difficulty-Beginner--Intermediate-green)
![Notebooks](https://img.shields.io/badge/Notebooks-36-blue)

## Learning Objectives

- Create and manipulate DataFrames
- Select, filter, and index data efficiently
- Clean and transform messy datasets
- Work with string data using vectorized methods
- Group, aggregate, and merge datasets
- Create visualizations directly from Pandas
- Write reusable data processing functions

## Prerequisites

- Module 0: Python Basics
- Module 1: SQL (helpful but not required)

## Notebooks

### Core Tutorials (`1. Notebooks/`)

| # | Notebook | Description | Type |
|---|----------|-------------|------|
| 1 | `01a_Intro_to_DataFrame.ipynb` | Creating DataFrames, basic operations | Tutorial |
| 2 | `02a_Selecting_and_indexing.ipynb` | loc, iloc, column selection | Tutorial |
| 3 | `03a_Conditional_selecting_and_filtering.ipynb` | Boolean indexing, query method | Tutorial |
| 4 | `04_Debugging_challenges.ipynb` | Common errors and how to fix them | Exercise |
| 5 | `05a_Cleaning_and_updating_data.ipynb` | Handling missing values, data types | Tutorial |
| 6 | `06a_String_methods.ipynb` | Text processing with .str accessor | Tutorial |
| 7 | `07a_Grouping_and_merging.ipynb` | GroupBy operations, joins | Tutorial |
| 8 | `08a_Pandas_plot.ipynb` | Built-in plotting capabilities | Tutorial |
| 9 | `09a_functions.ipynb` | Apply, map, and custom functions | Tutorial |

### Bonus Exercises (`1. Notebooks/Bonus/`)

Each core topic has an additional practice notebook:

| Notebook | Topic |
|----------|-------|
| `01b_Intro_to_DataFrame_bonus_exercises.ipynb` | DataFrames |
| `02b_Selecting_and_indexing_bonus_exercises.ipynb` | Selection |
| `03b_Conditional_selecting_and_filtering_bonus_exercises.ipynb` | Filtering |
| `05b_Cleaning_and_updating_data_bonus_exercises.ipynb` | Cleaning |
| `06b_String_methods_bonus_exercises.ipynb` | Strings |
| `07b_Grouping_and_merging_bonus_exercises.ipynb` | GroupBy |
| `08b_Pandas_plot_bonus_exercises.ipynb` | Plotting |
| `09b_functions_bonus_exercises.ipynb` | Functions |

### Solutions (`2_solutions/`)

Complete solutions for all tutorials and bonus exercises are provided in the `2_solutions/` folder.

## Key Concepts Covered

- **Data Structures**: Series, DataFrame, Index
- **Selection**: loc, iloc, boolean indexing, query
- **Data Cleaning**: fillna, dropna, astype, replace
- **String Methods**: str.contains, str.split, str.extract
- **Aggregation**: groupby, agg, transform, pivot_table
- **Merging**: merge, join, concat
- **Visualization**: plot, hist, scatter, bar

## Pandas Workflow

```mermaid
flowchart LR
    A[Load Data] --> B[Explore]
    B --> C[Clean]
    C --> D[Transform]
    D --> E[Analyze]
    E --> F[Visualize]

    subgraph Methods
        B -.- B1[head, info, describe]
        C -.- C1[dropna, fillna, astype]
        D -.- D1[groupby, merge, apply]
        E -.- E1[agg, value_counts]
        F -.- F1[plot, hist, scatter]
    end
```

## Next Steps

Continue to [Module 3: Data Storytelling](../3%20Data%20Storytelling/) to learn advanced visualization and narrative analysis with Seaborn.
