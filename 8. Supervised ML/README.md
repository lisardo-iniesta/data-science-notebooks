# Module 8: Supervised Machine Learning

> Classification and regression algorithms using scikit-learn

![Difficulty](https://img.shields.io/badge/Difficulty-Intermediate--Advanced-orange)
![Notebooks](https://img.shields.io/badge/Notebooks-17-blue)

## Learning Objectives

- Understand the difference between classification and regression problems
- Build and evaluate decision tree models
- Implement hyperparameter tuning with Grid Search and Cross-Validation
- Apply feature encoding techniques (One-Hot, Ordinal)
- Use K-Nearest Neighbors for classification
- Perform feature selection for regression models
- Handle multicollinearity in predictive models

## Prerequisites

- Module 2: Pandas (data manipulation)
- Module 7: Unsupervised ML (scaling, basic ML concepts)
- Basic statistics knowledge

## Notebooks

### Classification

| # | Notebook | Description | Type |
|---|----------|-------------|------|
| 1 | `01_classification__intuition_model.ipynb` | Introduction to classification concepts and model intuition | Tutorial |
| 2 | `02_classification__decision_trees.ipynb` | Decision tree classifiers and visualization | Tutorial |
| 3 | `03_classification__grid_search_and_cross_validation.ipynb` | Hyperparameter tuning and model validation | Tutorial |
| 4 | `04_classification__one_hot_encoding.ipynb` | Encoding categorical features with One-Hot | Tutorial |
| 5 | `05_classification__knn.ipynb` | K-Nearest Neighbors algorithm | Tutorial |
| 6 | `06_classification__ordinal_encoding.ipynb` | Ordinal encoding for ordered categories | Tutorial |

### Regression

| # | Notebook | Description | Type |
|---|----------|-------------|------|
| 7 | `07_regression__introduction_to.ipynb` | Linear regression fundamentals | Tutorial |
| 8 | `08_regression__feature_selection.ipynb` | Selecting relevant features for models | Tutorial |
| 9 | `09_mushrooms_comp_starter.ipynb` | Competition starter notebook | Exercise |
| 10 | `10_regression_extra__removing__multicollinearity.ipynb` | Advanced: handling multicollinearity | Tutorial |
| 11 | `10_Supervised_Recap.ipynb` | Module summary and review | Recap |

### Solutions

| Notebook | Covers |
|----------|--------|
| `7.2.1_classification__intuition_model_solutions.ipynb` | Classification intuition |
| `7.2.2_classification__decision_trees_solutions.ipynb` | Decision trees |
| `7.2.3_classification__one_hot_encoding_solutions.ipynb` | One-Hot encoding |
| `7.2.4_classification__knn_solutions.ipynb` | KNN |

## Key Concepts Covered

- **Classification Algorithms**: Decision Trees, K-Nearest Neighbors
- **Model Evaluation**: Accuracy, Precision, Recall, F1-Score, Confusion Matrix
- **Hyperparameter Tuning**: Grid Search, Cross-Validation
- **Feature Engineering**: One-Hot Encoding, Ordinal Encoding
- **Regression**: Linear Regression, Feature Selection
- **Model Diagnostics**: Multicollinearity, VIF

## scikit-learn Pipeline

```mermaid
flowchart LR
    A[Raw Data] --> B[Preprocessing]
    B --> C[Feature Encoding]
    C --> D[Train/Test Split]
    D --> E[Model Training]
    E --> F[Hyperparameter Tuning]
    F --> G[Evaluation]
    G --> H[Prediction]
```

## Next Steps

After completing this module, you can:
- Explore [Extra: Recommender Systems](../Extra.%20Recommender%20Systems/) for collaborative filtering
- Continue to [Module 9: Generative AI](../9.%20Generative%20AI/) for modern AI applications
