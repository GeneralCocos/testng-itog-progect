from datetime import datetime

from airflow import DAG
from airflow.operators.python import PythonOperator

TABLES = [
    "customer",
    "account",
    "cards",
    "geo_pos",
    "transactions",
    "web_device",
]


def spark_pg_to_pg():
    from pyspark.sql import SparkSession
    from pyspark.sql import functions as F

    spark = (
        SparkSession.builder
        .appName("pg_source_to_dwh")
        .master("local[*]")
        .config(
            "spark.jars.packages",
            "org.postgresql:postgresql:42.7.3",
        )
        .getOrCreate()
    )

    src_url = "jdbc:postgresql://pg-source:5432/bank_src"
    dst_url = "jdbc:postgresql://pg-target:5432/bank_dwh"

    conn_props = {
        "user": "bank",
        "password": "bank",
        "driver": "org.postgresql.Driver",
    }

    for table in TABLES:
        print(f"=== Processing {table} ===")

        df = spark.read.jdbc(
            url=src_url,
            table=f"public.{table}",
            properties=conn_props,
        )

        df_with_ts = df.withColumn("etl_load_ts", F.current_timestamp())

        df_with_ts.write.jdbc(
            url=dst_url,
            table=f"public.{table}",
            mode="overwrite",
            properties=conn_props,
        )

    spark.stop()


with DAG(
        dag_id="pg_to_pg_spark",
        description="Copy OLTP tables from pg_source to pg_target using Spark",
        start_date=datetime(2024, 1, 1),
        schedule="@daily",
        catchup=False,
        tags=["spark", "postgres"],
) as dag:

    transfer = PythonOperator(
        task_id="spark_pg_to_pg",
        python_callable=spark_pg_to_pg,
    )
