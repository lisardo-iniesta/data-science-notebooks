# Module 4: A/B Testing

> Statistical hypothesis testing for data-driven decision making

![Difficulty](https://img.shields.io/badge/Difficulty-Intermediate-yellow)
![Notebooks](https://img.shields.io/badge/Notebooks-10-blue)

## Learning Objectives

- Understand the Central Limit Theorem and its importance
- Perform one-sample and two-sample t-tests
- Conduct Chi-Square tests for categorical data
- Interpret p-values and statistical significance
- Design and analyze A/B experiments

## Prerequisites

- Module 2: Pandas
- Basic probability and statistics concepts

## Notebooks

### Core Tutorials (`1_notebooks/`)

| # | Notebook | Description | Type |
|---|----------|-------------|------|
| 1 | `4.1_for_loops_refresher_structure.ipynb` | Python loops review for simulations | Tutorial |
| 2 | `4.2_central-limit-theorem_structure.ipynb` | Understanding CLT through simulation | Tutorial |
| 3 | `4.3_one_sample_t_test_structure.ipynb` | Testing against a known mean | Tutorial |
| 4 | `4.4_two_sample_t_test_structure.ipynb` | Comparing two groups | Tutorial |

### Solutions (`2_solutions/`)

| Notebook | Covers |
|----------|--------|
| `4.1_for_loops_refresher_solutions.ipynb` | Loops |
| `4.2_central-limit-theorem_solutions.ipynb` | CLT |
| `4.3_one_sample_t_test_solutions.ipynb` | One-sample t-test |
| `4.4_two_sample_t_test_solutions.ipynb` | Two-sample t-test |
| `4.5_chi_square_test_solutions.ipynb` | Chi-Square test |

## Key Concepts Covered

- **Central Limit Theorem**: Sampling distributions, standard error
- **Hypothesis Testing**: Null hypothesis, alternative hypothesis, p-values
- **T-Tests**: One-sample, two-sample, paired samples
- **Chi-Square Test**: Testing categorical associations
- **Effect Size**: Practical vs statistical significance
- **Type I & II Errors**: False positives and negatives

## A/B Testing Workflow

```mermaid
flowchart TB
    A[Define Hypothesis] --> B[Choose Test]
    B --> C[Collect Data]
    C --> D[Check Assumptions]
    D --> E[Run Statistical Test]
    E --> F{p-value < alpha?}
    F -->|Yes| G[Reject H0]
    F -->|No| H[Fail to Reject H0]
    G --> I[Analyze Effect Size]
    H --> I
    I --> J[Make Decision]
```

## Choosing the Right Test

| Data Type | Groups | Test |
|-----------|--------|------|
| Continuous | 1 vs known value | One-sample t-test |
| Continuous | 2 independent | Two-sample t-test |
| Continuous | 2 paired | Paired t-test |
| Categorical | 2+ categories | Chi-Square test |

## Next Steps

Continue to [Module 5: Data Engineering](../5.%20Data%20Engineering/) to learn data collection through web scraping and APIs.
