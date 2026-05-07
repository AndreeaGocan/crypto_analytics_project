# Crypto Analytics Pipeline with Python & PostgreSQL

## Project Overview

This project is an end-to-end crypto analytics pipeline built using Python, PostgreSQL, and SQL analytics transformations.

The pipeline retrieves live cryptocurrency market data from the CoinGecko API, processes the data using Pandas, stores it in PostgreSQL, and generates analytical reporting views for time-series analysis and business insights.

The project focuses on analytics engineering concepts such as:
- ETL pipelines
- Time-series analysis
- Rolling metrics
- Volatility analysis
- Ranking logic
- Momentum analysis
- SQL window functions

---

## Technologies Used

- Python
- Pandas
- PostgreSQL
- SQL
- psycopg2
- CoinGecko API

---

## Project Architecture

API Ingestion
↓
Python Data Transformation
↓
PostgreSQL Storage
↓
Analytics SQL Layer
↓
Business Insight Generation

---

## Features

### Python ETL Pipeline
- Retrieves live crypto data from CoinGecko API
- Cleans and transforms data using Pandas
- Loads transformed data into PostgreSQL

### SQL Analytics Layer
The analytics view includes:

- Daily price trend analysis
- Percentage change calculations
- Dense ranking by asset price
- 3-day moving averages
- 3-day rolling volatility
- Rolling 7-day highs and lows
- Momentum metrics
- Trend direction classification
- Volatility interpretation

---

## Analytical Concepts Implemented

### Window Functions
Used advanced SQL window functions including:
- LAG()
- AVG() OVER()
- STDDEV() OVER()
- DENSE_RANK()
- MAX() OVER()
- MIN() OVER()

### Time-Series Analytics
Built rolling calculations for:
- Moving averages
- Volatility tracking
- Momentum analysis
- Rolling highs/lows

### Data Quality Handling
Implemented:
- NULL handling
- Data filtering
- Division-by-zero protection using NULLIF()

---

## Folder Structure

crypto-analytics-project/
│
├── python/
│ └── crypto_etl.py
│
├── sql/
│ └── crypto_report.sql
│
├── README.md
├── requirements.txt
└── .gitignore

---

## Future Improvements

- Interactive dashboard integration
- Automated scheduling
- Historical trend forecasting
- Docker containerization
- Cloud deployment
- Real-time streaming analytics

---

## Author

Andreea Gocan