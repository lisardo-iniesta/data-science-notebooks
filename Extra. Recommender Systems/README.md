# Extra: Recommender Systems

> Build recommendation engines using collaborative filtering

![Difficulty](https://img.shields.io/badge/Difficulty-Intermediate--Advanced-orange)
![Notebooks](https://img.shields.io/badge/Notebooks-5-blue)

## Learning Objectives

- Understand different approaches to recommendation systems
- Implement popularity-based recommenders
- Build item-based collaborative filtering systems
- Create user-based collaborative filtering systems
- Calculate similarity metrics (cosine similarity, correlation)

## Prerequisites

- Module 2: Pandas
- Module 7: Unsupervised ML (helpful for similarity concepts)
- Module 8: Supervised ML (helpful but not required)

## Notebooks

### Core Tutorials (`1_notebooks/`)

| # | Notebook | Description | Type |
|---|----------|-------------|------|
| 1 | `8.1.1_popularity_recommender.ipynb` | Simple popularity-based recommendations | Tutorial |
| 2 | `8.1.2_item_based_recommender.ipynb` | Item-to-item collaborative filtering | Tutorial |
| 3 | `8.1.3_user_based_reccomender.ipynb` | User-to-user collaborative filtering | Tutorial |

### Solutions (`2_solutions/`)

| Notebook | Covers |
|----------|--------|
| `8.2_1_popularity_recommender_solutions.ipynb` | Popularity-based |
| `8_2_2_item_based_recommender_solutions.ipynb` | Item-based CF |

## Key Concepts Covered

- **Popularity-Based**: Recommending most popular items
- **Collaborative Filtering**: Leveraging user behavior patterns
- **Item-Based CF**: "Users who liked X also liked Y"
- **User-Based CF**: Finding similar users to make recommendations
- **Similarity Metrics**: Cosine similarity, Pearson correlation
- **User-Item Matrix**: Sparse matrices, ratings data

## Recommendation Approaches

```mermaid
flowchart TB
    A[Recommender Systems]
    A --> B[Content-Based]
    A --> C[Collaborative Filtering]
    A --> D[Hybrid]

    C --> E[User-Based]
    C --> F[Item-Based]

    E --> G[Find similar users]
    G --> H[Recommend their items]

    F --> I[Find similar items]
    I --> J[Recommend similar items]
```

## Collaborative Filtering Matrix

```
                Item A   Item B   Item C   Item D
User 1            5        3        -        1
User 2            4        -        -        1
User 3            1        1        -        5
User 4            -        -        5        4
```

- **Item-Based**: Which items are rated similarly?
- **User-Based**: Which users have similar rating patterns?

## Use Cases

- Product recommendations (Amazon)
- Movie suggestions (Netflix)
- Music discovery (Spotify)
- Content recommendations (YouTube)

## Next Steps

This is a standalone extra module. Consider:
- Combining with the Spotify project from Module 7
- Exploring matrix factorization techniques (SVD)
- Learning about deep learning recommenders
