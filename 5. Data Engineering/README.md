# Module 5: Data Engineering

> Collect data through APIs and integrate with databases

![Difficulty](https://img.shields.io/badge/Difficulty-Intermediate-yellow)
![Notebooks](https://img.shields.io/badge/Notebooks-5-blue)

## Learning Objectives

- Interact with REST APIs to retrieve data
- Store collected data in SQL databases
- Handle API authentication and rate limiting
- Build data pipelines from APIs to databases

## Prerequisites

- Module 1: SQL (database concepts)
- Module 2: Pandas (data manipulation)

## Notebooks

### Core Tutorials (`1_notebooks/`)

| # | Notebook | Description | Type |
|---|----------|-------------|------|
| 1 | `2_python_to_sql.ipynb` | Connecting Python to databases | Tutorial |
| 2 | `3_sql_table_creation.sql` | SQL schema for storing data | Reference |
| 3 | `4_intro_to_apis.ipynb` | Working with REST APIs | Tutorial |

### Solutions (`2_solutions/`)

| Notebook | Topic |
|----------|-------|
| `2_cities_population.ipynb` | Population data project |
| `3_weather_sample_solution.ipynb` | Weather API integration |
| `4_flights_sample_solution.ipynb` | Flight data API |

## Key Concepts Covered

- **APIs**: REST principles, endpoints, JSON responses
- **Authentication**: API keys, headers, tokens
- **Database Integration**: SQLAlchemy, executing queries from Python
- **Data Pipeline**: Extract, transform, load (ETL)

## Data Engineering Pipeline

```mermaid
flowchart LR
    subgraph Sources
        A[REST APIs]
    end

    subgraph Extraction
        B[requests/JSON]
    end

    subgraph Processing
        C[Pandas DataFrame]
    end

    subgraph Storage
        D[(SQL Database)]
        E[CSV Files]
    end

    A --> B --> C
    C --> D
    C --> E
```

## Practical Projects

The solutions folder includes complete projects:
- **Weather API**: Getting current weather data
- **Flights API**: Retrieving flight information

## Next Steps

Continue to [Module 6: Advanced SQL](../6.%20Advanced%20SQL/) for complex query techniques, or jump to [Module 7: Unsupervised ML](../7.%20Unsupervised%20ML/) for machine learning.
