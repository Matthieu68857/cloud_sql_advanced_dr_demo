# Gemini CLI: Cloud SQL extension demo

This repository contains everything needed to deploy a fully functional demo on Gemini CLI Cloud SQL extension.

Recording can be found here: [https://youtu.be/eewUQ9heYaM](https://youtu.be/eewUQ9heYaM)

![init](./images/init.png)

## Setup & pre-requisites

To run this demo you will need to have:
- A cloud SQL instance running on Google Cloud
- Gemini CLI installed
- Gemini CLI Cloud SQL extension installed

To setup the demo, follow these steps:
1. Create a database `flowers` in your cloud SQL instance
2. Create a `products` table using the DDL `data/products.sql` 
3. Import the CSV in `data/products.csv` in your Postgres database

```
\COPY products FROM 'products.csv' WITH (FORMAT CSV);
```

4. Create a new Python env, activate it, and install dependencies

```
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

5. Create a `.env` file with the following variables

```
export CLOUD_SQL_POSTGRES_PROJECT=
export CLOUD_SQL_POSTGRES_REGION=
export CLOUD_SQL_POSTGRES_INSTANCE=
export CLOUD_SQL_POSTGRES_DATABASE=
export CLOUD_SQL_POSTGRES_USER=
export CLOUD_SQL_POSTGRES_PASSWORD=
export CLOUD_SQL_POSTGRES_IP_TYPE="PUBLIC"
export DB_HOST=
```

## Running the demo

1. Start the application

```
source .env && uvicorn app:app --reload
```

2. Start Gemini CLI and execute this prompt 

```
My current application is featuring a simple search bar, doing full text search on a Postgres table. 
I want to add vector search to my application. 
Please update my code and my Cloud SQL postgres to make it happen.
```