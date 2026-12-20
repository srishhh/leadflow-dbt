# LeadFlow — Customer Support & Lead Analytics

A beginner-to-intermediate dbt practice project built using **dbt Core, DuckDB and SQL**.

## About the Project

LeadFlow is a personal learning project created to understand the fundamentals of dbt and analytical data modelling through a practical, end-to-end workflow.

The project uses fictional customer support and lead-generation data to explore how raw datasets can be transformed into clean, structured and analytics-ready models.

**All data is synthetic and created exclusively for learning purposes. This project is not based on any company's internal systems, datasets or proprietary information.**

## Tech Stack

- dbt Core — data transformation and modelling
- DuckDB — local analytical database
- SQL — data cleaning, transformations and aggregations
- YAML — model documentation and data-quality tests
- Python virtual environment — dependency isolation

## Project Architecture

The project follows a layered modelling approach:

1. **Seeds:** Synthetic CSV datasets containing clients, chats, messages and leads.
2. **Staging:** Standardizes raw data types, column values and formats.
3. **Intermediate:** Combines datasets, performs aggregations and applies business logic.
4. **Marts:** Produces final fact and dimension models for analytics.

## Data Models

### Staging
- `stg_clients`
- `stg_chats`
- `stg_messages`
- `stg_leads`

### Intermediate
- `int_chat_message_metrics`
- `int_chat_lead_metrics`
- `int_chat_enriched`
- `int_lead_enriched`

### Marts
- `dim_clients`
- `fct_chats`
- `fct_leads`

## Key Concepts Practised

- dbt project and profile configuration
- Seeds and model materializations
- SQL transformations using `SELECT`, `CAST`, `TRIM`, `CASE`, `GROUP BY` and joins
- Model dependencies using `ref()`
- Staging, intermediate and mart modelling layers
- Fact and dimension tables
- Data grain and join cardinality
- Generic data tests: `unique`, `not_null`, `accepted_values` and `relationships`
- Model documentation using YAML
- dbt lineage and DAG exploration
- Reusable macros and package dependencies

## Running the Project Locally

Requirements:
- Python
- dbt Core with the DuckDB adapter
- DuckDB

After setting up the Python environment and configuring the local dbt profile:

```bash
dbt deps
dbt seed
dbt build
dbt docs generate
dbt docs serve
```

## Project Purpose

This project was built as a hands-on exercise to develop foundational knowledge of dbt, SQL-based transformations, data modelling, testing and analytics engineering workflows.

It represents a personal learning project and is intended to demonstrate practical familiarity with foundational dbt concepts.