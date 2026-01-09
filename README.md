# Data Science Bootcamp Notebooks

> A comprehensive data science curriculum covering Python, SQL, Pandas, Machine Learning, and Generative AI - with 140+ hands-on Jupyter notebooks.

![Python](https://img.shields.io/badge/Python-3.9+-blue?logo=python&logoColor=white)
![Pandas](https://img.shields.io/badge/Pandas-2.0+-green?logo=pandas&logoColor=white)
![scikit-learn](https://img.shields.io/badge/scikit--learn-ML-orange?logo=scikit-learn&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-MySQL-blue?logo=mysql&logoColor=white)
![LangChain](https://img.shields.io/badge/LangChain-GenAI-purple)
![Jupyter](https://img.shields.io/badge/Jupyter-Notebooks-F37626?logo=jupyter&logoColor=white)

## About This Repository

This repository contains the teaching materials I helped developing and used while teaching data science at a coding bootcamp. It provides a complete learning path from Python basics to cutting-edge Generative AI applications, organized into 10 progressive modules with hands-on exercises and solutions.

## Curriculum Overview

| Module | Topic | Notebooks | Description |
|--------|-------|-----------|-------------|
| 0 | [Basics](./0.%20Basics/) | 12 | Python fundamentals: variables, data structures, control flow |
| 1 | [SQL](./1.%20SQL/) | 11 | Database queries and data exploration with MySQL |
| 2 | [Pandas](./2.%20Pandas/) | 36 | Data manipulation, cleaning, and analysis |
| 3 | [Data Storytelling](./3%20Data%20Storytelling/) | 16 | Visualization with Seaborn and narrative analysis |
| 4 | [A/B Testing](./4.%20A_B%20Testing/) | 10 | Statistical testing and hypothesis validation |
| 5 | [Data Engineering](./5.%20Data%20Engineering/) | 5 | APIs and database integration |
| 6 | [Advanced SQL](./6.%20Advanced%20SQL/) | 17 | Window functions, CTEs, stored procedures |
| 7 | [Unsupervised ML](./7.%20Unsupervised%20ML/) | 6 | Clustering (K-Means) and dimensionality reduction (PCA) |
| 8 | [Supervised ML](./8.%20Supervised%20ML/) | 17 | Classification and regression with scikit-learn |
| 9 | [Generative AI](./9.%20Generative%20AI/) | 8 | LLMs, RAG, and Streamlit applications |
| Extra | [Recommender Systems](./Extra.%20Recommender%20Systems/) | 5 | Collaborative filtering algorithms |

**Total: 140+ notebooks** with exercises and solutions

## Learning Path

```mermaid
flowchart TB
    subgraph Foundation["Foundation"]
        A[0. Python Basics]
        B[1. SQL]
    end

    subgraph DataSkills["Data Skills"]
        C[2. Pandas]
        D[3. Data Storytelling]
        E[4. A/B Testing]
    end

    subgraph Engineering["Data Engineering"]
        F[5. Data Engineering]
        G[6. Advanced SQL]
    end

    subgraph MachineLearning["Machine Learning"]
        H[7. Unsupervised ML]
        I[8. Supervised ML]
        J[Extra: Recommender Systems]
    end

    subgraph Advanced["Advanced Topics"]
        K[9. Generative AI]
    end

    A --> C
    B --> C
    C --> D
    C --> E
    C --> F
    B --> G
    D --> H
    E --> I
    H --> I
    I --> J
    I --> K
    F --> K
```

## Quick Start

1. **Clone the repository**
   ```bash
   git clone https://github.com/lisardo-iniesta/data-science-notebooks.git
   cd data-science-notebooks
   ```

2. **Create a virtual environment**
   ```bash
   python -m venv venv
   source venv/bin/activate  # On Windows: venv\Scripts\activate
   ```

3. **Install dependencies**
   ```bash
   pip install -r requirements.txt
   ```

4. **Launch Jupyter**
   ```bash
   jupyter notebook
   ```

5. **Start learning** - Navigate to `0 Basics/` and work through the modules in order

## Tech Stack

### Languages
- **Python 3.9+** - Primary programming language
- **SQL** - Database queries (MySQL/PostgreSQL compatible)

### Data Analysis
- **Pandas** - Data manipulation and analysis
- **NumPy** - Numerical computing
- **Matplotlib** - Basic plotting
- **Seaborn** - Statistical visualization

### Machine Learning
- **scikit-learn** - ML algorithms and preprocessing
- **scipy** - Statistical functions

### Generative AI
- **LangChain** - LLM application framework
- **HuggingFace Transformers** - Pre-trained models
- **FAISS** - Vector similarity search
- **Streamlit** - Web application framework

### Data Engineering
- **requests** - HTTP library for APIs
- **SQLAlchemy** - Database toolkit

## Module Structure

Each module follows a consistent structure:

```
Module/
├── 1_notebooks/          # Tutorial notebooks with exercises
├── 2_solutions/          # Complete solutions
├── 3_additional_challenges/  # Extra practice (some modules)
└── Data/                 # Datasets used in the module
```

Notebooks are numbered for recommended learning order. Files ending in `_solutions` or in the `2_solutions/` folder contain complete answers.
