# Module 7: Unsupervised Machine Learning

> Clustering and dimensionality reduction with K-Means and PCA

![Difficulty](https://img.shields.io/badge/Difficulty-Intermediate-yellow)
![Notebooks](https://img.shields.io/badge/Notebooks-6-blue)

## Learning Objectives

- Understand unsupervised learning and its applications
- Implement K-Means clustering algorithm
- Learn when and how to scale data for ML
- Choose the optimal number of clusters (Elbow method, Silhouette score)
- Apply Principal Component Analysis (PCA) for dimensionality reduction
- Build a real-world clustering project with Spotify data

## Prerequisites

- Module 2: Pandas (data manipulation)
- Module 3: Data Storytelling (visualization)
- Basic statistics knowledge

## Notebooks

| # | Notebook | Description | Type |
|---|----------|-------------|------|
| 1 | `1_introduction_to_kmeans.ipynb` | K-Means algorithm fundamentals | Tutorial |
| 2 | `2_scaling_data.ipynb` | Feature scaling techniques (StandardScaler, MinMaxScaler) | Tutorial |
| 3 | `3_analysing_k_means__choosing_k.ipynb` | Elbow method and silhouette analysis | Tutorial |
| 4 | `4_pca.ipynb` | Principal Component Analysis | Tutorial |
| 5 | `5_songs_collection.ipynb` | Clustering Spotify songs project | Project |
| 6 | `6_posting_clusters_to_spotify.ipynb` | Creating Spotify playlists from clusters | Project |

## Key Concepts Covered

- **Clustering**: K-Means algorithm, centroid initialization
- **Data Scaling**: Standardization, normalization, when to scale
- **Model Selection**: Elbow method, silhouette score, inertia
- **Dimensionality Reduction**: PCA, explained variance, components
- **Practical Application**: Spotify API integration, music clustering

## Clustering Workflow

```mermaid
flowchart LR
    A[Raw Data] --> B[Feature Scaling]
    B --> C[K-Means Clustering]
    C --> D{Evaluate}
    D -->|Adjust K| C
    D -->|Good Clusters| E[Analyze Results]
    E --> F[Visualize with PCA]
```

## Spotify Project

The module culminates in a hands-on project where you:
1. Analyze audio features from your Spotify library
2. Cluster songs based on attributes (tempo, energy, danceability)
3. Create playlists programmatically using the Spotify API

## Next Steps

Continue to [Module 8: Supervised ML](../8.%20Supervised%20ML/) to learn classification and regression algorithms.
