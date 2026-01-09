# Module 9: Generative AI

> Build applications with Large Language Models, RAG, and Streamlit

![Difficulty](https://img.shields.io/badge/Difficulty-Advanced-red)
![Notebooks](https://img.shields.io/badge/Notebooks-8-blue)

## Learning Objectives

- Understand how Large Language Models (LLMs) work
- Build conversational chatbots with LangChain
- Implement Retrieval-Augmented Generation (RAG) for document Q&A
- Create interactive web applications with Streamlit
- Work with HuggingFace models and FAISS vector stores

## Prerequisites

- Module 2: Pandas (data handling)
- Module 8: Supervised ML (ML fundamentals)
- Basic understanding of APIs

## Notebooks

### Core Tutorials

| # | Notebook | Description | Type |
|---|----------|-------------|------|
| 1 | `1_large_language_model.ipynb` | Introduction to LLMs and prompt engineering | Tutorial |
| 2 | `2_chatbot.ipynb` | Building a conversational chatbot | Tutorial |
| 3 | `3_rag.ipynb` | Retrieval-Augmented Generation fundamentals | Tutorial |
| 4 | `4_rag_chatbot.ipynb` | RAG-powered document chatbot | Tutorial |
| 5 | `5_streamlit.ipynb` | Creating web apps with Streamlit | Tutorial |

### Additional Resources

| Notebook | Description |
|----------|-------------|
| `How_to_save_libraries_permanetly_in_Google_Colab.ipynb` | Managing dependencies in Colab |
| `streamlit tutorial/creating_plots.ipynb` | Visualization in Streamlit apps |

### Solutions

| Notebook | Covers |
|----------|--------|
| `1_rag_sample_solution.ipynb` | RAG implementation |

## Key Concepts Covered

- **Large Language Models**: Prompt engineering, token limits, temperature
- **LangChain**: Chains, memory, agents, document loaders
- **RAG Architecture**: Document chunking, embeddings, vector stores, retrieval
- **Vector Databases**: FAISS for similarity search
- **HuggingFace**: Using pre-trained models (Mistral-7B)
- **Streamlit**: Building interactive data applications

## RAG Architecture

```mermaid
flowchart TB
    subgraph Ingestion["Document Ingestion"]
        A[Documents] --> B[Text Splitter]
        B --> C[Embedding Model]
        C --> D[(Vector Store)]
    end

    subgraph Query["Query Processing"]
        E[User Question] --> F[Embedding Model]
        F --> G[Similarity Search]
        D --> G
        G --> H[Retrieved Context]
    end

    subgraph Generation["Response Generation"]
        H --> I[Prompt + Context]
        E --> I
        I --> J[LLM]
        J --> K[Answer]
    end
```

## Streamlit App Example

The `streamlit tutorial/` folder contains a complete Streamlit application demonstrating:
- LangChain integration
- Chat interface with conversation memory
- HuggingFace model inference
- Vector embeddings with FAISS

## Setup Notes

Some notebooks require:
- **API Keys**: HuggingFace token for model access
- **GPU**: Recommended for running local LLMs
- **Google Colab**: Alternative for GPU access

## Next Steps

This is the final module in the main curriculum. Consider exploring:
- [Extra: Recommender Systems](../Extra.%20Recommender%20Systems/) for recommendation algorithms
- Building your own RAG application with custom documents
