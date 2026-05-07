print("RUNNING NEW SCRIPT")

import requests
import pandas as pd
import psycopg2
import os 

# STEP 1: Retrieve data
def fetch_data():
    url = "https://api.coingecko.com/api/v3/coins/markets"
    params = {"vs_currency": "usd"}
    response = requests.get(url, params=params, timeout=10)
    
    if response.status_code != 200:
        raise Exception(f"API request failed: {response.status_code}")
    
    return response.json()

# STEP 2: Process data
def process_data(data):
    df = pd.DataFrame(data)
    df = df[["name", "current_price", "market_cap_rank", "price_change_percentage_24h"]]
    df = df.rename(columns={
    "price_change_percentage_24h": "price_change_24h"
})
    return df

# STEP 3: Insert into PostgreSQL
def insert_data(df):
    conn = psycopg2.connect(
        host="localhost",
        database="crypto_db",
        user="postgres",
        #Replace with your local PostgreSQL password
        password=os.getenv("DB_PASSWORD")
    )

    cursor = conn.cursor()

    for _, row in df.iterrows():
        cursor.execute("""
            INSERT INTO clean.crypto_prices 
            (name, current_price, market_cap_rank, price_change_24h)
            VALUES (%s, %s, %s, %s)
        """, (
            row["name"],
            row["current_price"],
            row["market_cap_rank"],
            row["price_change_24h"]
            
        ))

    conn.commit()
    cursor.close()
    conn.close()

    print("Data inserted!")


# MAIN EXECUTION
def main():
    data = fetch_data()
    df = process_data(data)

    print(df)  # just to see it

    insert_data(df)

if __name__ == "__main__":
    main()