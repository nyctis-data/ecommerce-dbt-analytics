# E-Commerce Analytics — dbt Project

A complete dbt project modeling Brazilian e-commerce data (Olist dataset) on Snowflake.

## Project Structure

- **Staging** — Light cleaning and renaming of raw source tables
- **Intermediate** — Joins and business logic combining orders, items, and payments
- **Marts** — Final business-ready tables for analytics

## Models

| Model | Type | Description |
|-------|------|-------------|
| stg_orders | Staging | Cleaned order records |
| stg_customers | Staging | Cleaned customer data |
| stg_products | Staging | Cleaned product catalog |
| stg_order_items | Staging | Individual line items per order |
| stg_order_payments | Staging | Payment records per order |
| int_order_details | Intermediate | Orders enriched with item and payment totals |
| dim_customers | Mart | Customer profiles with lifetime spend metrics |
| dim_products | Mart | Product catalog with sales performance |
| fct_orders | Mart | Delivered orders with delivery time tracking |

## Tests

All models include data quality tests:
- Primary key uniqueness
- Not-null constraints on critical fields

## Tools

- dbt Core
- Snowflake
- Git

## DAG

![Project DAG](screenshots/DAG.jpeg)